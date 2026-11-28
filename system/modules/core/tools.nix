{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
     android-tools
     btop
     curl
     eza
     fastfetch
     fish
     fzf
     neovim
     pciutils
     qbittorrent
     sbctl
     scrcpy
     starship
     tlp
     tree
     unzip
     v4l-utils
     wget
     zip
  ];

  services.usbmuxd.enable = true;
}
