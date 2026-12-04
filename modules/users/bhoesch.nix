{den, ...}: {
  den.aspects.bhoesch = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user

      (den.batteries.user-shell "zsh")

      # Compositors – beliebig kombinierbar, Auswahl am SDDM-Greeter
      den.aspects.gui.provides.hyprland
      den.aspects.gui.provides.niri
      #den.aspects.gui.provides.plasma

      # Desktop-Shell (nur eine gleichzeitig, siehe unten)
      den.aspects.gui.provides.noctalia
      #den.aspects.gui.provides.classic-shell

      den.aspects.gui.provides.file-manager
      den.aspects.gui.provides.default-apps
      den.aspects.gui.provides.apps

      den.aspects.system.provides.flatpak
      den.aspects.system.provides.mounting

      den.aspects.development.provides.vscode
      den.aspects.development.provides.git
      den.aspects.development.provides.docker
      den.aspects.development.provides.ai
      den.aspects.development.provides.qmk
      den.aspects.development.provides.qmk-shell
      den.aspects.development.provides.build-tools
      den.aspects.development.provides.design-tools
      den.aspects.development.provides.wireshark

      den.aspects.editor.provides.neovim

      den.aspects.shell.provides.zsh
      den.aspects.shell.provides.fastfetch
      den.aspects.shell.provides.kitty
      den.aspects.shell.provides.cli-tools

      den.aspects.gaming
      den.aspects.media
      den.aspects.email

      den.aspects.browser.provides.firefox
    ];

    user = {pkgs, ...}: {
      description = "Bjarne Hösch";
      uid = 1000;
      extraGroups = [
        "docker"
        "plugdev"
        "dialout"
        "wireshark"
      ];
      packages = with pkgs; [
        kdePackages.kate
      ];
    };

    homeManager = {
      pkgs,
      config,
      ...
    }: {
      #programs.home-manager.enable = true;

      home = {
        username = "bhoesch";
        homeDirectory = "/home/bhoesch";

        stateVersion = "25.11";

        packages = with pkgs; [
          eza
        ];

        sessionVariables = {
          PLATFORMIO_CORE_DIR = "${config.xdg.dataHome}/platformio";
          DOTNET_CLI_HOME = "${config.xdg.dataHome}/dotnet";
          PYTHON_HISTORY = "${config.xdg.stateHome}/python_history";
          #CONDARC             = "${config.xdg.configHome}/conda/condarc";
          WGETRC = "${config.xdg.configHome}/wget/wgetrc";
        };

        sessionPath = [
          "$HOME/.local/bin"
        ];

        preferXdgDirectories = true;
      };

      xdg = {
        enable = true;

        userDirs = {
          enable = true;
          createDirectories = true;
          setSessionVariables = true;

          desktop = "${config.home.homeDirectory}/Desktop";
          download = "${config.home.homeDirectory}/Downloads";
          documents = "${config.home.homeDirectory}/Documents";
          music = "${config.home.homeDirectory}/Music";
          pictures = "${config.home.homeDirectory}/Pictures";
          videos = "${config.home.homeDirectory}/Videos";
          projects = "${config.home.homeDirectory}/Projects";
          templates = "${config.home.homeDirectory}/Templates";
          publicShare = "${config.home.homeDirectory}/Öffentlich";
        };

        configFile."wget/wgetrc".text = ''
          hsts-file = ${config.xdg.cacheHome}/wget-hsts
        '';

        configFile."conda/condarc".text = ''
          envs_dirs:
            - ${config.xdg.dataHome}/conda/envs
          pkgs_dirs:
            - ${config.xdg.cacheHome}/conda/pkgs
        '';
      };
    };
  };
}
