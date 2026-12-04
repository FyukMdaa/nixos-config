{
  mulib,
  host,
  pkgs,
  ...
}: let
  extensions = [
    "kawarimidoll/gh-q"
    "dlvhdr/gh-dash"
  ];
in
  mulib.module {
    name = "gh";

    options.enable = [host.feat.cli];

    home = {lib, ...}: {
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

      home.activation.installGhExtensions = lib.hm.dag.entryAfter ["installPackages"] ''
        (
          export PATH="${lib.makeBinPath [
          pkgs.git
          pkgs.gh
        ]}:$PATH"

          extensionDir="''${XDG_DATA_HOME:-$HOME/.local/share}/gh/extensions"

          for extension in ${lib.escapeShellArgs extensions}; do
            name="''${extension##*/}"

            if [[ -e "$extensionDir/$name" ]]; then
              continue
            fi

            if ! run gh extension install "$extension"; then
              echo "Warning: Failed to install $extension" >&2
            fi
          done
        )
      '';
    };

    send.zenoSnippets =
      map
      ({
        keyword,
        snippet,
      }: {
        name = snippet;
        inherit keyword snippet;
      })
      [
        {
          keyword = "Ghrv";
          snippet = "gh repo view";
        }
        {
          keyword = "Ghpl";
          snippet = "gh pr list";
        }
        {
          keyword = "Ghpc";
          snippet = "gh pr create";
        }
        {
          keyword = "Ghpv";
          snippet = "gh pr view";
        }
        {
          keyword = "Ghpd";
          snippet = "gh pr diff";
        }
        {
          keyword = "Ghps";
          snippet = "gh pr status";
        }
        {
          keyword = "Ghpk";
          snippet = "gh pr checkout {{number}}";
        }
        {
          keyword = "Ghpt";
          snippet = "gh pr checks";
        }
        {
          keyword = "Ghpm";
          snippet = "gh pr merge";
        }
        {
          keyword = "Ghil";
          snippet = "gh issue list";
        }
        {
          keyword = "Ghic";
          snippet = "gh issue create";
        }
        {
          keyword = "Ghiv";
          snippet = "gh issue view {{number}}";
        }
        {
          keyword = "Ghrl";
          snippet = "gh run list";
        }
        {
          keyword = "Ghrw";
          snippet = "gh run watch";
        }
        {
          keyword = "Ghrf";
          snippet = "gh run view --log-failed";
        }
        {
          keyword = "Ghwl";
          snippet = "gh workflow list";
        }
        {
          keyword = "Ghwr";
          snippet = "gh workflow run";
        }
      ];
  }
