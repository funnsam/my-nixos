{ config, inputs, pkgs, system, ... }:
{
    nixpkgs.config = {
        allowUnfree = true;
        permittedInsecurePackages = [
            # "ventoy-1.1.18"
        ];
    };

    # unstable packages
    nixpkgs.overlays = [
        (final: prev: {
            unstable = import inputs.nixpkgs-unstable {
                inherit (prev.stdenv.hostPlatform) system;
                inherit (config.nixpkgs) config;
            };
        })
    ];

    environment.sessionVariables = {
        EDITOR = "nvim";
        NIXOS_OZONE_WL = "1";
        QT_QPA_PLATFORMTHEME = "qt6ct";
    };

    programs = {
        zsh.enable = true;

        hyprland = {
            enable = true;
            xwayland.enable = true;
        };

        steam.enable = true;
        gamemode.enable = true;

        nix-ld = {
            enable = true;
            libraries = with pkgs; [
                stdenv.cc.cc
            ];
        };

        virt-manager.enable = true;

        direnv = {
            enable = true;
            nix-direnv.enable = true;
        };
        obs-studio = {
            enable = true;
            plugins = with pkgs.obs-studio-plugins; [
                wlrobs
            ];
        };
    };

    environment.systemPackages = with pkgs; [
        # --- important stuff
        mesa

        # --- compositor stuff
        bibata-cursors
        hyprpaper
        hyprpicker
        hyprprop
        # hyprscreenshot
        (unstable.callPackage ./programs/hyprscreenshot.nix {})
        tofi

        # --- status bar stuff
        dunst
        playerctl
        waybar

        # --- cli
        fastfetch
        jq
        ripgrep
        tinyxxd
        unzip
        wget
        wireguard-tools
        wl-clipboard

        # --- tui
        htop
        neovim
        tmux

        # --- gui
        discord
        featherpad
        feh
        ghostty
        gimp
        gparted
        inkscape
        nemo

        # --- browsers
        chromium
        firefox

        # --- games
        ckan
        prismlauncher
        unstable.openttd-jgrpp
        unstable.osu-lazer-bin

        # --- hw dev
        freecad
        kicad

        # --- sw dev
        android-studio
        android-tools
        gcc
        git
        gnumake
        godot
        jetbrains.idea
        lldb
        python3
    ];

    fonts.packages = with pkgs; [
        noto-fonts
        noto-fonts-cjk-sans
        noto-fonts-cjk-serif
        noto-fonts-color-emoji
        nerd-fonts.fira-code
    ];

    xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
            xdg-desktop-portal-hyprland
            xdg-desktop-portal-gtk
        ];
        config.common.default = [ "hyprland" "gtk" ];
    };

    security.polkit = {
        enable = true;
        enablePkexecWrapper = true;
    };
    virtualisation.libvirtd = {
        enable = true;
        qemu = {
            swtpm.enable = true;
        };
    };
}
