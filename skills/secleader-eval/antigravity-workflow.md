# Antigravity agent workflow

Use this when running in Antigravity (App, IDE, or CLI). Claude, Cursor, and other hosts can ignore this file.

## Mode B — JD URL fetch order

1. **JS-rendered ATS URLs** (Ashby, Greenhouse, Lever, Workday, LinkedIn, etc.): delegate to the **`browser` subagent** (`invoke_subagent` with `TypeName: "browser"`) to navigate to the posting URL and extract the full role title, responsibilities, work arrangement, employment terms, comp range, and reporting line.
2. **Login walls or CAPTCHAs:** never attempt to bypass them. If the browser subagent pauses for login or reports a block, ask the user to log in via the browser pane or paste the full JD text / attach a PDF.
3. **Attached or local PDFs / text JDs:** read directly with **`read_file`** (supports PDF natively).
4. **`search_web`** only for static fallback or gap-filling — mark fields sourced exclusively from search snippets as **provisional**.

Do not treat search-snippet-only results as complete for JS-rendered ATS pages.

## Research parallelism

Batch independent **`search_web`** calls across all five dimensions in parallel in a single turn where possible. For multi-company comparisons (e.g., evaluating several offers or targets side by side), optionally fan out per-company research using parallel **`research`** subagents.

## Public company comp

For public employers, search SEC EDGAR (DEF 14A CD&A) for named-executive bonus targets before relying on crowd-sourced estimates.

## Optional candidate profile

If `profile.md` exists alongside this skill (copied from `profile.example.md`), read it with `read_file` before scoring and apply any hard-pass rules.

Typical locations:
- **Plugin install (global):** `~/.gemini/config/plugins/secleader-eval/skills/secleader-eval/profile.md`
- **Standalone skill (global):** `~/.gemini/config/skills/secleader-eval/profile.md`
- **Workspace install:** `.agents/skills/secleader-eval/profile.md` (or `.agents/plugins/secleader-eval/skills/secleader-eval/profile.md`)

## Output delivery

- **Default:** full markdown report in chat (see [output-template.md](output-template.md)).
- **On request:** write `evals/{company-slug}-{YYYY-MM-DD}.md` in the active workspace, or save as a markdown artifact if no workspace is active.
- **Interactive scorecard:** only if the user explicitly asks for an interactive or visual scorecard view (can be rendered using Antigravity's built-in `generative_ui` skill).

## Function ambiguity

If the user's discipline is unclear, use **`ask_question`** with options: Security, Engineering, Product, Data, Other.
