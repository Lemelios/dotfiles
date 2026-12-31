{lib, config, pkgs, inputs, ...}:

{
	imports = [
		./discord.nix
		./kitty.nix
		./neovim/neovim.nix 
		./hyprpaper.nix
		./rofi.nix
	];

	options = {
		controlCenter.user = {
			username = lib.mkOption {
				type = lib.types.str;
				default = "balthazar";
				description = "the username of the default user on the system, if more users are to be created, they would be added independently";
			};
			homeDir = lib.mkOption {
				type = lib.types.str;
				default = "/home/balthazar";
			};
			userPath = lib.mkOption {
				type = lib.types.listOf lib.types.str;
				default = [];
				description = "the paths added to the default user's personal PATH variable";
			};
			sessionVars = lib.mkOption {
				type = lib.types.attrs;
				default = {};
			};
		};
	};

	config = 
		let 
			cfg	= config.controlCenter.user;
		in{
		home = {
			username = cfg.username;
			homeDirectory = cfg.homeDir;
			stateVersion = "26.05";
			sessionPath = cfg.userPath;
			sessionVariables = cfg.sessionVars;
		};
	};
}
