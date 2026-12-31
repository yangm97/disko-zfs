{ withSystem, ... }:
{
  flake.nixosModules.default =
    { lib, pkgs, ... }:
    {
      imports = [ ./modules ];
      disko.zfs.package = lib.mkDefault (
        withSystem pkgs.stdenv.hostPlatform.system ({ self', ... }: self'.packages.default)
      );
    };
}
