{
  description = "Doug's Neovim Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    flake-utils.url = "github:numtide/flake-utils";

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      treefmt-nix,
    }:
    {
      # Modules for use in other flakes:
      homeManagerModules.neovim = import ./modules/home-manager.nix self;
    }
    // flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        neovim = pkgs.callPackage ./package.nix { };

        treefmtEval = treefmt-nix.lib.evalModule pkgs {
          projectRootFile = "flake.nix";
          programs.nixfmt.enable = true;
          programs.stylua.enable = true;
        };

      in
      {
        # Packages provided by `nix build` and `nix run`:
        packages = {
          default = neovim;
          inherit neovim;
        };

        # Formatter provided by `nix fmt`:
        formatter = treefmtEval.config.build.wrapper;

        # Checks run by `nix flake check`:
        checks = {
          formatting = treefmtEval.config.build.check self;

          # Neovim exits with 0 after a configuration error, so fail on
          # output to stderr. Open a file to run the file autocommands, and make
          # sure that the configuration loaded.
          startup = pkgs.runCommand "neovim-startup" { } ''
            export HOME=$TMPDIR
            ${neovim}/bin/nvim --headless ${./flake.nix} +'lua assert(package.loaded.config)' +qa 2> errors
            if [ -s errors ]; then
              cat errors
              exit 1
            fi
            touch $out
          '';
        };
      }
    );
}
