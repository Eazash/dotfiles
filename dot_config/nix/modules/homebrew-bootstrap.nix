{ pkgs, config, ... }:
let
  user = config.system.primaryUser;
  home = config.users.users.${user}.home;
  prefix = "/opt/homebrew";
in
{
  # Installs Homebrew only when missing; packages come from the chezmoi Brewfile.
  system.activationScripts.postActivation.text = ''
    if [ ! -d ${prefix}/.git ] || [ ! -f ${prefix}/bin/brew ] || [ -L ${prefix}/bin/brew ]; then
      echo "bootstrapping Homebrew into ${prefix}..." >&2
      if HOMEBREW_BOOTSTRAP_GIT=${pkgs.git}/bin/git \
        ${pkgs.bash}/bin/bash ${./homebrew-bootstrap.sh} ${prefix} ${user}; then
        if [ -e ${home}/.homebrew/Brewfile ]; then
          sudo -u ${user} -H ${prefix}/bin/brew bundle install --global --no-upgrade \
            || echo "warning: brew bundle install failed; rerun chezmoi apply" >&2
        fi
      else
        echo "warning: Homebrew bootstrap failed; rerun darwin-rebuild switch" >&2
      fi
    fi
  '';
}
