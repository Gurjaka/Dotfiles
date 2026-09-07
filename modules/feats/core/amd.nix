{
  flake.nixosModules.amd = {pkgs, ...}: {
    boot.initrd.kernelModules = ["amdgpu"];
    hardware = {
      graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
          mesa.opencl
        ];
      };
    };
  };
}
