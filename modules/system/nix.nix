# Nix selbst: Flakes, Store-Pflege, nixpkgs. Gilt über den.default für jeden Host.
{inputs, ...}: {
  den.default.nixos = {pkgs, ...}: {
    nix = {
      channel.enable = false;

      settings = {
        experimental-features = ["nix-command" "flakes"];
        auto-optimise-store = true;
      };

      # Garbage collection übernimmt programs.nh.clean
      gc.automatic = false;
    };

    # Behält immer die letzten 5 Generationen, auch wenn sie älter als 7 Tage sind
    programs.nh = {
      enable = true;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep 5 --keep-since 7d";
      };
    };

    nixpkgs = {
      config.allowUnfree = true;
      overlays = [
        inputs.nur.overlays.default
      ];
    };

    # Vorkompilierte, nicht für NixOS gebaute Binaries ausführen
    # (Bibliotheken dafür ergänzt u.a. development/vscode.nix)
    programs.nix-ld.enable = true;

    environment.systemPackages = with pkgs; [
      nix-output-monitor # nom
    ];
  };
}
