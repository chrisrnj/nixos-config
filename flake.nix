{
  description = "My NixOS desktop.";

  inputs = {
    # This is pointing to an unstable release.
    # If you prefer a stable release instead, you can change the word unstable to the latest number shown here: https://nixos.org/download
    # i.e. nixos-24.11
    # Use `nix flake update` to update the flake to the latest revision of the chosen release channel.
    nixpkgs.url = "https://channels.nixos.org/nixos-unstable-small/nixexprs.tar.zst";

    chaotic = {
      url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    apple-silicon = {
      url = "github:nix-community/nixos-apple-silicon";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs-xr = {
      url = "github:nix-community/nixpkgs-xr";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations.Chris = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({
          networking.hostName = "Chris";
        })

        inputs.lanzaboote.nixosModules.lanzaboote
        inputs.nixpkgs-xr.nixosModules.nixpkgs-xr
        inputs.nixcord.nixosModules.nixcord
        inputs.chaotic.nixosModules.default

        ./shared
        ./desktop
      ];
    };
    nixosConfigurations.MacBook-Air-de-Christiano = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      modules = [
        ({
          networking.hostName = "MacBook-Air-de-Christiano";
        })

        inputs.apple-silicon.nixosModules.default
        inputs.nixcord.nixosModules.nixcord
        inputs.chaotic.nixosModules.default

        ./shared
        ./laptop
      ];
    };
  };
}

