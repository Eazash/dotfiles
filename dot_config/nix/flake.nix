{
  description = "system flake";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    treefmt-nix.url = "github:numtide/treefmt-nix";
    treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

    # Personal agent skills. Pinned in flake.lock; pick up new commits with
    # `nix flake update skills`, then rebuild.
    skills.url = "git+ssh://git@github.com/Eazash/skills";
    skills.flake = false;
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      home-manager,
      treefmt-nix,
      skills,
    }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
      treefmtEval = treefmt-nix.lib.evalModule pkgs {
        projectRootFile = "flake.nix";
        programs.nixfmt.enable = true;
      };
      commonModules = [
        ./modules/packages.nix
        ./modules/zsh.nix
        ./modules/security.nix
        ./modules/system.nix
        ./modules/system-defaults.nix
        ./modules/homebrew-bootstrap.nix
        ./modules/configuration.nix
        home-manager.darwinModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.ezra = import ./modules/home.nix;
          home-manager.backupFileExtension = "home-manager-backup";
        }
      ];
    in
    {
      formatter.${system} = treefmtEval.config.build.wrapper;

      # Build darwin flake using:
      # $ sudo darwin-rebuild build --flake .#m1
      darwinConfigurations."m1" = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = { inherit self; };
        modules = commonModules;
      };

      darwinConfigurations."m5" = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = { inherit self; };
        modules = commonModules;
      };

      # Expose the package set, including overlays, for convenience.
      darwinPackages = self.darwinConfigurations."m1".pkgs;
    };
}
