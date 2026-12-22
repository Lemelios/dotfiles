{lib, config, ... }:
{
	services.openssh = {
		enable = true;
		openFirewall = true;
		settings = {
			PasswordAuthentication = false;
			PermitRootLogin = "no";
			MaxAuthTries = 3;
		};
	};
}
