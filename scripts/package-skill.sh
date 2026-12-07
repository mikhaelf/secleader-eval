#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$ROOT/skills/secleader-eval"
DIST="$ROOT/dist"
SKILL_STAGE="$DIST/_stage_skill/secleader-eval"
PLUGIN_STAGE="$DIST/_stage_plugin/secleader-eval"
CLAUDE_OUT="$DIST/secleader-eval.skill"
CURSOR_OUT="$DIST/secleader-eval-cursor.zip"
AGY_PLUGIN_OUT="$DIST/secleader-eval-antigravity-plugin.zip"

if [[ ! -f "$SOURCE/SKILL.md" ]]; then
  echo "error: expected $SOURCE/SKILL.md" >&2
  exit 1
fi

if [[ ! -f "$ROOT/plugin.json" ]]; then
  echo "error: expected $ROOT/plugin.json" >&2
  exit 1
fi

rm -rf "$DIST"
mkdir -p "$SKILL_STAGE" "$PLUGIN_STAGE/skills/secleader-eval"

# Stage clean skill folder (exclude any local personal profile.md)
cp -R "$SOURCE/." "$SKILL_STAGE/"
rm -f "$SKILL_STAGE/profile.md"

# Stage clean Antigravity plugin folder
cp "$ROOT/plugin.json" "$ROOT/README.md" "$ROOT/LICENSE" "$PLUGIN_STAGE/"
cp -R "$SKILL_STAGE/." "$PLUGIN_STAGE/skills/secleader-eval/"

(
  cd "$DIST/_stage_skill"
  zip -r "$CLAUDE_OUT" secleader-eval/
  zip -r "$CURSOR_OUT" secleader-eval/
)

(
  cd "$DIST/_stage_plugin"
  zip -r "$AGY_PLUGIN_OUT" secleader-eval/
)

rm -rf "$DIST/_stage_skill" "$DIST/_stage_plugin"

echo "Packaged Claude skill:       $CLAUDE_OUT"
echo "Packaged Cursor skill:       $CURSOR_OUT"
echo "Packaged Antigravity plugin: $AGY_PLUGIN_OUT"
echo ""
echo "=== Skill archive contents ==="
unzip -l "$CLAUDE_OUT"
echo ""
echo "=== Antigravity plugin archive contents ==="
unzip -l "$AGY_PLUGIN_OUT"
