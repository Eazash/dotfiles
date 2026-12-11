{ pkgs, config, ... }:
let
  user = config.system.primaryUser;
  prefix = "/opt/homebrew";
in
{
  # Installs Homebrew only when missing. Packages install via `chezmoi apply`,
  # which runs as the user: mas fails under activation's root context.
  system.activationScripts.postActivation.text = ''
    if [ ! -d ${prefix}/.git ] || [ ! -f ${prefix}/bin/brew ] || [ -L ${prefix}/bin/brew ]; then
      echo "bootstrapping Homebrew into ${prefix}..." >&2
      HOMEBREW_BOOTSTRAP_GIT=${pkgs.git}/bin/git \
        ${pkgs.bash}/bin/bash ${./homebrew-bootstrap.sh} ${prefix} ${user} \
        || echo "warning: Homebrew bootstrap failed; rerun darwin-rebuild switch" >&2
    fi
  '';
}
