{den, ...}: {
  den.aspects.development.provides.wireshark = {
    nixos = {pkgs, ...}: {
      # Gruppe "wireshark" für Mitschnitte ohne root steht in users/bhoesch.nix
      programs.wireshark = {
        enable = true;
        package = pkgs.wireshark; # GUI; Default wäre wireshark-cli
      };
    };
  };
}
