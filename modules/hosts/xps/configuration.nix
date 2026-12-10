{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.xpsConfiguration = {
    pkgs,
    lib,
    ...
  }: {
    imports = [
      self.nixosModules.xpsHardware
      self.nixosModules.fonts
      inputs.umbriel.nixosModules.default
    ];

    users.users.hitec = {
      isNormalUser = true;
      description = "Hitec Splash";
      extraGroups = ["networkmanager" "wheel" "docker"];
      packages = with pkgs; [
      ];
      shell = pkgs.zsh;
    };

    nix.settings = {
      experimental-features = ["nix-command" "flakes"];
      extra-substituters = ["https://claude-code.cachix.org"];
      extra-trusted-public-keys = ["claude-code.cachix.org-1:YeXf2aNu7UTX8Vwrze0za1WEDS+4DuI2kVeWEE4fsRk="];
    };

    # Set your time zone.
    time.timeZone = "Europe/London";

    # Select internationalisation properties.
    i18n.defaultLocale = "en_GB.UTF-8";

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_GB.UTF-8";
      LC_IDENTIFICATION = "en_GB.UTF-8";
      LC_MEASUREMENT = "en_GB.UTF-8";
      LC_MONETARY = "en_GB.UTF-8";
      LC_NAME = "en_GB.UTF-8";
      LC_NUMERIC = "en_GB.UTF-8";
      LC_PAPER = "en_GB.UTF-8";
      LC_TELEPHONE = "en_GB.UTF-8";
      LC_TIME = "en_GB.UTF-8";
    };

    # Configure console keymap
    console.keyMap = "uk";

    programs.zsh.enable = true;

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;
    # Allow random installs
    programs.nix-ld.enable = true;

    nix.nixPath = ["nixpkgs=${inputs.nixpkgs}"];

    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    boot.kernelParams = [
      "loglevel=3"
    ];

    networking.hostName = "xps"; # Define your hostname.
    # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

    # Configure network proxy if necessary
    # networking.proxy.default = "http://user:password@proxy:port/";
    # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # Enable networking
    networking.networkmanager.enable = true;

    # Enable bluetooth
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
    services.blueman.enable = true;

    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;

    # Enable the X11 windowing system.
    qt.enable = true;

    # Noctalia greeter (nixpkgs module): sets up greetd, Polkit and AccountsService
    services.displayManager.noctalia-greeter = {
      enable = true;
      settings.cursor.size = 24;
      settings.keyboard.layout = "gb";
      cursorTheme.package = pkgs.bibata-cursors;
      cursorTheme.name = "Bibata-Modern-Ice";
    };

    programs.hyprland = {
      enable = true;
      xwayland.enable = true;
    };

    # Umbriel: second Wayland session (pick it in the greeter). Installs
    # xdg-desktop-portal-umbriel and registers the session.
    programs.umbriel.enable = true;

    environment.sessionVariables = {
      WLR_NO_HARDWARE_CURSORS = "1";
      NIXOS_OZONE_WL = "1";
    };

    services.xserver.videoDrivers = ["nvidia"];
    hardware = {
      graphics.enable = true;
      nvidia.modesetting.enable = true;
    };

    hardware.nvidia = {
      powerManagement.enable = true;
      open = true; # Use proprietary drivers; set to true for open-source (if supported)
      nvidiaSettings = true; # Installs the NVIDIA settings application
    };

    xdg.portal.enable = true;
    xdg.portal.xdgOpenUsePortal = true;
    xdg.portal.extraPortals = [pkgs.xdg-desktop-portal-hyprland];

    services.flatpak.enable = true;

    # Enable CUPS to print documents.
    services.printing.enable = false;

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.extraConfig."99-disable-suspend" = {
        "monitor.alsa.rules" = [
          {
            matches = [
              {
                "node.name" = "~alsa_input.*";
              }
              {
                "node.name" = "~alsa_output.*";
              }
            ];
            actions = {
              update-props = {
                "session.suspend-timeout-seconds" = 0;
              };
            };
          }
        ];
      };
      # If you want to use JACK applications, uncomment this
      #jack.enable = true;

      # use the example session manager (no others are packaged yet so this is enabled by default,
      # no need to redefine it in your config for now)
      #media-session.enable = true;
    };

    # Enable touchpad support (enabled default in most desktopManager).
    # services.xserver.libinput.enable = true;

    services.mullvad-vpn.enable = true;
    services.mullvad-vpn.gui.enable = true;
    virtualisation.docker.enable = true;

    home-manager.users.hitec = self.homeModules.hitecModule;
    home-manager.backupFileExtension = "backup2";

    # Install firefox.
    programs.firefox.enable = true;
    programs.steam.enable = true;

    networking.firewall.allowedTCPPorts = [5354];
    networking.firewall.allowedUDPPorts = [5353];

    networking.extraHosts = "0.0.0.0 apresolve.spotify.com";

    networking.enableIPv6 = false;

    # List packages installed in system profile. To search, run:
    # $ nix search wget

    environment.systemPackages = with pkgs; [
      vim
      fastfetch
      wget
      rustup
      gcc # needed for rust to compile
      python313
      ripgrep
      fd
      lazygit
      bat
      fzf
      htop
      jaq
      unzip
      zip
      luajit
      alejandra
      nixd
      monero-cli
      # todo-cli
      mask
      uv

      mullvad-browser
      vscode
      libreoffice
      hunspell
      hunspellDicts.en_GB-ise
      signal-desktop
      bitwarden-desktop
      dolphin-emu
      tor-browser
      # zotero  # temporarily disabled: firefox-onecrl FOD blocked by web.archive.org rate limiting
      font-awesome
      calibre
      wl-clipboard
      jetbrains.rust-rover
      thunderbird

      ydotool
      pinentry-all
      networkmanagerapplet
      kdePackages.qtwayland
      kdePackages.qtsvg

      pavucontrol
      playerctl
      xcursorthemes
      hyprlock
      quickemu
      qemu
      hypridle
      brave
      brightnessctl
      monero-gui
      qbittorrent
      komga
      slurp
      grim
      vlc
      kdePackages.kleopatra
    ];

    nixpkgs.config.permittedInsecurePackages = [
      "firefox-esr-140-bin-unwrapped-140.17.0esr"
    ];

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    # List services that you want to enable:

    # Enable the OpenSSH daemon.
    # services.openssh.enable = true;

    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [5972];
    # networking.firewall.allowedUDPPorts = [5353];
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "24.05"; # Did you read the comment?
  };
}
