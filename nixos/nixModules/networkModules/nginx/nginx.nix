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
							proxyPass = "https://crochet-enfance.fr/pages/Accueil.html";
							proxyWebSockets = true;
							index = "Accueil.html";
						};
					};
				};
			};
		};
	};
}
