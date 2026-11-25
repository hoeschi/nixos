# Compiler & Build-Systeme für schnelle Builds außerhalb einer devShell
{den, ...}: {
  den.aspects.development.provides.build-tools = {
    nixos = {pkgs, ...}: {
      environment.systemPackages = with pkgs; [
        gcc
        libgcc
        gnumake
        cmake
        python315
        gnutls
      ];
    };
  };
}
