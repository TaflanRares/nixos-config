{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./sysmodules
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
    timeout = 0;
  };
  boot.kernelModules = [ "can" "can_raw" "slcan" ];

  networking.hostName = "nixflake";
  networking.networkmanager.enable = true;

  # Firewall 
  networking.firewall = {
    enable = true;
    allowPing = false;
    allowedTCPPorts = [ ];
    allowedUDPPorts = [ ];
  };

  time.timeZone = "Europe/Bucharest";

  # User account
  users.users.rares = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "dialout"
      "libvirtd"
      "qemu"
      "kvm"
    ];
    packages = with pkgs; [
      tree
    ];
    shell = pkgs.zsh;
  };

  # Build dir
  nix.settings.build-dir = "/home/nix-build";

  # Keep rebuilds working on small root partitions by triggering GC early.
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;

    # If free space drops under min-free, Nix GC runs until max-free is reached.
    min-free = 5 * 1024 * 1024 * 1024;
    max-free = 12 * 1024 * 1024 * 1024;

    # Do not retain extra build history unnecessarily.
    keep-derivations = false;
    keep-outputs = false;

    # Balance build speed against the laptop's 14 GiB RAM and 16 GiB swap.
    max-jobs = 2;
    cores = 2;

    # Prefer prebuilt CUDA packages; NixOS also adds the default cache.nixos.org.
    substituters = [
      "https://cache.nixos-cuda.org/"
      "https://cache.flox.dev"
    ];
    trusted-public-keys = [
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
      "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
    ];
  };

  systemd.tmpfiles.rules = [
    "d /home/nix-build 0755 root root -"
  ];
  
  system.stateVersion = "26.05";
}
