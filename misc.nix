{ pkgs, ... }:
{
    time.timeZone = "Asia/Hong_Kong";

    services.earlyoom.enable = true;
    services.system76-scheduler = {
        enable = true;
        settings.processScheduler = {
            enable = true;
            foregroundBoost.enable = true;
        };
    };

    nix.settings = {
        experimental-features = [ "nix-command" "flakes" ];
        auto-optimise-store = true;
    };
    nix.gc.automatic = true;
    nix.optimise.automatic = true;

    system.stateVersion = "26.05";
}
