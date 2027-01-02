{ lib, pkgs, ... }:

{
  boot.kernelPackages = lib.mkForce pkgs.linuxPackages_latest_xen_dom0;
}
