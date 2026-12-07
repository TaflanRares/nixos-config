{ ... }:

{
  # Terminal + shell
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    settings = {
      background_opacity = "0.85";
      copy_on_select = "yes";
      open_url_with = "xdg-open";
      url_style = "curly";
      cursor_shape = "beam";
      cursor_blink_interval = 0;
      background = "#050505";
      foreground = "#e6edf3";
      color0 = "#1b1f2a";
      color1 = "#ff6b6b";
      color2 = "#7ee787";
      color3 = "#f2cc60";
      color4 = "#79c0ff";
      color5 = "#d2a8ff";
      color6 = "#56d4dd";
      color7 = "#c9d1d9";
      color8 = "#4b5563";
      color9 = "#ff7b72";
      color10 = "#8ddb8c";
      color11 = "#ffd866";
      color12 = "#8cc8ff";
      color13 = "#e2b5ff";
      color14 = "#6fe3ea";
      color15 = "#f0f6fc";
    };
    keybindings = {
      "ctrl+shift+v" = "paste_from_clipboard";
      "shift+insert" = "paste_from_clipboard";
      "ctrl+shift+c" = "copy_to_clipboard";
      "ctrl+v" = "paste_from_clipboard";
    };
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      # Bash-style completion compatibility.
      autoload -U +X bashcompinit && bashcompinit

      # Completion UI
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

      # Prompt with PWD segment + separator.
      PROMPT='%K{#99ffcc}%F{#000000}%B %~ %b%f%k%F{#99ffcc} %f'
    '';

    shellAliases = {
      icat = "kitty +kitten icat";
    };

  };

  xdg.desktopEntries.zsh = {
    name = "Zsh";
    genericName = "Shell";
    comment = "Open Zsh in Kitty";
    exec = "kitty -e zsh";
    icon = "utilities-terminal";
    terminal = false;
    categories = [ "System" "Utility" "TerminalEmulator" ];
  };

  # Git
  programs.git = {
    enable = true;
    settings = {
      user.name  = "TaflanRares";
      user.email = "taflan.r@yahoo.com";
      
      init.defaultBranch = "master";
      core.editor = "nvim";

      alias = {
        st = "status";
        br = "branch";
        co = "checkout";
      };
    };

    ignores = [
      "*~"
      "*.swp"
    ];
  };

  # Git diff
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
  };

  # Git TUI
  programs.lazygit = {
    enable = true;
    settings.git.pagers = [
    {
      colorArg = "always";
      pager = "delta --dark --paging=never";
    }
    ];
  };

}
