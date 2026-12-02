{pkgs, ...}: {
  fonts.packages = with pkgs; [
    nerd-fonts.inconsolata
    powerline
    inconsolata
    iosevka
    font-awesome
    terminus_font
    meslo-lgs-nf
    arkpandora_ttf
  ];
}
