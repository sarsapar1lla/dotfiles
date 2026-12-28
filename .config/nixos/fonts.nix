{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    adwaita-fonts
    nerd-fonts.caskaydia-cove
    nerd-fonts.caskaydia-mono
  ];
}
