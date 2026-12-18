{
  config,
  pkgs,
  lib,
  ...
}:

{
  imports = [
    ./go.nix
    ./emacs.nix
    ./nvim.nix
    ./zed.nix
    ./cpp.nix
    # ./zig.nix
  ];

  ##########################################################################
  # Packages added to the user profile
  ##########################################################################
  home.packages = with pkgs; [
    nix-prefetch-scripts
    direnv
    ngrok
    postgresql
    bun
    jq
    uv
    pnpm
    vscode
    act
    httpie
    libtool
    gnupg
    lazygit
    jujutsu
    nodejs_22
    docker
    hugo
    imagemagick
    basedpyright
    dbeaver-bin
    parquet-tools
    gnumake
    just
    cmake-language-server
    yaml-language-server
    vscode-extensions.vadimcn.vscode-lldb
    vscode-extensions.ms-vscode.cpptools
    vscode-langservers-extracted
    nixd
    nixfmt
    cutter
    wireshark
    gh
  ];

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      gpg.format = "ssh";
      user.signingkey = "${config.home.homeDirectory}/.ssh/github_signing.pub";
      commit.gpgsign = true;
    };
    lfs.enable = true;
    ignores = [
      ".envrc"
      "**/.claude/settings.local.json"
    ];
  };

  ##########################################################################
  # Environment variables for every shell (bash, zsh, fish …)
  ##########################################################################
  home.sessionVariables = {
    EDITOR = "nvim";
    CODELLDB = "${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb";
    OPENDEBUGAD7 = "${pkgs.vscode-extensions.ms-vscode.cpptools}/share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/OpenDebugAD7";
  };
}
