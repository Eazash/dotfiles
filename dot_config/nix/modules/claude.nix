{
  config,
  ...
}:
let
  agentsFile = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nix/.agents/AGENTS.md";
in
{
  # Skills are installed by chezmoi, not here: skills-lock.json pins them and
  # run_onchange_after_skills-install.sh.tmpl installs them (chezmoi source root).
  home.file = {
    # One global instructions file for every agent. Codex and OpenCode read it
    # natively; Claude Code reaches it through an @-import in ~/.claude/CLAUDE.md,
    # which stays a plain file for Claude-only sections.
    ".agents/AGENTS.md".source = agentsFile;
    ".codex/AGENTS.md".source = agentsFile;
    ".config/opencode/AGENTS.md".source = agentsFile;
  };
}
