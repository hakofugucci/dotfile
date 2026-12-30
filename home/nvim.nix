{ pkgs, ... }: {
  home.packages = with pkgs; [
    neovim
    lua-language-server
    nixd
    nixfmt
    clang-tools
    vscode-langservers-extracted
    emmet-language-server
    rust-analyzer
    ruff
    stylua
    prettier
    rustfmt
    tree-sitter
    imagemagick
    clang
  ];
}
