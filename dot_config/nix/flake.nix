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
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nixpkgs,
      home-manager,
      treefmt-nix,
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
      mkHost =
        name: extraModules:
        nix-darwin.lib.darwinSystem {
          system = "aarch64-darwin";
          specialArgs = { inherit self; };
          modules =
            commonModules
            ++ extraModules
            ++ [
              {
                networking.hostName = name; # also sets LocalHostName
                networking.computerName = name;
              }
            ];
        };
    in
    {
      formatter.${system} = treefmtEval.config.build.wrapper;

      # The attribute name is also the machine's hostname, so once a host has
      # switched once, `sudo darwin-rebuild switch --flake ~/.config/nix` picks it.
      darwinConfigurations."arthur-mbp-m1" = mkHost "arthur-mbp-m1" [ ./modules/tailscale-ssh.nix ];
      darwinConfigurations."zaphod-mbp-m5" = mkHost "zaphod-mbp-m5" [ ];

      # Expose the package set, including overlays, for convenience.
      darwinPackages = self.darwinConfigurations."zaphod-mbp-m5".pkgs;
    };
}
