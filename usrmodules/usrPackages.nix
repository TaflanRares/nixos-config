{ config, lib, pkgs, inputs, ...}:

let
  dotfiles = "${config.home.homeDirectory}/dotfiles-nix/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

  configs = {
    nvim = "nvim-config";
    hypr = "hypr-config";
  };

in 
{
  # User-specific packages   
  home.packages = with pkgs; [
    # Utils
    yt-dlp
    nix-tree
    nixpkgs-fmt

    # Secrets
    libsecret
  ] ++ lib.optionals (!config.custom.minimalBuild.enable) [
    # Large imported packages for full profile only.
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Media / chat
    obs-studio
    spotify

    # Gaming
    protonup-ng
    mangohud
    prismlauncher
    deadlock-mod-manager
  ];

  imports =
  [
    ./usrPackages
  ];

  programs.neovim = {
    enable = true;
    sideloadInitLua = true;
    plugins = with pkgs.vimPlugins; [ telescope-nvim plenary-nvim ];
  };

  # Secrets
  programs.keepassxc = {
    enable = true;
    autostart = true;
    settings = {
      FdoSecrets.Enabled = true;

      SSHAgent = {
        Enabled = true;
        AuthSockOverride = "/run/user/1000/ssh-agent";
      };
  
      Security = {
        LockDatabaseIdle = true;
        LockDatabaseIdleSeconds = 7200;

        LockDatabaseScreenLock = true;
        LockDatabaseMinimize = false;
      };

      General = {
        MinimizeAfterUnlock = true;
      };

      GUI = {
        MinimizeOnClose = true;
        ShowTrayIcon = true;
        ApplicationTheme = "dark";
      };
    };
  };

  # btop resource manager
  programs.btop.enable = true;

  # Config files
  xdg.configFile = builtins.mapAttrs
    (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
    })
    configs;
}
