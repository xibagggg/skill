# Feishu CLI + Codex Skill

Copy the `feishu-cli-codex` directory into the other computer's Codex skills directory or project `.agents/skills/` directory.

## Install

Open PowerShell in this skill directory and run:

```powershell
.\scripts\setup-feishu-cli.ps1
```

The script installs the official `@larksuite/cli`, installs the official Feishu Agent Skills, adds the CLI to the user PATH, and runs diagnostics. It does not contain credentials.

Complete app setup and user OAuth in the browser when prompted. Then restart Codex so it discovers the skill.

## Use

Provide Codex with a Feishu `docx` or `wiki` URL and describe the requested change. The agent must read first, show a preview, ask for confirmation before broad/destructive writes, update the document, and verify the result.
