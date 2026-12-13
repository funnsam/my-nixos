{ pkgs, ... }:
{
    # bluetooth
    hardware.bluetooth.enable = true;
    boot.kernelModules = [ "btusb" ];

    # video
    hardware.graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
            intel-media-driver
        ];
    };

    # sound
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };

    # network
    networking = {
        networkmanager.enable = true;
        networkmanager.dns = "none";

        hostName = "nixos";
        nameservers = [ "1.1.1.1" "1.0.0.1" ];

        firewall = {
            allowedTCPPorts = [ 3535 3600 ];
            checkReversePath = "loose";
        };

        wg-quick.interfaces = {
            wg0 = {
                address = [ "10.10.88.3/24" ];
                dns = [ "1.1.1.1" "1.0.0.1" ];
                privateKeyFile = "/home/funnsam/Projects/system/my-nixos/secrets/wg_privatekey";
                autostart = false;

                peers = [
                    {
                        publicKey = "KR5jn7UVNEeulEVclvC8EOgM8rLk7pCHEmEtkq5RTEs=";
                        allowedIPs = [ "0.0.0.0/0" ];
                        endpoint = "89.58.2.154:58594";
                        persistentKeepalive = 25;
                    }
                ];
            };
        };
    };
    services.resolved.enable = false;
}
