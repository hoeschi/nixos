{
  description = "Die absolut zusammengeklaute Flake Config von bhoesch";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    nixpkgs-avr.url = "github:nixos/nixpkgs?ref=nixos-24.11"; #for gcc8 for qmk devshell

    nixpkgs-stable.url = "github:nixos/nixpkgs?ref=nixos-26.11"; # fallback for packages broken on unstable

    xwayland-satellite-0_8_1.url = "github:Supreeeme/xwayland-satellite/v0.8.1";

    import-tree.url = "github:denful/import-tree";
    den.url = "github:denful/den";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nur = {
      url = "github:nix-community/nur";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak/?ref=latest";
      #inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    esp-dev.url = "github:mirrexagon/nixpkgs-esp-dev";

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs:
    (inputs.nixpkgs.lib.evalModules {
      modules = [(inputs.import-tree ./modules)];
      specialArgs.inputs = inputs;
    }).config.flake;

  #  outputs = { self, nixpkgs, den, home-manager, nix-flatpak, stylix, sops-nix, esp-dev,... } @ inputs:
  #  let
  #    system = "x86_64-linux";
  #  in {
  #
  #    nixosConfigurations = {
  #
  #      # Test-Laptop
  #      #echo = nixpkgs.lib.nixosSystem {
  #      #  specialArgs = { inherit inputs; };
  #      #  modules = [
  #      #      ./modules/hosts/echo/configuration.nix
  #      #  ];
  #      #};
  #
  #      # Main-Desktop
  #      gaia = nixpkgs.lib.nixosSystem {
  #        specialArgs = { inherit inputs; };
  #        modules = [
  #            ./_modules/hosts/gaia/configuration.nix
  #            sops-nix.nixosModules.sops
  #        ];
  #      };
  #
  #    };
  #
  #    devShells.${system} = {
  #      esp32 = esp-dev.devShells.${system}.esp-idf-full;
  #    };
  #
  #  };
}
