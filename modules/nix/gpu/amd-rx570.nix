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

    enable32Bit = true;

  };
  environment.variables = {
    ROC_ENABLE_PRE_VEGA = "1";
  };
}
