{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../common/configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub.device = "/dev/sda";
  boot.initrd.checkJournalingFS = false;

  # Virtualbox guest CD
  virtualisation.virtualbox.guest.enable = true;

  # dwm
  services.xserver.enable = true;
  services.xserver.windowManager.dwm.enable = true;
  services.dwm-status.enable = true;

  # windows key as mod key
  services.xserver.windowManager.dwm.package = pkgs.dwm.override {
    patches = [ ./dwm.patch ];
  };

  # Keyboards
  services.xserver.xkb = {
    layout = "us,pl";
    variant = "";
  };

  # Packages
  users.users.lloyd = {
    extraGroups = [ "vboxsf" ];
    packages = with pkgs; [
      # User packages
    ];
  };

  environment.systemPackages = with pkgs; [
    # st patching
    (st.overrideAttrs (oldAttrs: rec {
      configFile = writeText "config.def.h" (builtins.readFile ./st-config.h);
      postPatch = "${oldAttrs.postPatch}\n cp ${configFile} config.def.h";
    }))

    dmenu
    st
  ];
}
