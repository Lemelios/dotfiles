{lib, config, inputs, ...}:

{
	imports = [ inputs.lazyvim.homeManagerModules.default ];
	
	options = {

	};

	config = {
		programs.lazyvim = {
			enable = true;
			extras = {
				lang.nix.enable = true;
			};
		};

		programs.neovim = {
			enable = true;
			defaultEditor = true; 
			initLua = lib.strings.fileContents ./init.lua;
		};
	};
}
