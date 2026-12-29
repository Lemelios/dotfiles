{lib, pkgs, config, ...}:

{
	options = {
		controlCenter.git = {
			enable = lib.mkEnableOption "git";
		};
	};
	
	config = {
		programs.git = lib.mkIf config.controlCenter.git.enable{
			enable = true;
			prompt.enable = true;
		};
  };
}
