# Prompt: automating the documentation update

Self-contained script for a new session. It sets up two things that today
**do not** exist: the provenance stamp in the generated dump and the update
protocol written in the README. The citation checker already exists, in
`tools/check-citations.ps1`.

It is meant to be pasted as-is at the start of a conversation, without adding
extra context. It includes the already verified facts so the discovery work is
not repeated, and the environment traps that cost time.

**When to use it:** before updating the documentation to a new version of
ComicRack CE, or if the maintenance is to be left running permanently.

**Status:** task B is done (`tools/check-citations.ps1`, extended to accept
citations without a line number). Tasks A and C are still pending.

---

```text
You work in J:\ECOMICS\ComicRack documentation\ComicRackCE-docs (documentation
in English; the git repository is the parent folder, with no remote, and none
nested). Goal: close the mechanical part of the documentation update. Two
tasks and one text. Do not rewrite what already exists; add to it.

CONTEXT ALREADY VERIFIED (do not derive it again, but check it if anything
does not add up)
- Documentation repo: J:\ECOMICS\ComicRack documentation\ComicRackCE-docs
  - README.md, docs/plugin-contracts.md, docs/porting-guide.md,
    docs/legacy-sources.md, docs/reference/{recipes,type-sheets,api-usage}.md
    -> hand-written
  - docs/api/  -> GENERATED: README.md (menu), index.md (alphabetical index) and
    62 files per namespace. Never edit by hand.
  - tools/dump-api.ps1  -> generates docs/api from the installed DLLs
  - tools/wrap-md.ps1   -> reflows prose to 80 columns
  - tools/scan-plugins.ps1 -> measures real API usage over the .crplugin corpus
  - templates/plugin.csproj -> mirrors the internal compiler reference set
- Source clone: J:\ECOMICS\ComicRack documentation\ComicRackCE-source
  (maforget/ComicRackCE, commit 2d2e03a)
- Installation: C:\Program Files\ComicRack Community Edition
- There are 53 citations of the `Source.cs:NNN` kind spread over the
  hand-written documents.

TASK A — Stamp the provenance in the generated dump
In tools/dump-api.ps1, write three data items in the header of
docs/api/README.md (and of index.md):
1. ComicRack version: FileVersion of ComicRack.exe from the -Dir directory
   (if the file does not exist or has no version, write "unknown"; do not
   fail).
2. Commit and date of the source clone, read with git in the repository
   directory (new -SourceRepo parameter, default value
   "J:\ECOMICS\ComicRack documentation\ComicRackCE-source").
   If git fails or the directory does not exist, write "not available" and a
   warning.
3. Generation date.
Format: a single line, exactly
"- Generated from ComicRack CE <version> (commit <sha> of <date>)".
After that, regenerate the dump and check that the three lines appear in both
files.

TASK B — Citation checker (DONE)
Tool: tools/check-citations.ps1. It does:
1. Walk the .md files of docs/ and README.md, extracting the `Source.cs:NNN`
   citations (first inspect the real format with grep and adjust the
   expression; there are variants with and without backticks and with suffixes
   such as `ComicBook.cs:2400`).
2. For each citation, locate the .cs file inside the clone (search by name) and
   take from the same markdown line the nearest member name: the first
   identifier that appears inside backticks before the citation, or the one of
   the next citation if there is none. If there is no identifier, report
   "no symbol" but do not fail.
3. Check that this symbol appears in the .cs within ±20 lines of the citation.
4. Output: table file:line -> citation | symbol | OK/FAIL, final summary, and
   exit code 1 if there are failures. -Fix parameter that, only if the symbol
   exists in the file but on another line, rewrites the citation with the right
   line (a single occurrence). Never rewrite if the symbol does not appear in
   the file: that is an orphan claim, not a stale citation.
5. Run it and leave the result green. If any citation is really stale, fix it
   with -Fix and verify with git diff that only line numbers change.

Deviation from the design: it also accepts citations without a line number
(`ComicBook.cs`), which only check file and symbol, and it looks for the symbol
after the citation when there is none before it. The citations with a line were
reduced to the seven where the line is the datum: a number pinned to a commit
expires silently.

TASK C — Document the protocol
Add to README.md a section "Updating the documentation when ComicRack CE
changes" with this procedure, in this order, and what to review at each step:
1. git -C "J:\ECOMICS\ComicRack documentation\ComicRackCE-source" pull
2. Review the diff of:
   ComicRack.Plugins/CSharpSourcePluginInitializer.cs (default reference set and
   hostReferences), ComicRack.Plugins/DotNetPlugin.cs,
   ComicRack.Plugins/Compiler/RoslynSourcePluginCompiler.cs (LangVersion) and
   the IApplication implementation in ComicRack/MainForm.cs.
3. powershell -File tools\dump-api.ps1
4. git diff docs/api  -> that is the API change report; read it in full.
5. If the reference set or LangVersion changed: update templates/plugin.csproj
   and docs/plugin-contracts.md section 1. If the DotNetPlugin surface changed:
   contracts section 2. If a hook interface signature changed: contracts
   section 3 (breaking change, warn in the commit message).
6. powershell -File tools\check-citations.ps1   (-Fix if citations are stale)
7. Review the affected semantic claims in docs/reference/type-sheets.md.
8. A single commit: "docs: sync with ComicRack CE <version>".
Also explain that api-usage.md is regenerated only if the plugins change, not
the program.

RULES
- Documentation text: neutral technical English, no marketing tone, prose at 80
  columns (run tools/wrap-md.ps1 on anything you write by hand; generated files
  are wrapped at their source).
- Commit messages and file names/identifiers: English. Conventional Commits.
- Do not invent semantics. If you have not read a behaviour in the code, say so.
- .ps1 files must be saved with a UTF-8 BOM (PowerShell 5.1 reads a file
  without a BOM as ANSI and breaks on accents and arrows).
- When arrays are passed to a .ps1 with -File, they arrive as a single string:
  split by comma inside the script.

VERIFICATION (everything must pass before calling it done)
- dump-api.ps1 finishes without errors and docs/api/README.md and index.md show
  the three provenance lines.
- No generated file has unbalanced backticks or lines longer than 400
  characters.
- check-citations.ps1 exits with code 0 and every citation OK.
- Link checker: every relative link of the .md files resolves (today there are
  1556, 0 broken) — check it with a script, not by eye.
- git status clean except for the expected changes and one commit per task or a
  single one, as you prefer, with the verification summary in the message.

When you finish, report: which files you touched, the result of each
verification with its numbers, and any citation you could not fix
automatically, with the reason.
```
