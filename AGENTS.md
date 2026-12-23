<!-- graft:start -->
## Graft — repo context graph

This repo is indexed in `graft/`: small linked markdown nodes that explain each
system and carry exact file:line spans, kept in sync with the code through git.

For ANY task here — understanding how something works, finding where code lives,
or scoping a change — get context from the graph before grepping or opening
source files. Re-ask freely (it's cheap) and reuse literal identifiers you
already have (symbol, error string, file name) as the query. New to this repo?
Run `graft map` first — a token-budgeted orientation (dir clusters, hubs,
hotspots), no LLM, no key.

- Run `graft ask "<your question>" --source` → ranked nodes with the relevant
  code spans inlined (each hit's ≤8-line crux by default; `--full` for whole
  definitions when the crux isn't enough). Match the tool to the task shape:
  for understanding or editing, the top node IS the answer — cite its
  `covers:` file:line spans and edit straight from `--source`. For
  exhaustive tasks ("every occurrence / every caller of this pattern"), ranked
  results are top-N, not complete — run `graft grep "<literal>"` instead
  (exhaustive over indexed files, grouped by enclosing symbol), falling back
  to raw `grep -rn` only for unindexed files.
- `graft skeleton <file>` → every definition's signature + span, ~10× cheaper
  than reading the file; use it to skim an API surface.
- `graft callers <symbol>` gives precomputed, exact edges — who calls this.
  Add `--direction out` for what it calls, or `--depth N` to walk
  transitively for the full blast radius. For structural questions, skip
  ranking and use this directly.
- Or browse: `graft/INDEX.md` lists every node; follow the links.
- Monorepos and folders of multiple repos rank fairly across sub-projects —
  hits carry `[scope/]` labels naming which one they're from. Narrow with
  `graft ask "<task>" --in <scope>/` once you know where you're working.

If a returned span is truncated ("+N more lines"), open the file at that exact
range before finalizing. Only open source files when a node genuinely lacks a
needed detail, and then at the exact file:line the node points to — never
re-read whole files.

After big code changes, refresh the graph with `graft build` (deterministic,
no API key, $0).
<!-- graft:end -->

## Project Conventions & Audit Findings

### 1. POSIX Compliance & Safety
- **Use `set -e`**: All scripts should start with `set -e` to exit immediately on any command failure.
- **Prefer `sh` over `.`**: In `master-install.sh`, use `sh ./script.sh` instead of `. ./script.sh` (sourcing) to prevent environment pollution (like `cd` commands affecting the parent shell).
- **Subshells for Directory Changes**: Wrap `cd` commands in subshells `(...)` to keep directory changes local to the block.
- **POSIX Redirection**: Avoid bashisms like `&>/dev/null`; use `>/dev/null 2>&1` instead.

### 2. Sudo & Redirection
- **The Redirection Pitfall**: Running `sudo echo "text" >> /file` fails because the redirection is performed by the current user shell, not `sudo`.
- **The Fix**: Use `printf 'text\n' | sudo tee -a /file >/dev/null`.

### 3. Idempotency
- **Configuration Guards**: Before appending or editing system configs (like `/etc/pacman.conf`), check if the change already exists using `grep -q`.
- **Database Sync**: Always run `sudo pacman -Syu` after modifying `pacman.conf` (e.g., enabling `[multilib]`) to ensure the local database reflects the new repositories.

### 4. Package Naming
- Always verify package names with `pacman -Si <package>` before adding them to scripts. Common pitfalls:
  - `usb-modeswitch` (AUR/Debian style) vs `usb_modeswitch` (Arch repo).
  - `arch-wiki-pages` (deprecated) vs `arch-wiki-docs`.
  - `ttf-font-awesome` (deprecated) vs `otf-font-awesome`.

