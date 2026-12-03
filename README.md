# ComicRack — development documentation

Everything needed to write C# plugins for **ComicRack Community Edition** and to
understand its API. This folder puts together the documentation and the source
code of the program that this documentation comes from.

This repository holds documentation: the text and the small scripts that
generate and maintain it, not the program it documents.

## What is here

| Folder | What it is | Versioned? |
|---|---|---|
| `ComicRackCE-docs` | The documentation. **Start with `ComicRackCE-docs\README.md`** | Yes |
| `ComicRackCE-source` | Clone of `maforget/ComicRackCE`: the source the semantics is taken from | No: it is consulted |
| `AGENTS.md` | Context that Pi loads automatically when working here or in any subfolder | No: it is local |

## Where to start reading

In order of usefulness:

1. `ComicRackCE-docs\README.md` — general index and the rules that save hours.
2. `ComicRackCE-docs\docs\plugin-contracts.md` — how a plugin hooks in:
   `.csplugin`, references, interfaces, lifecycle.
3. `ComicRackCE-docs\docs\reference\recipes.md` — "I want to do X → use this".
4. `ComicRackCE-docs\docs\api\index.md` — alphabetical index of the 1305 types.

## Updating the documentation

When a new version of ComicRack CE comes out, the procedure is in
`ComicRackCE-docs\docs\update-docs-prompt.md`: it is a self-contained script
that can be launched as it is, and it explains what regenerates on its own, what
has to be reviewed by hand and how to verify that nothing broke.

## Note on version control

This folder is a single git repository, with no remote: its history lives only
on this disk. It versions the documentation and the three scripts that generate
or maintain it; the C# code it documents does not live here. These are left out
on purpose:

- `ComicRackCE-source`, because it is a GitHub clone that is only consulted.
- `AGENTS.md`, because it is local agent context, not documentation.

## Agent context

`AGENTS.md` is the file that Pi loads on its own when a session is opened in
this folder or in any of its subfolders: it summarises the state of the project,
the working rules and the traps already verified. It is not documentation for
humans; that is in `ComicRackCE-docs`.
