{
  lib,
  pkgs,
  config,
  ...
}:
{
  home.username = "ezra";
  home.homeDirectory = lib.mkDefault "/Users/ezra";
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  imports = [ ./claude.nix ];

  # Improved shell history (magical shell history / sync)
  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    # Don't bind the up arrow key; keep native shell up-history behavior.
    flags = [ "--disable-up-arrow" ];
    # Config maps to ~/.config/atuin/config.toml. Add settings here as needed,
    # e.g. sync_address, search_mode, filter_mode. See https://docs.atuin.sh/configuration/config/
    settings = { };
  };

  programs.git = {
    enable = true;
    settings = {
      credential = {
        helper = "/usr/local/share/gcm-core/git-credential-manager";
      };
      user = {
        Name = "Ezra Ashenafi";
        Email = "eazash22@gmail.com";
      };
      alias = {
        # `git log` with patches shown with difftastic.
        dl = "-c diff.external=difft log -p --ext-diff";

        # Show the most recent commit with difftastic.
        ds = "-c diff.external=difft show --ext-diff";

        # `git diff` with difftastic.
        dft = "-c diff.external=difft diff";
      };
    };
  };

  home.sessionPath = [
    # High-priority prepends
    "$HOME/.bun/bin"
    "/opt/homebrew/opt/sqlite/bin"
    "/Applications/WezTerm.app/Contents/MacOS"
    "/Users/ezra/.rd/bin"
    # Appends (still before system PATH, but lower relative priority)
    "$ANDROID_HOME/emulator"
    "$ANDROID_HOME/platform-tools"
    "/opt/homebrew/opt/php@8.1/bin"
    "/opt/homebrew/opt/php@8.1/sbin"
    "/opt/homebrew/opt/libpq/bin"
    "/opt/homebrew/opt/mysql-client/bin"
    "$HOME/.local/bin"
  ];

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [
        "aws"
        "brew"
        "docker"
        "docker-compose"
        "git"
        "macos"
        "node"
        "sudo"
        "terraform"
        "vscode"
        "z"
      ];
      extraConfig = ''
        zstyle ':omz:update' frequency 15
      '';
    };

    sessionVariables = {
      LC_ALL = "en_US.UTF-8";
      LANG = "en_US.UTF-8";
      ASDF_DATA_DIR = "/Users/ezra/.asdf";
      ANDROID_HOME = "$HOME/Library/Android/sdk";
      CHEZMOI_HOME = "$HOME/.local/share/chezmoi";
      PYTHON_AUTO_VRUN = "true";
    };

    shellAliases = {
      # neovim
      vim = "nvim";
      vi = "nvim";
      # zshrc
      szrc = "source ~/.zshrc";
      vzrc = "vim ~/.zshrc";
      vzrcd = "vim ~/.zshrc.d";
      czrc = "bat ~/.zshrc";
      # ssh config
      vssh = "vim ~/.ssh/config";
      # grep
      aligrep = "alias | grep";
      igrep = "grep -i";
      # terraform
      tf = "terraform";
      # z
      ze = "z -e";
      # ensure package manager is used for running scripts
      npx = "nlx";
      # docker
      dpss = "docker ps --format 'table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}'";
      dpsn = "docker ps --format '{{.Names}}'";
      # claude (print mode)
      cldp = "claude -p";
      cldph = "claude -p --model haiku";
      cldpc = "claude -p -c";
      cldps = "claude -p --model sonnet";
      cldpo = "claude -p --model opus";
    };
    # Login shells (GUI apps, agents): put mise shims on PATH. Interactive shells
    # still get full `mise activate` in initContent below.
    profileExtra = ''
      eval "$(/opt/homebrew/bin/brew shellenv zsh)"
      eval "$(/opt/homebrew/bin/mise activate zsh --shims)"
    '';

    # Every zsh, including `ssh host cmd`, which Rex uses to reach other hosts.
    # Rex terminals set REX_BIN_DIR; elsewhere fall back to the install path.
    envExtra = ''
      rex_bin="''${REX_BIN_DIR:-$HOME/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS}"
      [[ -d $rex_bin ]] && path=("$rex_bin" $path)
      unset rex_bin
    '';

    # Runs before compinit / oh-my-zsh sourcing
    initContent =
      let
        zshConfigEarlyInit = lib.mkOrder 500 ''
          # Absolute path: non-login shells skip .zprofile, so brew isn't on PATH yet.
          # Also adds Homebrew's completions to fpath.
          eval "$(/opt/homebrew/bin/brew shellenv zsh)"

          disable -r time
        '';
        zshConfigGeneral = lib.mkOrder 1000 ''
          # Editor — prefer nvim, fall back to vim over SSH
          if [[ -n $SSH_CONNECTION ]]; then
            export EDITOR='vim'
          else
            export EDITOR='nvim'
          fi
          export VISUAL="$EDITOR"

          # Custom functions
          function vsz { vsc "$(ze $@)" }

          function getEBENV {
            aws elasticbeanstalk describe-configuration-settings \
              --application-name "$1" --environment-name "$2" \
              | jq -r '.ConfigurationSettings | .[] | .OptionSettings | .[] | select(.Namespace == "aws:elasticbeanstalk:application:environment")'
          }

          function beanstalk_option_to_env { jq -rS '"\(.OptionName)=\(.Value)"' | sort }

          function updateEBENV {
            aws elasticbeanstalk update-environment --environment-name "$1" --option-settings "$2"
          }

          function ssh_host_to_ip {
            ssh -G "$1" | grep -iw hostname | cut -d ' ' -f 2 | tr -d '\n' | xargs echo
          }

          function aws_account_id { aws sts get-caller-identity | jq -r '.Account' }

          function aws_default_region {
            aws ec2 describe-availability-zones | jq -r '.AvailabilityZones[0].RegionName'
          }

          function aws_ecr_url {
            echo "$(aws_account_id).dkr.ecr.$(aws_default_region).amazonaws.com"
          }

          function docker_ecr_login {
            aws ecr get-login-password --region "$(aws_default_region)" \
              | docker login --username AWS --password-stdin "$(aws_ecr_url)"
          }

          function get_tg_url {
            local token="''${1:-''${TG_TOKEN}}"
            if [[ -n "''${token}" ]]; then
              echo "https://api.telegram.org/bot''${token}"
            else
              echo 'Usage: get_tg_url <TG_TOKEN>\nNote: "TG_TOKEN" can also be set as an environment variable'
              return 1
            fi
          }

          function run_with_brk {
            NODE_OPTIONS="--inspect-brk" "$@"
          }

          # Evaluations
          eval "$(starship init zsh)"
          # Avoid using shims because of overhead. mise-vscode should handle IDE config without shims
          eval "$(mise activate zsh)"

          # Rust
          [[ -e "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

          # iTerm2 shell integration
          [[ -e "$HOME/.iterm2_shell_integration.zsh" ]] && source "$HOME/.iterm2_shell_integration.zsh"

          # Vite+
          [[ -e "$HOME/.vite-plus/env" ]] && source "$HOME/.vite-plus/env"

          ## Keybindings
          bindkey "^[^[[C"     forward-word       # Option + Right
          bindkey "^[^[[D"     backward-word      # Option + Left
          bindkey "^[[D"    begining-of-line   # CMD + Left
          bindkey "^[[C" end-of-line          # CMD + Right
        '';

      in
      lib.mkMerge [
        zshConfigEarlyInit
        zshConfigGeneral
        # `brew` wrapper that records install/uninstall/tap/untap in the global Brewfile
        (lib.mkOrder 1000 (builtins.readFile ./brew-wrapper.zsh))
      ];
  };
}
