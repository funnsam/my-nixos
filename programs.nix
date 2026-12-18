{ config, inputs, pkgs, ... }:
{
    nixpkgs.config = {
        allowUnfree = true;
        permittedInsecurePackages = [
            # "ventoy-1.1.18"
        ];
    };

    nixpkgs.overlays = [
        (final: prev: {
            unstable = import inputs.nixpkgs-unstable {
                inherit (prev.stdenv.hostPlatform) system;
                inherit (config.nixpkgs) config;
            };
        })
    ];

    programs = {
        zsh.enable = true;

        hyprland.enable = true;
        hyprland.xwayland.enable = true;

        steam.enable = true;

        nix-ld = {
            enable = true;
            libraries = with pkgs; [
                stdenv.cc.cc
            ];
        };

        virt-manager.enable = true;
    };
    security.polkit = {
        enable = true;
        enablePkexecWrapper = true;
    };

    environment.systemPackages = with pkgs; [
        # important stuff
        mesa

        # cli utils
        fastfetch
        jq
        ripgrep
        tinyxxd
        unzip
        wget

        # tui utils
        htop
        neovim
        tmux

        # gui apps
        firefox

        # sw dev
        git
        gcc
        gnumake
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

    virtualisation.libvirtd = {
        enable = true;
        qemu = {
            swtpm.enable = true;
        };
    };

    xdg.portal = {
        enable = true;
        extraPortals = with pkgs; [
            xdg-desktop-portal-hyprland
            xdg-desktop-portal-gtk
        ];
        config.common.default = [ "hyprland" "gtk" ];
    };

    environment.sessionVariables = {
        NIXOS_OZONE_WL = "1";
        QT_QPA_PLATFORMTHEME = "qt6ct";
    };
}
