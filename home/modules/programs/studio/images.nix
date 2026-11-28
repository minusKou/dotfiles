{ pkgs, ... }:
{
  home.packages = [
    pkgs.gimp
    pkgs.image-roll
  ];
}