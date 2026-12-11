{
  config,
  ...
}:
let
  agentsFile = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.config/nix/.agents/AGENTS.md";
in
{
  # Skills are cloned and linked by chezmoi: see .chezmoiexternal.toml and
  # run_after_link-skills.sh in the chezmoi source root.
  home.file = {
    # One global instructions file for every agent. Codex and OpenCode read it
    # natively; Claude Code reaches it through an @-import in ~/.claude/CLAUDE.md,
    # which stays a plain file for Claude-only sections.
    ".agents/AGENTS.md".source = agentsFile;
    ".codex/AGENTS.md".source = agentsFile;
    ".config/opencode/AGENTS.md".source = agentsFile;
  };
}
