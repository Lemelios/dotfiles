# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, inputs, pkgs-unstable, ... }:

let 
  dotfiles = ../../..;
	nix-home = ../..;
	cfg = config.controlCenter;
in 
{
	
	nixpkgs = {
		config =  {
			allowUnfree = true;
			permittedInsecurePackages = [
				"quickjs-2025-09-13-2"
			];
		};
	};

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      (nix-home + /nixModules/networkModules/networkServices.nix)
			(nix-home + /nixModules/systemModules/systemServices.nix)
			(nix-home + /nixModules/guiModules/GuiUtilApps.nix)
    ];  
 

	controlCenter = {
		
		/* 
		controlCenter should be the only thing apart from home-manager to have a place inside configuration.nix, as of 492539 it is not yet the case but every commit goes for it more

		home-manager needs to be there, as least for now but i could probably make another file for it later

		every configuration bit has a special area in the control center, if anything is missing feel free to open an issue 

		the organisation is purely empirical, will probably switch to something more logical later. 

		user configuration is now the only thing that is not here, it will probably be ported to this control center in a later update but not yet considering it works fine like that and is still pretty organized, and there is some more work to do before thinking about optimizations like that. 
		*/

		######### General controls #########
		/*
		general = {
			timezone = "Europe/Paris";
			local = "fr_FR.UTF-8";
			keymap = "fr";
		};
		*/
		
		######### System controls ######### nixModules/systemModules/$.nix
		
		bootloader = {
			loader = "grub";
			grub = {
				useOSProber = true;
				theme = "minegrub";
			};
		};

		garbageCollect = {
			enable = true; 
			dates = "weekly";
			persistent = true;
		};

		power = {
			enableUPower = true;
			low = 20;
		};

		###################################
	

		######### Network controls ######### nixModules/networkModules/$.nix

		bluetooth.enable = true;

		git.enable = true;

		ssh.enable = true;

		####################################
		
	};
  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Select internationalisation properties.
  i18n.defaultLocale = "fr_FR.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };
  

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "fr";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."balthazar" = {
    isNormalUser = true;
    description = "Balthazar Charvet";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [];
		uid = 1000;
  };
  
  # Home-manager config

	home-manager = {
		useUserPackages = true;
		useGlobalPkgs = true;
		backupFileExtension = "backup";
    users.balthazar = { config, ... }: {
			imports = [ (nix-home + /nixModules/homeManagerModules/home.nix) ];

			controlCenter.user = {
				username = "balthazar";
				homeDir = "/home/balthazar";
				userPath = [ "${config.controlCenter.user.homeDir}/pbin" ];
				sessionVars = {
					IP = "83.202.128.51";
				};
			};
		};
		extraSpecialArgs = { inherit inputs; };
	}; 
  

  # List packages installed in system profile. To search, run:
  # $ nix search wget

  environment.systemPackages = with pkgs; [

    # Utils
    neovim
    bat
    vscodium
		libnotify
    lsd
    tree 
    quickshell 
    killall
    zip 
    unzip 
    croc	
		inxi #hardware info
		nix-tree # =?> to check for dependency use 
		fzf
		ocamlPackages.utop
		
		# Hyprland
		wev
    hyprlauncher
    wallrizz 
		hyprpaper

    #browsers
		firefox-devedition
    brave

    # funziz
    ani-cli
    ani-skip
    lolcat
    figlet
		cmatrix
		cbonsai

		# pixie config 
		(inputs.pixie-sddm.packages.${pkgs.stdenv.hostPlatform.system}.pixie-sddm.override {
      background = dotfiles + /Images/Wallpapers/Kath.png; 
			avatar = dotfiles + /Images/Avatars/amon2.png;      
			accentColor = "#317860";          # Hex color code
      autoColor = true;                 # true/false
      backgroundColor = "#1A1C1E";      # Hex color code
      textColor = "#E2E2E6";            # Hex color code
      fontFamily = "Terminess Nerd Font Proto";    # Font family name (must be installed system-wide)
    })

  ];
	
	fonts.packages = with pkgs; [
		material-symbols
		nerd-fonts.bigblue-terminal
		nerd-fonts.terminess-ttf
	];

  programs.hyprland = {
  	enable = true;
		withUWSM = true;
		xwayland.enable = true;
  };
	
	# Services

  xdg.portal = { 
  	enable = true; 
		extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
  };

	# login manager config 

	services.displayManager = {
		autoLogin = {
			enable = true;
			user = "balthazar";
		};
		sddm = {
			enable = true;
			theme = "pixie";
			wayland.enable = true;

			enableHidpi = false; 

			settings = {
								
			};

			autoNumlock = true;

			package = pkgs.kdePackages.sddm; 

			extraPackages = [
				pkgs.kdePackages.qtsvg
				pkgs.kdePackages.qtdeclarative
				pkgs.kdePackages.qt5compat
			];
		};
	};

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; 
}
