# gritmemory user guide

## What gritmemory does for you

gritmemory keeps a small, private memory of your projects on your own computer: the code that already exists, where it lives and the rules you have set for it. When you work in Claude Code it quietly tells Claude about what already exists, so Claude reuses it instead of writing it again. It also stops Claude from rebuilding things you have said you do not want.

Nothing leaves your computer unless you run one of three commands yourself. None of them runs on its own, and setup runs none of them:

- `gritmemory pack "<task>" --count remote` sends the whole pack text (your task, the code excerpts and the rules in it) and your Anthropic key to `api.anthropic.com`, which answers with a token count. Without `--count remote`, a pack is counted on your computer and nothing is sent.
- `gritmemory dense fetch --yes` downloads a search model (about 154 MB) from `huggingface.co`. It sends nothing of yours; like any download, that site sees your network address. It exists only in a build made with the optional dense feature, which the released program is not.
- `gritmemory eval --arm model` runs the `claude` program on your Claude Code login. The evaluation tasks, the packs built for them and whatever Claude reads from a read-only copy of your project go to Anthropic through Claude Code, and the run costs money on that account.

One more thing to know: what gritmemory tells Claude Code (the map at the start of a session, a reuse note, a pack) becomes part of your Claude Code conversation, and that conversation goes to Anthropic the way every Claude Code conversation does. gritmemory has no account, no telemetry and no update check.

## Install

You need [git](https://git-scm.com) and [Claude Code](https://claude.com/product/claude-code). To build gritmemory from source you also need [Rust](https://rustup.rs). gritmemory never installs programs for you; it tells you the exact command for anything missing.

Pick one way:

- **macOS:** open the disk image you downloaded and double-click `Install gritmemory.command` in it. In a folder built from source, double-click the same file there. The released disk image is signed and checked by Apple before it is published. If macOS still refuses to open the file, right-click it, choose Open, then choose Open again in the question that appears. You only do this once.
- **Windows:** double-click `Install gritmemory.bat`. Windows SmartScreen may show a blue "Windows protected your PC" box. Click "More info", then "Run anyway". This appears because the file is new to Windows, not because anything is wrong.
- **One command, any system:** open a terminal in the gritmemory folder and run `./gritmemory_oc_install` (on Windows `gritmemory_oc_install.bat`). When it finishes it offers to start the guided setup. If gritmemory is already built, `./gritmemory setup` does the same.

The guided setup walks you through six short steps and explains each one. Press Enter to accept the answer shown in [brackets]. Press Ctrl+C at any time to leave; nothing is left half-done. Running it again is safe.

## Your first project

During setup, when it asks which folders hold your projects, drag a project folder into the window and press Enter. The folder must be a git repository with at least one commit. gritmemory reads it and connects Claude Code to it.

Then do the one step only you can do: open a terminal in that project, run `claude`, and approve the gritmemory server when Claude Code asks. Until you approve it, Claude Code will not use gritmemory there.

To add another project later, run `gritmemory add /path/to/project`. To connect it to Claude Code, run `gritmemory install /path/to/project`.

### If you use Codex, Cursor, Antigravity or Grok Build

These four can use gritmemory's lookup tools too. In a terminal, run the line for the program you use, with your project's folder:

- Codex: `gritmemory connect codex /path/to/project`
- Cursor: `gritmemory connect cursor /path/to/project`
- Antigravity: `gritmemory connect antigravity /path/to/project`
- Grok Build: `gritmemory connect grok /path/to/project`

Each line adds gritmemory to that program's own settings file inside the project and changes nothing else in it. Add `--user` instead of a folder to connect every project at once. To undo it, run the same line with `--remove`. The program reads the file the next time it starts and may ask you to approve gritmemory once.

Grok Build reads the same `.mcp.json` in your project that Claude Code reads, so a project you connected with `gritmemory install` already works in Grok Build, and `gritmemory connect grok /path/to/project --remove` disconnects it for both.

What these four do not get: the quiet reminders described below. Those come from Claude Code's hooks, and only Claude Code has them. In Codex, Cursor, Antigravity and Grok Build, gritmemory answers when the assistant asks it.

## What you will see in Claude Code

gritmemory speaks up only when it matters. Three things you may notice:

**The reuse warning.** Before Claude writes code, gritmemory checks whether something like it already exists. If so, Claude is told, and you may see a note like this:

```
gritmemory: ui.control-rows already covers a function named buildControlRows
(src/ui/control-rows.ts, line 42). Consider reusing it.
```

The write is not blocked. Claude usually switches to the existing code. The same note is not repeated for an identical write, but appears again if the content changes.

**A decline.** If you have recorded that a feature should not be built, gritmemory stops a write that would bring it back and says why:

```
gritmemory: this project declines "undo history for the canvas"
(owner rule, CLAUDE.md line 31). Ask the owner before building it.
```

This one does block the write, and quotes the rule so you can see where it came from.

**The slot card (in Substrate).** If you use Substrate (GritCode), its right panel has a Slots tab. When you open a file it shows which reusable slots or known code units cover that file, for example "ui.control-rows" with its status. A file nothing covers shows "No slot or unit covers this file".

## Everyday commands

```bash
gritmemory status            # is the service running, how healthy, how long idle
gritmemory doctor            # check git, the data folder, the service, the store and the hooks
gritmemory add <path>        # index a project (use --name to choose its name)
gritmemory reindex <name>    # read a project again after it changed
gritmemory search "colour row" --corpus <name>   # find code, slots and rules
gritmemory pack "add a section to the dialog" --corpus <name> --tokens 4000   # a short briefing for a task
gritmemory slot list         # the reusable components gritmemory knows
```

`gritmemory corpus list` shows your projects with their folder. `gritmemory help` lists everything. The service starts on demand and stops by itself after ten idle minutes; `gritmemory start` and `gritmemory stop` do it by hand.

## Keeping it up to date

After you get a new version of gritmemory, rebuild or run the installer again so the program in your home folder is replaced (setup stops and restarts a running service for you). Then read each project again and refresh its rules:

```bash
gritmemory reindex <name>
gritmemory memory ingest <name>
gritmemory search rebuild
```

You can also run `gritmemory reindex <name>` any time your project has new commits; only files not seen before are read.

## Renaming or moving a project folder

If you only want a different name inside gritmemory:

```bash
gritmemory corpus rename old-name new-name
```

Everything is kept: the index, rules and slot copies. A name is 1 to 64 letters, digits, `.`, `_` or `-`.

If you moved the folder on disk, point gritmemory at the new place, then read it again:

```bash
gritmemory corpus move <name> /new/path/to/project
gritmemory reindex <name>
```

The new folder must be a checkout of the same repository and contain the last indexed commit.

## Undoing everything

```bash
gritmemory setup --status    # see what setup put on this computer, changes nothing
gritmemory setup --remove    # guided undo, each step asked and skippable
```

`--remove` disconnects your projects from Claude Code (only gritmemory's own entries; other settings are untouched and backups are saved as `<file>.gritmemory-backup`), stops the service, removes the PATH lines setup added, removes the program, and last asks whether to delete gritmemory's data folder. That last question defaults to No. For scripts, `gritmemory setup --remove --yes` never deletes your data; add `--purge` to delete it too. Add `--dry-run` to only see what would happen.

Your Anthropic key, if you saved one with `gritmemory key set`, stays in the system password store: it is yours, so `--remove` never deletes it, even with `--purge`. `--remove` says so at the start and lists it under Kept at the end. To delete it, run `gritmemory key remove anthropic` before the program is removed, or afterwards open a terminal in the folder you downloaded gritmemory into and run `./gritmemory key remove anthropic` (on Windows `.\gritmemory key remove anthropic`). You can also delete it in your system's password manager, where its entry name includes gritmemory.

## Troubleshooting

**Claude Code does not use gritmemory ("MCP not approved").** In that project, run `claude` and approve the gritmemory server when asked. `gritmemory setup --status` shows whether the project is connected; `gritmemory install <path> --enable` connects it again and pre-approves the server.

**"gritmemory: command not found" (not found on PATH).** Open a new terminal window first; the PATH line setup added only applies to new windows. If it still fails, run `gritmemory setup --status` to see which shell file has the line, and `gritmemory doctor` to see what Claude Code's hooks can find.

**Windows PATH.** Setup adds `%LOCALAPPDATA%\Programs\gritmemory` to your user PATH. Close and reopen the terminal, or sign out and in, for it to count. `gritmemory setup --remove` takes only that entry out again and saves the old value in a file in your home folder.

**The service is not running.** Run `gritmemory status`, then `gritmemory start`. `gritmemory doctor` explains any problem it finds and exits with 1 when something real is wrong.

**The port is in use.** gritmemory uses port 5645. If another program has it, `gritmemory start` and `gritmemory doctor` say so. Choose another port before starting: `GRITMEMORY_PORT=5700 gritmemory start` (in PowerShell: `$env:GRITMEMORY_PORT = 5700; gritmemory start`). `GRITMEMORY_PORT=0` lets the system pick a free port. Use the same value for later commands.

## Where your data lives

Everything is in `~/.gritmemory` (on Windows, `.gritmemory` in your user folder). It holds the index database, the service file, the log, and small state files for the hooks. Set `GRITMEMORY_DATA_DIR` to use another folder. gritmemory never changes your project's source; inside a project it writes only `.claude/settings.json` (merged, other keys kept), `.mcp.json`, the two skills under `.claude/skills/` (`gritmemory-lookup` and `gritmemory-curation`), the scout agent at `.claude/agents/gritmemory-scout.md`, the one settings file of Codex, Cursor or Antigravity when you run `gritmemory connect` (Grok Build uses `.mcp.json`), and `slots.lock.json` when you apply slots. If you change the skill or the agent by hand, gritmemory leaves your version alone from then on.
