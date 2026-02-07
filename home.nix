{ config, pkgs, ... }:
let
  # Fetch the catppuccin alacritty repository
  catppuccinAlacritty = pkgs.fetchFromGitHub {
    owner = "catppuccin";
    repo = "alacritty";
    rev = "main"; # Use the latest revision or a specific commit hash
    sha256 = "sha256-H8bouVCS46h0DgQ+oYY8JitahQDj0V9p2cOoD4cQX+Q=";
  };
in
{
  home.username = "matthew";
  home.homeDirectory = "/home/matthew";
  home.stateVersion = "25.11";

  programs = {
    bash = {
      enable = true;
      shellAliases = {
        vim = "nvim";
      };
    };
    alacritty = {
      enable = true;
      settings = {
        general.import = [ "${catppuccinAlacritty}/catppuccin-mocha.toml" ];
        window.opacity = 0.8;
	font.normal = {
	  family = "RobotoMono Nerd Font";
	  style = "Regular";
	};
      };
    };
    bat = {
      enable = true;
      config = {
        theme = "Catppuccin Mocha";
	style = "numbers,changes,grid";
	paging = "auto";
      };
    };
  };

  home.packages = with pkgs; [
    tree
    bat
  ];
}
