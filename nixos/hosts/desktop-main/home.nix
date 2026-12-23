{
  pkgs,
  lib,
  config,
  ...
}:

let
  mkSym = config.lib.file.mkOutOfStoreSymlink;
  dotDir = "/home/tannerw/.dotfiles";
in
{
  myModBash.enable = true;
  myModCemu.enable = true;
  myModCliPrograms.enable = true;
  myModFish.enable = true;
  myModJunction.enable = true;
  myModNeovim.enable = true;
  myModNiri.enable = true;
  myModSioyek.enable = true;
  myModTerminal.enable = true;
  myModXmonad.enable = true;

  home.username = "tannerw";
  home.homeDirectory = "/home/tannerw";
  home.stateVersion = "26.05";

  programs = {
    home-manager.enable = true;
    keepassxc.enable = true;
    discord.enable = true;
  };

  home.packages = with pkgs; [
    galaxy-buds-client
    moonlight-qt
    newsflash

    celluloid
    loupe
    gnome-obfuscate
    paper-clip
    pinta

    signal-desktop
    kdePackages.kleopatra

    fragments
    proton-vpn
    openvpn

    rnote
    wordbook
    gnome-calculator
    gnome-graphs
    hieroglyphic
    typst
    typstyle
  ];

  xdg.configFile."niri/config.kdl".source = mkSym "${dotDir}/.config/niri/config_desktop_main.kdl";
  xdg.configFile."noctalia/desktop-main.toml".source = mkSym "${dotDir}/.config/noctalia/desktop-main.toml";
  xdg.configFile."gdb/gdbinit".source = mkSym "${dotDir}/.config/gdb/gdbinit";
  xdg.configFile."MangoHud/MangoHud.conf".source = mkSym "${dotDir}/.config/MangoHud/MangoHud.conf";
}
