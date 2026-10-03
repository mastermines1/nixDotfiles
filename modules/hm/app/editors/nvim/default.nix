{
  pkgs,
  inputs,
  settings,
  ...
}: {
  home.packages = with pkgs; [
    inputs.neovim-nightly-overlay.packages.${pkgs.system}.default
    nixd
    lua-language-server
    sourcekit-lsp
    stylua
    statix
    deadnix
    ripgrep
    gcc
    alejandra
    cppcheck
    astyle
    uncrustify
    gdb
    clang-tools
    typescript-language-server
    # python3Packages.python-lsp-server
    ruff
    tinymist
    typst
    mypy
    bash-language-server
  ];
}
