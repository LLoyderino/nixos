{ config, pkgs, ... }:

{
  imports =
    [
      ../../common/configuration.nix
      ./hardware-configuration.nix
    ];

  # Use the GRUB 2 boot loader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;

  # vmware guest additions
  virtualisation.vmware.guest.enable = true;

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;
  services.gnome.core-apps.enable = false;
  services.udev.packages = with pkgs; [ gnome-settings-daemon ];

  # Fix VMware cursor rendering bug on Wayland
  environment.sessionVariables.GDK_BACKEND = "x11";

  users.users.lloyd.packages = with pkgs; [
    opencode
  ];

  environment.systemPackages = with pkgs; [
    # Gnome apps that I actually use
    gnome-calculator
    gnome-calendar
    loupe
    nautilus

    # Extra Gnome goodies
    gnomeExtensions.appindicator
    gnomeExtensions.caffeine
    gnomeExtensions.dash-to-dock
  ];

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  system.stateVersion = "26.05";
}
