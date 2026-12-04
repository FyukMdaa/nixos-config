{mulib, ...}:
mulib.module {
  name = "gvfs";

  options.enable = mulib.bool.true;

  always.os = {
    services.gvfs.enable = true;
  };
}
