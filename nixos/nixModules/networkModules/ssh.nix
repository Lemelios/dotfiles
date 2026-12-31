{lib, config, ... }:
{

	options = {
		controlCenter.ssh = {
			enable = lib.mkEnableOption "ssh";
			host = {
				openFirewall = lib.mkEnableOption "open firewall";
			};
		};
	};
	config = {
		services.openssh = lib.mkIf config.controlCenter.ssh.enable{
			enable = true; 
			openFirewall = config.controlCenter.ssh.host.openFirewall;
			settings = { 
				PasswordAuthentication = false; 
				PermitRootLogin = "no"; 
				MaxAuthTries = 3; 
			}; 
		};
	};
}
