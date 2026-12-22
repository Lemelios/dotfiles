{lib, config, builtins, ...}:

{
	
	imports = [];

	options = {
		
	};

	config = {
		service.nginx = {
			enable = true;

			virtualHosts = {
				"crochet-enfance.fr" = {
					root = "/var/data/crochet-enfance";
					enableACME = true;
					forceSSL = true;
					listen = 80;

					location = {
						"/" = {
							alias = "/pages";
							proxyWebSockets = true;
							index = "Accueil.html";
						};
					};
				};
			};
		};
	};
}
