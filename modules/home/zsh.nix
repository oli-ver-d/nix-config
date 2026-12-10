{
  self,
  inputs,
  ...
}: {
  flake.homeModules.zsh = {pkgs, ...}: {
    # flatpak export dirs are already on XDG_DATA_DIRS via services.flatpak
    home.sessionPath = ["$HOME/.cargo/bin"];
    home.sessionVariables.WEATHER_LOCATION = "Preston"; # default for `weather`

    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      oh-my-zsh = {
        enable = true;
        plugins = ["git" "eza" "rust"];
        theme = "robbyrussell";
      };

      shellAliases = {
        la = "ls -a";
        cls = "clear";
        ff = "fastfetch";
        jq = "jaq";
        fzv = "hx \$(fzf --preview='bat --color=always {}')";
        shutdownh = "sudo shutdown -h now";
        rebooth = "sudo reboot -h now";
        mc = "curl https://am.i.mullvad.net/connected";
        sd = "systemctl poweroff";
        rb = "systemctl reboot";
        sl = "systemctl suspend";
      };

      initContent = ''
        weather() {
          local base="wttr.in"
          if [[ "$1" == "-v" ]]; then
            base="v2d.wttr.in"
            shift
          fi
          curl "$base/''${1:-$WEATHER_LOCATION}"
        }
      '';
    };
  };
}
