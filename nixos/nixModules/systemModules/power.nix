{lib, config, ...}: 

{
	options = {
		controlCenter.power = {
			enableUPower = lib.mkEnableOption "upower";
			low = lib.mkOption {
				type = lib.types.int;
				default = 20;
				description = "battery level regarded as low";
			};
		};
	};

	config = let cfg = config.controlCenter.power; in {
		services.upower = lib.mkIf cfg.enableUPower{ 
			enable = true;
			usePercentageForPolicy = true;
			percentageLow = cfg.low;
		};
	};
	
}
