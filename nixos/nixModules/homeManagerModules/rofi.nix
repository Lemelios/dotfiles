{lib, config, pkgs, ...}:

{
	options = {

	};

	config = {
		programs.rofi = {
			enable = true;
			plugins = with pkgs; [
				rofi-calc
				rofimoji
				rofi-file-browser
				rofi-rbw-wayland
				rofi-vpn
				rofi-bluetooth
				rofi-network-manager
				rofi-power-menu
			];
		};
	};
}
