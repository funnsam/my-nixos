{ config, pkgs, ... }:
{
    home.sessionVariables = {};
    home.shell.enableZshIntegration = true;

    programs = {
        zsh = {
            enable = true;
            oh-my-zsh = {
                enable = true;
                theme = "robbyrussell";
                plugins = [
                    "git"
                    "z"
                ];
            };
            initContent = "fastfetch";
            shellAliases = {
                zigb = "zig build -fincremental";
                zigstd = "zig std --port 3000";
            };
        };
    };

    home.packages = with pkgs; [];
}
