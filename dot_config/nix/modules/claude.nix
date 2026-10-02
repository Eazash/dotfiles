{ config, ... }:
let
  # Skills whose source of truth is this nix config, so a rebuild or a fresh
  # machine restores them with everything else. ~/.agents/skills is the
  # cross-agent dir Codex/Cursor/Copilot read, so each one is linked into it
  # rather than copied - a copy drifts the first time either side is edited.
  # mkOutOfStoreSymlink, not `source`, so the skill stays editable in place.
  nixSkill =
    name:
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.config/nix/.agents/skills/${name}";
in
{
  # Kept in chezmoi as an age-encrypted file so work-specific config stays
  # out of the public dotfiles repo.
  imports = [ ./claude-private.nix ];

  home.file = {
    # Claude Code only discovers a personal skill through ~/.claude/skills, so
    # each one needs this adapter as well as the ~/.agents link above; writing
    # the file alone leaves it installed but unreachable.
    ".agents/skills/skill-conventions".source = nixSkill "skill-conventions";
    ".claude/skills/skill-conventions".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.agents/skills/skill-conventions";
  };
}
