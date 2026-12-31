{lib, config, ...}:
{
	options = {
		controlCenter.garbageCollect = {
			enable = lib.mkEnableOption "garbage collector";
			dates = lib.mkOption {
				type = lib.types.str;
				default = "weekly";
				description = "how often to run the garbage collector";
			};
			persistent = lib.mkOption {
				type = lib.types.bool;
				default = false;
				description = ''activate persistant garbage collect 
												only useful for non-server appliances
												allows the garbage collect to be done even if the system wasn't up at midnight'';
			};
		};
	};

	config.nix = let cfg = config.controlCenter.garbageCollect; in {
		gc = lib.mkIf cfg.enable {
			automatic = true;
			dates = cfg.dates;
			persistent = cfg.persistent;
		};		
	};
}
