{
  description = "nixos flake";

  inputs = {
    pdfcat = {
      url = "github:pdfcat/pdfcat";
      flake = false;
    };
    subtitler = {
      url = "github:subtitle-rs/subtitler";
      flake = false;
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin = {
      url = "github:catppuccin/nix/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin-palette = {
      url = "github:catppuccin/palette";
      flake = false;
    };

    catppuccin-hyprland = {
      url = "github:catppuccin/hyprland/v1.3";
      flake = false;
    };

    # Wrapper requires commit b5c0b33e78a7a625d858edb0c7f6e3fd127579ba
    hyprsunset.url = "github:hyprwm/hyprsunset";

    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    wrappers.url = "github:nix-community/nix-wrapper-modules";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    hyprland.url = "github:hyprwm/hyprland/v0.57.2";
    # hyprland-scroll-overview = {
    #   url = "github:yayuuu/hyprland-scroll-overview";
    #   inputs.hyprland.follows = "hyprland";
    # };
    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins/v0.57.0";
      inputs.hyprland.follows = "hyprland";
    };

    musnix.url = "github:musnix/musnix";
    nix-flatpak.url = "github:gmodena/nix-flatpak/latest";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    deploy-rs.url = "github:serokell/deploy-rs";

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";
    cshell = {
      url = "github:Ceedrich/cshell-qs";
      flake = false;
    };
    ceedrichVim.url = "github:Ceedrich/neovim-config";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {flake-parts, ...}:
    flake-parts.lib.mkFlake {inherit inputs;} (
      {...}: {
        systems = ["x86_64-linux"];
        imports = [
          inputs.home-manager.flakeModules.home-manager
          inputs.wrappers.flakeModules.wrappers
          {perSystem.wrappers.control_type = "build";}
          (inputs.import-tree ./modules)
        ];
        perSystem = {pkgs, ...}: {
          formatter = pkgs.alejandra;
        };
      }
    );
}
