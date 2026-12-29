{ lib , config, ...} : 

{
	
	options = {
		controlCenter.bluetooth = {
			enable = lib.mkEnableOption "bluetooth";
		};
	};

	config = {
		hardware.bluetooth = lib.mkIf config.controlCenter.bluetooth.enable {
			enable = true;
			powerOnBoot = true; 
			network = {
			  General = {
				  DisableSecurity = true;
		    };
			};
		};
	};
 
}
