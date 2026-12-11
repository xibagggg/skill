# Document workflow

## Read

1. Extract the document token from the supplied `feishu.cn/docx/...` or `feishu.cn/wiki/...` URL.
2. Run the relevant `lark-cli docs` help command first.
3. Fetch the document and preserve its current structure, headings, tables, and media references.

## Plan

State which heading or block will change, what will be inserted/replaced, and whether the operation is destructive.

## Write

Use the narrowest supported update operation. Prefer append or targeted section/block updates. Use `--dry-run` where supported. Do not rebuild a complex document from plain text unless the user explicitly requests it.

## Confirm

Ask for confirmation immediately before deletion, whole-document replacement, history revert, permission changes, or broad restructuring. A request to “improve the document” authorizes drafting, not automatically destructive replacement.

## Verify

After writing, fetch the document again and verify the requested section. Report the document URL, operation, and verification result without exposing credentials.

## Useful commands

```powershell
lark-cli docs --help
lark-cli docs +fetch --help
lark-cli docs +update --help
lark-cli docs +search --help
lark-cli auth status
lark-cli doctor
```
