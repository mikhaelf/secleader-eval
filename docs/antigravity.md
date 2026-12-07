# Install & use — Antigravity

Antigravity supports **`secleader-eval`** either as a **native plugin** (recommended — appears in the **Skills & Customizations** UI with suggested starter prompts and a one-click enable/disable toggle) or as a **standalone skill**.

## Install as a Plugin (recommended)

### Option A — Antigravity CLI (`agy`)

```bash
agy plugin install https://github.com/mikhaelf/secleader-eval.git
```

### Option B — Git clone (works in Antigravity App, IDE, and CLI)

Clone directly into your global plugins directory:

```bash
mkdir -p ~/.gemini/config/plugins
git clone https://github.com/mikhaelf/secleader-eval.git ~/.gemini/config/plugins/secleader-eval
```

Antigravity discovers `~/.gemini/config/plugins/secleader-eval/plugin.json` automatically — no restart required. Your skill is available on the next conversation turn, and you can toggle it on or off from **Skills & Customizations** in the sidebar.

### Option C — From GitHub Release

1. Download **`secleader-eval-antigravity-plugin.zip`** from [GitHub Releases](https://github.com/mikhaelf/secleader-eval/releases).
2. Unzip into `~/.gemini/config/plugins/` so the layout is:

   ```text
   ~/.gemini/config/plugins/secleader-eval/
   ├── plugin.json
   └── skills/
       └── secleader-eval/
           └── SKILL.md
   ```

Or build the zip locally from this repo:

```bash
./scripts/package-skill.sh
# → dist/secleader-eval-antigravity-plugin.zip
```

## Install as a Standalone Skill

If you prefer a raw skill without a plugin wrapper:

**Global (all workspaces):**

```bash
git clone https://github.com/mikhaelf/secleader-eval.git
mkdir -p ~/.gemini/config/skills
cp -R secleader-eval/skills/secleader-eval ~/.gemini/config/skills/secleader-eval
```

**Workspace / project-scoped (team sharing via Git):**

```bash
mkdir -p .agents/skills
cp -R secleader-eval/skills/secleader-eval .agents/skills/secleader-eval
```

## Invoke

Antigravity supports both the `/secleader-eval` slash command and automatic discovery via progressive disclosure from `SKILL.md`'s description.

**Examples:**

- `/secleader-eval Acme Corp`
- `secleader eval Acme Corp`
- `Evaluate Acme Corp as an employer for a VP of Security`
- `Should I pursue this role? https://careers.example.com/acme-corp/director-security`
- Drag-and-drop or attach a job description PDF and ask: `Evaluate this opportunity`

The skill auto-activates whenever you ask to evaluate an employer, job posting, offer, or senior leadership opportunity.

## Optional: candidate profile

Personalize every eval without repeating preferences (function, target level, comp floor, hard-pass dealbreakers):

**If installed as a plugin:**

```bash
cp ~/.gemini/config/plugins/secleader-eval/skills/secleader-eval/profile.example.md \
   ~/.gemini/config/plugins/secleader-eval/skills/secleader-eval/profile.md
```

**If installed as a standalone skill:**

```bash
cp ~/.gemini/config/skills/secleader-eval/profile.example.md \
   ~/.gemini/config/skills/secleader-eval/profile.md
```

Edit `profile.md` with your preferences. `profile.md` is gitignored so your personal rules stay local.

## Antigravity-specific features

The skill includes [antigravity-workflow.md](../skills/secleader-eval/antigravity-workflow.md):

- **Browser subagent JD fetch** — delegates JS-rendered ATS pages (Ashby, Greenhouse, Lever, Workday, LinkedIn) to Antigravity's built-in `browser` subagent
- **Native PDF reading** — reads attached or local PDF job descriptions directly via `read_file`
- **Parallel web research** — batches `search_web` queries across all five dimensions in parallel (and can fan out to `research` subagents for multi-company comparisons)
- **Structured clarification** — uses `ask_question` if your target function is ambiguous
- **Save report or artifact** — ask "save this eval" to write `evals/{company}-{date}.md` in your active workspace (or as an Antigravity artifact when no workspace is open)
- **Optional interactive scorecard** — ask for an interactive/visual scorecard to render an HTML widget

## Update

- **Git clone install:** run `git -C ~/.gemini/config/plugins/secleader-eval pull` (your `profile.md` is untracked and preserved).
- **Zip / standalone install:** re-copy `skills/secleader-eval/` or re-extract the release zip (keep your `profile.md`).

## Privacy

Eval inputs are processed by Antigravity and your selected Gemini model. This repository does not operate a backend or collect user data.
