---
name: feishu-cli-codex
description: Use the official local Feishu/Lark CLI to read, search, create, and safely update Feishu cloud documents from Codex. Trigger when the user provides a Feishu docx/wiki URL or asks the agent to edit, append, reorganize, review, or verify a Feishu document. Requires the local lark-cli executable and user OAuth authorization.
---

# Feishu CLI for Codex

Use the local official `lark-cli` executable to access Feishu. This is a local CLI integration, not a public server or remote MCP service.

## Preconditions

- Check `lark-cli --version` and `lark-cli doctor` before document work.
- If `lark-cli` is missing, run `scripts/setup-feishu-cli.ps1` and ask the user to complete browser authorization.
- Never ask the user to paste an App Secret, access token, refresh token, or local config file into chat.
- Prefer the user identity: pass `--as user` when supported by the command.

## First-time setup

Run from PowerShell:

```powershell
.\scripts\setup-feishu-cli.ps1
```

If the script reports that authorization is needed:

1. Run `lark-cli config init --new`.
2. Give the user the generated Feishu configuration URL.
3. After app setup, run `lark-cli auth login --recommend --no-wait --json`.
4. Display the returned `verification_url` unchanged and generate/display a QR code with `lark-cli auth qrcode "<verification_url>" --output lark-user-login-qr.png --size 512`.
5. Wait for the user to confirm authorization.
6. Run `lark-cli auth login --device-code "<device_code>"`.
7. Verify `lark-cli auth status` and `lark-cli doctor`.

Authorization links and device codes expire. Never reuse an expired pair; generate a fresh pair.

## Document workflow

When the user supplies a Feishu document URL:

1. Read `references/document-workflow.md`.
2. Inspect command syntax with `lark-cli docs --help` and the relevant subcommand `--help`.
3. Fetch the target document before editing.
4. Identify the requested heading, block, table, or append location.
5. Produce a concise change preview.
6. Ask for confirmation before destructive or broad writes.
7. Apply the smallest targeted update possible.
8. Fetch the document again and verify the changed content.

Prefer these commands, subject to the installed CLI version:

```powershell
lark-cli docs +fetch --help
lark-cli docs +update --help
lark-cli docs +search --help
lark-cli docs +create --help
```

Use `--dry-run` when available. Treat whole-document replacement, deletion, history revert, and large restructuring as high-risk operations requiring explicit confirmation.

## Scope routing

- Feishu `docx`/document content: `lark-cli docs` and this skill.
- Wiki node resolution: inspect `lark-wiki` guidance if a `wiki` URL is provided.
- Files, uploads, permissions, or document discovery: inspect `lark-drive` guidance.
- Sheets, Base, Slides, messages, or approvals: use the corresponding installed `lark-*` skill.

## Security

- Do not print secrets from `C:\Users\<user>\.lark-cli\config.json`.
- Do not commit CLI configuration, tokens, QR images, or authorization logs.
- Do not modify a document merely because it is readable; require a user request.
- For deletion, rollback, replacement, or permission changes, obtain confirmation immediately before execution.
- Keep the target document URL and requested scope limited to the user's stated task.
