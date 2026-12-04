{
  mulib,
  host,
  ...
}:
mulib.module {
  name = "gh";

  options.enable = [host.feat.cli];

  home = {
    programs.gh = {
      enable = true;

      settings = {
        git_protocol = "ssh";
        prefer_editor_prompt = "enabled";
        prompt = "enabled";
        color_labels = "enabled";
        telemetry = "disabled";
      };
    };
  };
}
