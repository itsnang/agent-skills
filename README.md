# Agent Skills

Personal, cross-platform AI agent skills designed for **Google Antigravity** (and compatible open-skills agents) on **macOS, Windows, and Linux**.

## Included Skills

| Skill | Invocation | Description |
|---|---|---|
| [`swarm-build`](./skills/swarm-build/SKILL.md) | `/swarm-build` (user-invoked) | 5-stage native-swarm build pipeline: discovery (`grill`/`wayfinder`) → spec → vertical tickets → parallel TDD swarm → two-axis code review (`Standards` + `Spec`) with Context7 MCP verification and Smart Quota Guard. |

---

## Install on macOS / Linux (e.g., Mac mini)

### Option 1 — Clone & Symlink (Recommended for easy `git pull` sync & private repos)

```bash
git clone https://github.com/itsnang/agent-skills.git ~/agent-skills
cd ~/agent-skills
chmod +x install.sh
./install.sh
```

To sync future updates from Windows → Mac mini:

```bash
cd ~/agent-skills && git pull
```

### Option 2 — Skills CLI (`npx skills`, public repo)

```bash
npx skills add itsnang/agent-skills@swarm-build -g -y
```

If Antigravity discovers global skills from `~/.gemini/config/skills/`, ensure it is linked:

```bash
mkdir -p ~/.gemini/config/skills
ln -sfn ~/.agents/skills/swarm-build ~/.gemini/config/skills/swarm-build
```

---

## Install on Windows (PowerShell)

```powershell
git clone https://github.com/itsnang/agent-skills.git "$HOME\agent-skills"
cd "$HOME\agent-skills"
.\install.ps1
```

---

## Recommended Companion Skills

`swarm-build` works out of the box on any machine, and automatically uses these companion skills when installed in `~/.gemini/config/skills/`:

- `grilling`, `domain-modeling`, `wayfinder` (Stage 1)
- `to-spec` (Stage 2)
- `to-tickets` (Stage 3)
- `implement`, `tdd` (Stage 4)
- `code-review` (Stage 5)
- `context7-mcp` (External library/SDK verification)

## Authoring Standards

- Zero OS-specific absolute paths (`SKILL.md` resolves sibling files via relative links and companion skills by skill name).
- Progressive disclosure: core workflow steps stay concise in `SKILL.md`; worker brief templates live in `references/`.
- User-invoked pipeline (`disable-model-invocation: true`) so it costs zero context tokens until `/swarm-build` is explicitly called.
