{
  description = "UTM NixOS sandbox";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dotfiles = {
      url = "github:steola6564/dotfiles";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  
  outputs = { self, nixpkgs, home-manager, dotfiles, ... }:
  let
    system = "aarch64-linux";
  in {
    nixosConfigurations.nixos-utm = nixpkgs.lib.nixosSystem {
      inherit system;

      modules = [
        ./configuration.nix

	home-manager.nixosModules.home-manager
	{

	  home-manager.useGlobalPkgs = true;
	  home-manager.useUserPackages = true;

	  home-manager.users.steola = {

	    imports = [
	      dotfiles.homeManagerModules.default
	    ];
	  };

	  home-manager.extraSpecialArgs = {
	    username = "steola";
	    homeDirectory = "/home/steola";
	  };
	}
      ];
    };
  };
}
