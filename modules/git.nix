{
  mulib,
  host,
  pkgs,
  ...
}:
mulib.module {
  name = "git";

  options.enable = [host.feat.cli];

  os.environment.systemPackages = [pkgs.git];

  home = {constants, ...}: {
    programs.git = {
      enable = true;
      lfs.enable = true;

      settings = {
        user = {
          name = constants.username;
          email = constants.useremail;
        };

        init.defaultBranch = "main";

        pull = {
          rebase = false;
          ff = "only";
        };

        push = {
          default = "simple";
          autoSetupRemote = true;
        };

        fetch.prune = true;

        merge.conflictStyle = "zdiff3";

        rerere = {
          enabled = true;
          autoupdate = false;
        };

        diff = {
          algorithm = "histogram";
          colorMoved = "default";
        };

        commit.verbose = true;
        help.autocorrect = 0;

        branch.sort = "-committerdate";
        tag.sort = "version:refname";

        status = {
          branch = true;
          showStash = true;
        };

        column.ui = "auto";

        rebase = {
          autoSquash = true;
          autoStash = false;
        };
      };
    };
  };

  send.zenoSnippets = [
    {
      name = "git add -p .";
      keyword = "Gad";
      snippet = "git add -p .";
    }
    {
      name = "git commit";
      keyword = "Gcm";
      snippet = "git commit -m \"{{commit_message}}\"";
    }
    {
      name = "git push";
      keyword = "Gps";
      snippet = "git push";
    }
    {
      name = "git switch -c";
      keyword = "Gnb";
      snippet = "git switch -c {{new_branch_name}}";
    }
  ];
}
