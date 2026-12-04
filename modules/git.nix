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
        keyword = "Gst";
        snippet = "git status --short --branch";
      }
      {
        keyword = "Gad";
        snippet = "git add -p";
      }
      {
        keyword = "Gdf";
        snippet = "git diff";
      }
      {
        keyword = "Gds";
        snippet = "git diff --cached";
      }
      {
        keyword = "Gdc";
        snippet = "git diff --cached --check";
      }
      {
        keyword = "Gun";
        snippet = "git restore --staged {{file}}";
      }
      {
        keyword = "Gcm";
        snippet = "git commit -m \"{{commit_message}}\"";
      }
      {
        keyword = "Gca";
        snippet = "git commit --amend";
      }
      {
        keyword = "Gps";
        snippet = "git push";
      }
      {
        keyword = "Gft";
        snippet = "git fetch";
      }
      {
        keyword = "Gpl";
        snippet = "git pull --ff-only";
      }
      {
        keyword = "Gnb";
        snippet = "git switch -c {{new_branch_name}}";
      }
      {
        keyword = "Gsw";
        snippet = "git switch {{branch_name}}";
      }
      {
        keyword = "Gbl";
        snippet = "git branch -vv";
      }
      {
        keyword = "Glg";
        snippet = "git log --graph --oneline --decorate --all";
      }
      {
        keyword = "Gcf";
        snippet = "git diff --name-only --diff-filter=U";
      }
      {
        keyword = "Grm";
        snippet = "git show --remerge-diff HEAD";
      }
      {
        keyword = "Gfx";
        snippet = "git-fixup";
      }
      {
        keyword = "Grb";
        snippet = "git-rebase-interactive";
      }
    ];
}
