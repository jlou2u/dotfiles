{ pkgs, lib, ... }:

{
    # Preserve the original ordering after packages supplied by program modules.
    home.packages = lib.mkAfter [

    # haskell
    pkgs.cabal-install
    pkgs.ghc
    pkgs.haskell-language-server
    pkgs.haskellPackages.hie-bios
    pkgs.haskellPackages.stack
    pkgs.haskellPackages.stylish-haskell

    # python
    (pkgs.python3Full.withPackages (ps: with ps; [
      black
      bokeh
      click
      cython
      flake8
      flask
      gensim
      hypothesis
      ipython
      isort
      jupyter
      matplotlib
      networkx
      numba
      numexpr
      pandas
      pip
      powerline
      psycopg2
      pyarrow
      pyls-isort
      pyls-memestra
      pylsp-rope
      python-lsp-black
      python-lsp-ruff
      python-lsp-server
      pymongo
      pyrsistent
      pytest
      requests
      scipy
      seaborn
      sqlalchemy
      statsmodels
      # torchWithCuda
      virtualenv
      websockets
      xarray
    ]))

    pkgs.ack
    pkgs.alacritty
    pkgs.any-nix-shell        # fish support for nix shell
    pkgs.bash
    pkgs.bat                  # A cat(1) clone with wings.
    pkgs.bottom               # alternative to htop & ytop
    pkgs.btop
    pkgs.bzip2
    pkgs.coreutils
    pkgs.docker
    pkgs.docker-compose
    pkgs.drawio               # diagram design
    pkgs.eza                  # a better `ls`
    pkgs.fd
    pkgs.findutils
    pkgs.fzf
    pkgs.htop
    pkgs.inetutils
    pkgs.lazygit              # terminal git ui
    pkgs.ncdu                 # disk space info (a better du)
    pkgs.nerdfonts
    pkgs.nodejs
    # pkgs.ollama
    pkgs.pwgen
    pkgs.ripgrep
    pkgs.sbt
    pkgs.silver-searcher
    pkgs.time
    pkgs.tree
    pkgs.vscode
    pkgs.xz
  ];
}
