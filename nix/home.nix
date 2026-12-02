{ pkgs, lib, ... }:
let
  enabledBundles = import ./bundles.nix;

  bundlePackages = {
    python = with pkgs; [
      pyright
      black
      isort
      ruff
      mypy
      pylint
      (python3.withPackages (pythonPackages: [ pythonPackages.debugpy ]))
    ];

    ccpp = with pkgs; [
      clang-tools
    ];

    rust = with pkgs; [
      cargo
      rustc
      rust-analyzer
      rustfmt
      clippy
    ];

    latex = with pkgs; [
      texlab
      texlivePackages.chktex
      texlivePackages.latexindent
      texlivePackages.latexmk
      texlive.combined.scheme-medium
    ];

    typst = with pkgs; [
      typst
      tinymist
      websocat
    ];
  };

  unknownBundles = builtins.filter (bundle: !(builtins.hasAttr bundle bundlePackages)) enabledBundles;
  selectedPackages = lib.concatMap (bundle: bundlePackages.${bundle}) enabledBundles;
  luaBundleManifest =
    "return { " + builtins.concatStringsSep ", " (map builtins.toJSON enabledBundles) + " }\n";

  nvimTools = with pkgs; [
    git
    ripgrep
    fzf
    fd
    curl
    stdenv.cc
    gnumake
    tree-sitter

    lua-language-server
    stylua
    bash-language-server
    shellcheck
    shfmt
    selene
    vscode-langservers-extracted
    marksman
    taplo
    prettier
    yaml-language-server
    yamlfmt
    markdownlint-cli
    yamllint
  ] ++ selectedPackages;

  # nvim with the tools above on its own PATH only
  nvim = pkgs.symlinkJoin {
    name = "neovim-with-tools";
    paths = [ pkgs.neovim ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/nvim --prefix PATH : ${lib.makeBinPath nvimTools}
    '';
  };
in
assert unknownBundles == [ ];
{
  home.stateVersion = "26.05";

  home.packages = [ nvim ];

  xdg.dataFile."nvim/nix-bundles.lua".text = luaBundleManifest;

  programs.home-manager.enable = true;
}
