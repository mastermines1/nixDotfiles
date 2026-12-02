{
  config,
  lib,
  pkgs,
  ...
}: {
  hardware.graphics = {
    # Mesa
    enable = true;
    ## radv: an open-source Vulkan driver from freedesktop
    boot.initrd.kernelModules = ["amdgpu"];
    enable32Bit = true;

  };
  environment.variables = {
    ROC_ENABLE_PRE_VEGA = "1";
  };
}
