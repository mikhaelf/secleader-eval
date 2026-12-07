# Contributor & Agent Guidelines (`secleader-eval`)

These rules apply when developing or maintaining this repository. They are **not** part of the distributed skill itself.

## Content & Privacy Guardrails

- **No real employer names:** Never include real company or employer names in examples, documentation, `plugin.json` (`suggestedPrompts`), or templates. Use generic placeholders (`Acme Corp`, `Example Corp`, `careers.example.com`).
- **No personal profiles:** Never commit `profile.md` or personal compensation/career preferences. Keep `**/profile.md` gitignored and excluded from release archives.
- **Keep disclaimers intact:** Preserve the non-advice / personal-use-only disclaimers in `README.md` and platform docs.

## Structure & Cross-Platform Compatibility

- **Single source of truth:** Keep the core skill in `skills/secleader-eval/` (`SKILL.md`, `output-template.md`, `scoring.md`, `profile.example.md`) compatible with Claude, Cursor, Antigravity, and other Agent Skills hosts.
- **Host-specific guidance:** Put platform-specific tool workflows in dedicated files (e.g., `antigravity-workflow.md`, `cursor-workflow.md`) rather than hardcoding host-only tool names into core scoring or output templates.
- **Plugin manifest (`plugin.json`):** Use only documented Antigravity manifest fields (`name`, `displayName`, `version`, `description`, `author`, `homepage`, `repository`, `logo`, `suggestedPrompts`, `disabled`) and keep `version` aligned with release tags.

## Build & Verification

- After editing anything under `skills/secleader-eval/` or `plugin.json`, run:
  ```bash
  ./scripts/package-skill.sh
  ```
- Verify that `plugin.json` parses cleanly (`jq . plugin.json`) and that all three distribution archives build cleanly without `profile.md`:
  - `dist/secleader-eval.skill` (Claude)
  - `dist/secleader-eval-cursor.zip` (Cursor)
  - `dist/secleader-eval-antigravity-plugin.zip` (Antigravity plugin)
