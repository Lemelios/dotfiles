{config, lib, nixpkgs, ...}:

{
	options = {
		controlCenter.bootloader = {
			loader = lib.mkOption {
				type = lib.types.enum [ "systemd-boot" "grub" ];
				default = "grub";
				description = "bootloader to use for the system";
			};
			grub = {
				theme = lib.mkOption {
					type = lib.types.enum [ "default" "minegrub" ];
					default = "default";
					description = "theme to use for grub bootloader";
				};
				useOSProber = lib.mkEnableOption "os-prober";
			};
		};
	};
	config = let cfg = config.controlCenter.bootloader; in {
		boot.loader = {
			systemd-boot = lib.mkIf (cfg.loader == "systemd-boot"){
				enable = true;
			};
			grub = lib.mkIf (cfg.loader == "grub") {
				enable = true;
				efiSupport = true;
				efiInstallAsRemovable = false;
				device = "nodev";
				useOSProber = cfg.grub.useOSProber; 

				minegrub-world-sel = lib.mkIf (cfg.grub.theme == "minegrub") {
					enable = true; 
					customIcons = with config.system; [
						{
							inherit name;
							lineTop = with nixos; distroName + " " + codeName + " (" + version + ")";
							lineBottom = "Survival Mode, Cheats On, Version: " + nixos.release;
							imgName = "nixos";
						}
					];
				};
			};
			efi.canTouchEfiVariables = true;
		};
	};
}
