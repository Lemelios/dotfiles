{lib, config, pkgs, ...}:

{
	environment.systemPackages = with pkgs; [
		vlc
		firefox-devedition
		intellij-idea
	];
}

