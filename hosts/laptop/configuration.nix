{ config, pkgs, ... }:

{
  imports =
    [
      ../../common/configuration.nix
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.gnome.core-apps.enable = false;
  services.udev.packages = with pkgs; [ gnome-settings-daemon ];

  users.users.lloyd = {
    extraGroups = [ "scanner" "lp" ];
    packages = with pkgs; [
      anki-bin
      gimp3
      libreoffice-fresh
      mpv
      opencode
      pdfarranger
      tor-browser
    ];
  };

  environment.systemPackages = with pkgs; [
    # Gnome apps that I actually use
    geary
    gnome-calculator
    gnome-calendar
    nautilus

    # Extra Gnome goodies
    gnomeExtensions.appindicator
    gnomeExtensions.caffeine
    gnomeExtensions.dash-to-dock
  ];

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  # Fingerprint support
  services.fprintd.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput = {
    enable = true;
    touchpad.naturalScrolling = true;
  };

  # Enable CUPS to print documents.
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      gutenprint
      # HP Printer drivers
      hplip
      hplipWithPlugin
    ];
    extraConf = ''
      ErrorPolicy retry-job
    '';
  };
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    nssmdns6 = true;
  };

  # Scanner
  hardware.sane = {
    enable = true;
    extraBackends = [
      pkgs.sane-airscan
      pkgs.hplipWithPlugin
    ];
  };

  # Open ports in the firewall.
  networking.firewall = {
    allowedTCPPorts = [ 631 ];
    # allowedUDPPorts = [ ... ];
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
