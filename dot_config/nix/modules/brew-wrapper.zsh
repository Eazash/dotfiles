# Records `brew install` and `brew uninstall` in the global Brewfile.
# Bypass with `command brew ...`.
brew() {
  command brew "$@" || return
  local cmd=$1 file=~/.homebrew/Brewfile n
  shift
  case $cmd in
    install)
      for n in ${@:#-*}; do
        grep -qF "\"$n\"" $file && continue
        if [[ " $* " == *" --cask "* ]] || command brew list --cask "${n##*/}" &>/dev/null; then
          command brew bundle add --global --cask "$n"
        else
          command brew bundle add --global "$n"
        fi
      done
      ;;
    uninstall | remove | rm)
      for n in ${@:#-*}; do
        grep -qF "\"$n\"" $file && command brew bundle remove --global "$n"
      done
      ;;
  esac
}
