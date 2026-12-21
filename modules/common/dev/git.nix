{ pkgs, ... }:
{
  home.packages = [
    pkgs.git-crypt
    pkgs.diffnav
    pkgs.delta
  ];

  programs.lazygit = {
    enable = true;
    settings = {
      notARepository = "skip";
      git = {
        diffRenderers = [
          {
            colorArg = "always";
            command = "delta --dark --paging=never";
          }
        ];
        # tells lazygit to stop dropping to the terminal for signed commits
        overrideGpg = true;
      };
    };
  };

  programs.git = {
    enable = true;
    userName = "Simon Walker";
    userEmail = "simon@simonwalker.tech";
    extraConfig = {
      merge.tool = "nvimdiff2";
      merge.conflictstyle = "diff3";
      pager.diff = "diffnav";
      diff = {
        colorMoved = "default";
      };
      init.defaultBranch = "main";
      pull.rebase = true; # default to rebase pull
      fetch = {
        prune = true; # auto prune deleted remote branches from local
        pruneTags = true; # auto prune deleted remote tags from local
      };
      # auto sign commits
      commit.gpgsign = true;
    };

    ignores = [
      ".DS_Store"
      "GEMINI.md"
      "claude.md"
      "**/.claude/settings.local.json"
      ".gemini"
      ".antigravitycli"
      ".agents"
    ];
  };

  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "ssh";
    };
  };
}
