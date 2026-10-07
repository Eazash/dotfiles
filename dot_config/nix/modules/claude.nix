{
  config,
  lib,
  inputs,
  ...
}:
let
  # Every top-level directory of the skills repo is a skill. Each is linked
  # into ~/.agents/skills, the cross-agent dir Codex/Cursor/Copilot read, and
  # into ~/.claude/skills, the only place Claude Code discovers a personal
  # skill. Per-skill links leave skills installed by other tools untouched.
  skillNames = lib.attrNames (
    lib.filterAttrs (_: type: type == "directory") (builtins.readDir inputs.skills)
  );
  skillLinks =
    dir:
    lib.listToAttrs (
      map (name: {
        name = "${dir}/${name}";
        value.source = "${inputs.skills}/${name}";
      }) skillNames
    );
  agentsFile = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nix/.agents/AGENTS.md";
in
{
  # Kept in chezmoi as an age-encrypted file so work-specific config stays
  # out of the public dotfiles repo.
  imports = [ ./claude-private.nix ];

  home.file =
    skillLinks ".agents/skills"
    // skillLinks ".claude/skills"
    // {
      # One global instructions file for every agent. Codex and OpenCode read it
      # natively; Claude Code reaches it through an @-import in ~/.claude/CLAUDE.md,
      # which stays a plain file for Claude-only sections.
      ".agents/AGENTS.md".source = agentsFile;
      ".codex/AGENTS.md".source = agentsFile;
      ".config/opencode/AGENTS.md".source = agentsFile;
    };
}
