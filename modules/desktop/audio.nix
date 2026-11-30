# aspects/audio.nix
{den, ...}: {
  den.aspects.audio = {
    nixos = {pkgs, ...}: let
      # Eingang, an dem die externe Konsole (Switch 2) hängt. Zum Umstecken nur hier tauschen.
      # Namen anzeigen: pw-cli ls Node | grep node.name
      #
      # Der Line-In des CB5 liegt auf ALSA-PCM-Gerät 1 (hw:CB5,1). Das automatische
      # Profil ("…analog-stereo") liest aber Gerät 0 und liefert dort nur Stille.
      # Im Profil "pro-audio" ist jedes PCM-Gerät ein eigener Node: pro-input-1 = hw:CB5,1.
      consoleCard = "alsa_card.usb-Generic_CUBILUX_CB5-00";
      consoleInput = "alsa_input.usb-Generic_CUBILUX_CB5-00.pro-input-1";

      # Software-Vorverstärkung für die Konsole in dB (0 = aus). Hardware ist schon am
      # Anschlag (ALSA "Line Capture" 100 % = +12 dB). Zu viel lässt Spitzen übersteuern.
      consoleGainDb = 6;

      # Externe Konsole am CB5-Line-In als eigener Abspiel-Stream.
      # Als User-Dienst statt als festes Pipewire-Modul: Fehlt der Eingang (z.B. beim Boot,
      # bevor das USB-Gerät da ist), beendet sich pw-loopback sofort und systemd startet
      # es neu, bis der Eingang erscheint. node.dont-fallback verhindert, dass solange
      # das Standard-Mikro durchgeleitet wird.
      # Capture nutzt AUX0/AUX1 (Kanäle der Pro-Audio-Nodes), Playback FL/FR;
      # der Loopback kopiert nach Kanal-Index.
      consoleLoopback = pkgs.writeShellScript "console-audio-loopback" ''
        exec ${pkgs.pipewire}/bin/pw-loopback \
          --name console-audio-loopback \
          --capture-props='{
            node.name = "console_audio_capture"
            node.description = "Externes Konsolen Audio (Eingang)"
            target.object = "${consoleInput}"
            node.passive = true
            node.dont-fallback = true
            audio.position = [ AUX0 AUX1 ]
          }' \
          --playback-props='{
            node.name = "console_audio"
            node.description = "Externes Konsolen Audio"
            media.class = "Stream/Output/Audio"
            node.latency = "256/48000"
            audio.position = [ FL FR ]
          }'
      '';

      # Setzt die Verstärkung als Stream-Lautstärke, sobald der Node da ist.
      # wpctl rechnet kubisch (Wert 2.0 = Faktor 8 = +18 dB), daher 10^(dB/60).
      # Wird bei jedem Dienst-Start neu gesetzt; Änderungen in pwvucontrol gelten
      # also nur bis zum nächsten Start.
      consoleGain = pkgs.writeShellScript "console-audio-gain" ''
        vol=$(${pkgs.gawk}/bin/awk 'BEGIN { printf "%.4f", 10 ^ (${toString consoleGainDb} / 60) }')
        for _ in $(seq 50); do
          id=$(${pkgs.pipewire}/bin/pw-dump \
            | ${pkgs.jq}/bin/jq -r '.[] | select(.type == "PipeWire:Interface:Node"
                and .info.props["node.name"] == "console_audio") | .id' | head -n1)
          if [ -n "$id" ]; then
            sleep 1 # Wireplumber stellt erst die gemerkte Lautstärke wieder her
            exec ${pkgs.wireplumber}/bin/wpctl set-volume "$id" "$vol"
          fi
          sleep 0.2
        done
        echo "Node console_audio nicht gefunden" >&2
        exit 1
      '';
    in {
      security.rtkit.enable = true;
      services.pulseaudio.enable = false;

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;

        wireplumber.extraConfig."51-console-audio-input" = {
          "monitor.alsa.rules" = [
            {
              # Pro-Audio-Profil festnageln, damit pro-input-1 (= Line-In) existiert
              matches = [{"device.name" = consoleCard;}];
              actions.update-props = {
                "device.profile" = "pro-audio";
              };
            }
            {
              # Eingang nicht schlafen legen, sonst fehlen die ersten Millisekunden
              matches = [{"node.name" = consoleInput;}];
              actions.update-props = {
                "session.suspend-timeout-seconds" = 0;
              };
            }
          ];
        };
      };

      systemd.user.services.console-audio-loopback = {
        description = "Loopback: externe Konsole am CB5-Line-In";
        wantedBy = ["pipewire.service"];
        after = ["pipewire.service" "wireplumber.service"];
        partOf = ["pipewire.service"];
        unitConfig.StartLimitIntervalSec = 0; # beliebig oft neu versuchen
        serviceConfig = {
          ExecStart = consoleLoopback;
          ExecStartPost = consoleGain;
          Restart = "always";
          RestartSec = 3;
        };
      };

      environment.sessionVariables = {
        PULSE_COOKIE = "$HOME/.config/pulse/cookie"; # greift nicht für Steam (eigene libpulse)
      };

      environment.systemPackages = with pkgs; [
        alsa-utils # arecord, alsamixer
        pwvucontrol # Routen und Lautstärken
        pavucontrol # klassischer Pulse-Mixer
        qpwgraph # Graph kontrollieren
        crosspipe # Pipewire-Graph mit GUI, Fork von helvum
        pulseaudio # nur pactl/pacmd, nicht der Daemon
        faudio
      ];
    };
  };
}
