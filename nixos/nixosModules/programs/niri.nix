{
  pkgs,
  lib,
  config,
  ...
}:

let
  nirir-bar =
    let
      name = "nirir_bar";
    in
    pkgs.rustPlatform.buildRustPackage {
      name = name;
      src = pkgs.fetchFromGitHub {
        owner = "tannerweber";
        repo = name;
        tag = "v0.1.0";
        hash = "sha256-X0SGAKZphOb/wUFHwT1bX4aZ94vUJu4Pk4pbdMLWFkk=";
      };
      cargoHash = "sha256-6Ux0brfC3NaOiQnwhJIGOTJZOVVqb+yKSLF9uqA7i8g=";

      nativeBuildInputs = [
        pkgs.pkg-config
      ];
      buildInputs = [
        pkgs.gtk4
        pkgs.gtk4-layer-shell
      ];
    };
in
{
  options = {
    myModNiriDesktop.enable = lib.mkEnableOption "niri modules";
  };

  config = lib.mkIf config.myModNiriDesktop.enable {
    programs.niri.enable = true;
    # services.displayManager.defaultSession = "niri";
    security.polkit.enable = true;
    services.gnome.gnome-keyring.enable = true;
    # securirty.pam.services.swaylock = { };
    programs.noctalia = {
      enable = true;
      recommendedServices.enable = true;
    };
    environment.systemPackages = with pkgs; [
      nirir-bar
      # waybar
      # quickshell
      # noctalia-shell
      brightnessctl
      playerctl
      fuzzel
      # rofi
      # mako
      # swaylock
      # swayidle
      awww
      xdg-desktop-portal-gnome
      xdg-desktop-portal-gtk
      banana-cursor
      xwayland-satellite
    ];
  };
}
