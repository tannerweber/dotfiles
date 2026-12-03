{
  inputs,
  pkgs,
  ...
}:

{
  myModLocality.enable = true;
  myModNvidia.enable = true;
  myModCliPrograms.enable = true;
  myModGaming.enable = true;
  myModNiriDesktop.enable = true;
  myModVim.enable = true;
  myModZenBrowser.enable = true;
  myModAudio.enable = true;
  myModFlatpak.enable = true;
  myModKde.enable = true;
  myModPlasmaLoginManager.enable = true;
  myModPlymouth.enable = true;
  myModPrinting.enable = true;

  imports = [
    ./hardware-configuration.nix
  ];

  system.stateVersion = "26.05";
  nixpkgs.config.allowUnfree = true;
  nix = {
    nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # Bootloader
  boot.loader.limine = {
    enable = true;
    secureBoot.enable = true;
    style.wallpapers = [ pkgs.nixos-artwork.wallpapers.stripes-logo.gnomeFilePath ];
  };
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.luks.devices."luks-8efab24a-26a5-4e83-b382-90a775c3a795".device =
    "/dev/disk/by-uuid/8efab24a-26a5-4e83-b382-90a775c3a795";

  networking = {
    networkmanager.enable = true;
  };

  services.displayManager.defaultSession = "plasma";
  hardware.bluetooth.enable = true;
  services.system76-scheduler.enable = true;

  programs.nix-ld = {
    enable = true;
  };

  programs.ghidra.enable = true;
  programs.ghidra.gdb = true;

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  # Don't forget to set a password with ‘passwd’.
  users.users = {
    tannerw = {
      isNormalUser = true;
      description = "Tanner Weber";
      extraGroups = [
        "networkmanager"
        "wheel"
        "dialout"
      ];
      shell = pkgs.fish;
    };
  };
}
