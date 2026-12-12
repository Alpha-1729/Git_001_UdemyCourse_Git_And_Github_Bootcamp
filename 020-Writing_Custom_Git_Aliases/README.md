# ⚡ 020 - Writing Custom Git Aliases

[⬅️ Back to Course Home](../README.md)

The global Git config file, writing aliases by hand or from the command line, aliases that take arguments, and useful alias collections online.

> 📄 Offline slides PDF: [018_Git_And_Github_Aliases.pdf](../000-Resources/001-Resources/Resources/018_Git_And_Github_Aliases.pdf)
>
> 🎯 **By the end of this section you'll be able to:** find and edit your Git config at every level, write aliases by hand or with `git config`, build aliases that take options, arguments and shell logic (`!`), list, check and remove them, and borrow good ones from popular collections.

---

## 📑 Topics

1. [The Global Git Config File](#1-the-global-git-config-file)
2. [Writing Our First Git Alias](#2-writing-our-first-git-alias)
3. [Setting Aliases From The Command Line](#3-setting-aliases-from-the-command-line)
4. [Aliases With Arguments](#4-aliases-with-arguments)
5. [Exploring Existing Useful Aliases Online](#5-exploring-existing-useful-aliases-online)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

> ℹ️ The outputs in this section come from a real practice repo (Git 2.52 on Windows, mostly in Git Bash). Your hashes, dates and paths will differ.

---

## 1. The Global Git Config File

> 📁 Folder: [001-Global_Git_Config_File](001-Global_Git_Config_File/)

### 📝 Notes

- Git looks for the **global config file** at **`~/.gitconfig`** or **`~/.config/git/config`**. Settings changed there apply **across all Git repos**.
- You can also change settings from the **command line** if you prefer.
- A typical global config has sections like `[user]` (name, email), `[core]` (editor, excludesfile), `[difftool]`, `[mergetool]`, `[filter "lfs"]`...

```bash
git config --global --edit       # Open ~/.gitconfig in your editor
git config --global --list       # Show all global settings
```

| Level | File | Flag |
|---|---|---|
| System | `/etc/gitconfig` | `--system` |
| Global (user) | `~/.gitconfig` | `--global` |
| Local (repo) | `.git/config` | `--local` (default) |

> Local overrides global, and global overrides system.

#### The three levels, visualized

```text
  Git reads all three files. For the same setting, the more specific file wins.

  SYSTEM   git config --system     every user on this computer
  │        Linux/macOS: /etc/gitconfig
  │        Windows:     C:\Program Files\Git\etc\gitconfig
  ▼ overridden by
  GLOBAL   git config --global     you, in every repo
  │        ~/.gitconfig  (or ~/.config/git/config)
  │        Windows:     C:\Users\YourName\.gitconfig
  ▼ overridden by
  LOCAL    git config --local      this one repo only
           <repo>/.git/config
```

- `~` means your **home folder**: `/Users/YourName` on macOS, `/home/YourName` on Linux, `C:\Users\YourName` on Windows.
- When you *read* a setting without a flag, Git combines all three levels. When you *write* one without a flag, it goes into the **current repo** (local).
- Config files are **never pushed or cloned**. Your aliases are yours alone: teammates don't get them unless you share the lines yourself.

#### Same setting at two levels: who wins? (real output)

```text
$ git config --global alias.lg "log --oneline --graph --decorate --all"
$ git config --local  alias.lg "log --oneline -3"        # same name, this repo only

$ git config --show-scope --get alias.lg
local   log --oneline -3                                  ← the local value wins inside this repo

$ git config --show-origin --get alias.lg
file:.git/config        log --oneline -3
```

Outside that repo, `git lg` still runs the global version.

#### Where does each setting come from?

`--show-origin` (which file) and `--show-scope` (which level) answer the question "why is Git behaving like this?":

```text
$ git config --list --show-scope --show-origin
system  file:C:/Program Files/Git/etc/gitconfig  filter.lfs.required=true
global  file:C:/Users/YourName/.gitconfig        user.name=Your Name
global  file:C:/Users/YourName/.gitconfig        alias.st=status -sb
global  file:C:/Users/YourName/.gitconfig        alias.lg=log --oneline --graph --decorate --all
local   file:.git/config                         core.bare=false
...
```

#### Inside a typical global config (what the screenshot shows)

The screenshot shows the instructor's `~/.gitconfig` open in VS Code. Here is the same file with the personal details replaced:

```ini
# ~/.gitconfig   (lines starting with # or ; are comments)
[filter "lfs"]
    clean = git-lfs clean -- %f
    smudge = git-lfs smudge -- %f
    process = git-lfs filter-process
    required = true
[user]
    name = Your Name
    email = 12345678+your-username@users.noreply.github.com
[core]
    excludesfile = /Users/YourName/.gitignore_global
    editor = code --wait
[difftool "sourcetree"]
    cmd = opendiff \"$LOCAL\" \"$REMOTE\"
    path =
[mergetool "sourcetree"]
    cmd = /Applications/Sourcetree.app/Contents/Resources/opendiff-w.sh \"$LOCAL\" \"$REMOTE\" -ancestor \"$BASE\" -merge \"$MERGED\"
    trustExitCode = true
[alias]
    s = status
```

| Section | What it holds | How it usually gets there |
|---|---|---|
| `[user]` | Name and email stamped on every commit you make | `git config --global user.name "Your Name"` |
| `[core]` | Core behavior: your editor, a global ignore file, line endings | `git config --global core.editor "code --wait"` |
| `[difftool "..."]` / `[mergetool "..."]` | External programs for viewing diffs and resolving conflicts (SourceTree here) | Usually added by the tool itself |
| `[filter "lfs"]` | Git LFS (Large File Storage) settings | Added by `git lfs install` (on Windows, the installer puts it in the system file) |
| `[init]` | Defaults for new repos | `git config --global init.defaultBranch main` |
| `[alias]` | Your shortcuts (this section!) | `git config --global alias.s status` |

> 💡 The email in the screenshot is a **GitHub "noreply" address**. On GitHub, go to **Settings → Emails → Keep my email addresses private** to get your own `ID+username@users.noreply.github.com`. Use it as `user.email` to keep your real email out of public commit history.

#### File format rules

| Rule | Example |
|---|---|
| Section names go in square brackets | `[user]`, `[alias]` |
| A subsection goes in quotes after the section name | `[difftool "sourcetree"]`, `[remote "origin"]` |
| Settings are `key = value` lines; indenting is optional, just for readability | `editor = code --wait` |
| `#` or `;` starts a comment (unless it's inside quotes) | `# my aliases` |
| Section and key names ignore upper/lower case | `[Alias]` = `[alias]`, `LG` = `lg` |
| On the command line, a key is written `section.key`... | `user.name`, `core.editor`, `alias.s` |
| ...or `section.subsection.key` | `remote.origin.url` |

#### Opening and reading the file

```bash
git config --global --edit          # Open ~/.gitconfig in Git's editor (core.editor)
code ~/.gitconfig                   # ...or open it yourself in VS Code (Git Bash / macOS / Linux)
code $HOME\.gitconfig               # ...the same from PowerShell
git config --global user.name       # Read one setting
git config --list --show-origin     # Every setting, plus the file it came from
```

> ⚠️ A typo in the file breaks **every** Git command, in every repo. A missing `]`, for example, gives `fatal: bad config line 1 in file C:/Users/YourName/.gitconfig`. Fix the line it names. The `git config ...` commands never write broken syntax, so they're the safer choice when you're unsure.
>
> 📚 Related notes: name and email in [003 → Configuring Your Git Name And Email](../003-Installation_And_Setup/README.md#5-configuring-your-git-name-and-email), the editor in [005 → Escaping Vim & Configuring Git's Default Editor](../005-Commits_In_Detail/README.md#5-escaping-vim--configuring-gits-default-editor), and the repo's own `.git/config` in [018 → Working With The Local Config File](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#1-working-with-the-local-config-file).

### 🖼️ Screenshots

![Global Git config: ~/.gitconfig or ~/.config/git/config](001-Global_Git_Config_File/Resources/001_global_config.png)
![A global .gitconfig file](001-Global_Git_Config_File/Resources/002_global_config.png)

---

## 2. Writing Our First Git Alias

> 📁 Folder: [002-Writing_First_Git_Alias](002-Writing_First_Git_Alias/)

### 📝 Notes

- **Aliases** make Git simpler and faster. For example, define `git ci` instead of typing `git commit`, or a custom `git lg` that prints a nicely formatted log.
- Add an **`[alias]`** section to `~/.gitconfig`:

```ini
[alias]
    s = status
    l = log
```

```bash
git s        # Runs git status
git l        # Runs git log
```

#### How Git expands an alias

```text
  You type:  git s
                 │
                 ▼
  1. Is "s" a built-in command (status, log, commit...)?  ── yes ──►  run the built-in
                 │ no
                 ▼
  2. Is there an alias.s in your config files?  ── no ──►  git: 's' is not a git command
                 │ yes
                 ▼
  3. Swap the alias for its value:  git s  →  git status
                 │
                 ▼
  4. Run it, keeping anything you typed after the alias (see topic 4)
```

#### Doing it by hand, step by step (like the screenshots)

1. Open the global file: `git config --global --edit`.
2. Scroll to the **bottom** and add an `[alias]` section. In the screenshot it goes after the `[mergetool "sourcetree"]` section.
3. Add one alias per line: `name = command`, **without** the word `git`.
4. Save the file. No restart is needed: Git reads the config every time it runs.

```text
$ git s
On branch main
nothing to commit, working tree clean

$ git l --oneline
5865898 Initial commit
```

#### Common mistakes (real error messages)

| ❌ Wrong | ✅ Right | What happens |
|---|---|---|
| `gs = git status` | `gs = status` | `expansion of alias 'gs' failed; 'git' is not a git command` (Git adds the `git` for you) |
| `my_alias = status` | `my-alias = status` | In the file: `fatal: bad config line 2 in file ...`. From the command line: `error: invalid key: alias.my_alias`. Names may use only letters, digits and `-`, and must start with a letter |
| `log = log --oneline` | `lg = log --oneline` | No error, but the alias is **ignored**: built-in commands always win |
| Alias saved in `.git/config` | Alias saved in `~/.gitconfig` | It only works in that one repo (see topic 3) |

#### Built-in commands always win (real output)

```text
$ git config --global alias.log status     # trying to "redefine" git log
$ git log --oneline -1
c31496c Add notes                          ← the real git log ran; the alias was ignored
```

> 💡 Want `git status` or `git log` to look different **by default**? Use their settings instead of an alias: `git config --global status.short true` makes `git status` print the short format, and `git config --global format.pretty oneline` makes `git log` print one line per commit.

#### Choosing good names

| Tip | Examples |
|---|---|
| Short names for things you type all day | `s`, `st`, `co`, `br`, `cm` |
| Descriptive names for special jobs | `last`, `unstage`, `undo`, `hist` |
| Letters, digits and `-` only, starting with a letter | `lg2`, `log-pretty` |
| Upper/lower case doesn't matter | `git LG` runs the same alias as `git lg` |
| Don't reuse a built-in command's name | `log`, `status`, `commit` are ignored as alias names |

> 💡 Git's "did you mean...?" list includes your aliases. With an alias called `lg2`, a typo like `git lgg` printed `The most similar commands are lg2, log`.

### 🖼️ Screenshots

![Adding aliases: [alias] s = status, l = log](002-Writing_First_Git_Alias/Resources/001_alias.png)
![The [alias] section in ~/.gitconfig](002-Writing_First_Git_Alias/Resources/002_alias.png)

---

## 3. Setting Aliases From The Command Line

> 📁 Folder: [003-Setting_Aliases_From_Command_Line](003-Setting_Aliases_From_Command_Line/)

### 📝 Notes

- Instead of editing the file, use `git config --global alias.<name> <command>`. It writes to the `[alias]` section for you.

```bash
git config --global alias.showmebranches branch
git showmebranches        # Runs git branch

git config --global alias.co checkout
git config --global alias.br branch
git config --global --unset alias.co     # Remove an alias
```

#### Anatomy of the command

```text
git config --global alias.showmebranches branch
      │       │       │         │          │
      │       │       │         │          └── what it runs: git branch
      │       │       │         └── the alias name: you'll type git showmebranches
      │       │       └── the section: [alias]
      │       └── which file: --global = ~/.gitconfig (every repo)
      └── Git's settings command
```

It adds these lines to `~/.gitconfig` (Git itself indents them with a tab):

```ini
[alias]
    showmebranches = branch
    co = checkout
    br = branch
```

#### Quote anything with spaces (real output)

```text
$ git config --global alias.lg "log --oneline --graph --decorate --all"     ✅ saved in full

$ git config --global alias.lgx log --oneline                                 ❌ no error...
$ git config --global --get alias.lgx
log                                     ← ...but only the first word was saved!

$ git config --global alias.lgy log --oneline --graph --all                    ❌
error: no action specified              ← too many words: nothing was saved
```

Without quotes, the shell hands Git separate words. Git reads one extra word as an optional *value pattern* (not as part of the alias), and treats any more than that as a mistake.

#### Quoting cheat sheet for each shell

| Where you type it | Plain alias with spaces | Alias with `!`, `$1` or inner `"` |
|---|---|---|
| Git Bash, macOS, Linux | `git config --global alias.lg "log --oneline --graph"` | Use **single** quotes: `git config --global alias.acm '!f() { git add -A && git commit -m "$1"; }; f'` |
| Windows PowerShell 5.1 | The same double quotes work | Single quotes **and** inner quotes written as `\"`: `git config --global alias.acm '!f() { git add -A && git commit -m \"$1\"; }; f'` |
| Any shell | Or edit the file: `git config --global --edit` | Or edit the file (see the quoting rules in topic 4) |

Why this matters:

- **Bash (in an interactive terminal):** inside double quotes, `!` triggers *history expansion*. Bash replaces `!f...` with an old command from your history (or prints `event not found`) before Git ever sees it. Single quotes turn that off.
- **Windows PowerShell 5.1** silently drops the inner quotes (real output):

```text
PS> git config --global alias.acm '!f() { git add -A && git commit -m "$1"; }; f'
PS> git config --global --get alias.acm
!f() { git add -A && git commit -m $1; }; f           ← the quotes around $1 are gone
PS> git config --global alias.acm '!f() { git add -A && git commit -m \"$1\"; }; f'
PS> git config --global --get alias.acm
!f() { git add -A && git commit -m "$1"; }; f         ← correct
```

Without those quotes, a message with spaces breaks: `git acm "Fix the navbar"` would run `git commit -m Fix the navbar`, and Git would treat `the` and `navbar` as file names.

> 💡 Whatever shell you use, **check the result** with `git config --global --get alias.<name>`. PowerShell 7.3+ passes quotes differently from 5.1, so checking is the only way to be sure.

#### Listing, checking and removing aliases (real output)

```text
$ git config --global --get-regexp '^alias\.'       # all your aliases
alias.s status
alias.l log
alias.lg log --oneline --graph --decorate --all
alias.cm commit -m

$ git config --global --get alias.lg                 # one alias
log --oneline --graph --decorate --all

$ git help lg                                        # what does this alias do?
'lg' is aliased to 'log --oneline --graph --decorate --all'

$ git config --global --unset alias.co               # remove one alias (no output)
$ git config --global --remove-section alias         # ⚠️ removes ALL your aliases at once
```

> 💡 `git config --get-regexp alias` (used in the Quick Reference) matches "alias" anywhere in a key. `'^alias\.'` only matches keys that **start** with `alias.`, which is stricter.

#### Newer syntax (Git 2.46+)

Recent Git versions also accept *subcommands*. Both styles do the same thing; this course (and most tutorials) uses the classic one.

| Classic | New style |
|---|---|
| `git config --global alias.co checkout` | `git config set --global alias.co checkout` |
| `git config --global --get alias.co` | `git config get --global alias.co` |
| `git config --global --unset alias.co` | `git config unset --global alias.co` |
| `git config --global --list` | `git config list --global` |

#### Global, local, or just once?

| Command | The alias works... |
|---|---|
| `git config --global alias.x "..."` | in **every** repo on your computer (saved in `~/.gitconfig`) |
| `git config alias.x "..."` (same as `--local`) | only in the **current** repo (saved in `.git/config`) |
| `git -c alias.x="..." x` | for **this one command** only (saved nowhere) |

```text
$ git -c alias.hi='!echo hi from a one-off alias' hi
hi from a one-off alias
```

> ⚠️ Forgot `--global`? Outside a repo, Git refuses with `fatal: not in a git directory`. Inside a repo, the alias silently lands in that repo's `.git/config` and won't work anywhere else.

---

## 4. Aliases With Arguments

> 📁 Folder: [004-Alias_With_Arguments](004-Alias_With_Arguments/)

### 📝 Notes

- Anything you type after an alias is **appended to the expanded command**, so aliases can include options and still take arguments.

```ini
[alias]
    s = status
    l = log
    showmebranches = branch
    cm = commit -m
```

```bash
git cm "Fix navbar"        # Runs git commit -m "Fix navbar"
```

- More handy aliases with built-in options:

```ini
[alias]
    lg = log --oneline --graph --decorate --all
    last = log -1 HEAD
    unstage = restore --staged
```

- Aliases that start with **`!`** run as **shell commands**, which allows more complex logic and positional arguments (`$1`, `$2`...):

```ini
[alias]
    # git acm "message" → stage everything, then commit
    acm = "!f() { git add -A && git commit -m \"$1\"; }; f"
```

#### How extra words are appended

```text
  [alias]  cm = commit -m

  You type:   git  cm         "Fix navbar"
                   │           │
                   ▼           ▼   (your words are copied to the end, unchanged)
  Git runs:   git  commit -m  "Fix navbar"
```

| You type | Alias | Git runs |
|---|---|---|
| `git cm "Fix navbar"` | `cm = commit -m` | `git commit -m "Fix navbar"` |
| `git lg -5` | `lg = log --oneline --graph --decorate --all` | `git log --oneline --graph --decorate --all -5` |
| `git last -p` | `last = log -1 HEAD` | `git log -1 HEAD -p` |
| `git unstage app.js` | `unstage = restore --staged` | `git restore --staged app.js` |
| `git showmebranches -a` | `showmebranches = branch` | `git branch -a` |

Real output:

```text
$ git cm "Add stylesheet"
[main 4ee8c97] Add stylesheet
 1 file changed, 1 insertion(+)
 create mode 100644 style.css

$ git lg
* 4ee8c97 (HEAD -> main) Add stylesheet
* 5865898 Initial commit

$ git last
commit 4ee8c9752fdc8c91efcfd4ab9324adf433e00e9c
Author: Your Name <you@example.com>
Date:   Sat Dec 12 12:42:58 2026 +0530

    Add stylesheet

$ git add notes.txt
$ git unstage notes.txt
$ git s -s
?? notes.txt                 ← untracked again: the unstage worked
```

> ⚠️ A plain alias can only add your words at the **end**. To put an argument in the middle, use it twice, or run more than one command, you need a shell alias (`!`).

#### Shell aliases (`!`): what happens

```text
  [alias]  acm = "!f() { git add -A && git commit -m \"$1\"; }; f"

  You type:   git acm "Add notes"

  1. The value starts with "!", so Git hands it to a shell (sh) instead of running a Git command.
  2. Git adds your words at the end, so the shell runs:
         f() { git add -A && git commit -m "$1"; }; f "Add notes"
  3. That defines a function f, then calls it with "Add notes" as $1:
         git add -A  &&  git commit -m "Add notes"
```

```text
$ git acm "Add notes"
[main c31496c] Add notes
 1 file changed, 1 insertion(+)
 create mode 100644 notes.txt
```

#### Why the `f() { ...; }; f` wrapper?

Git appends your arguments to shell aliases **too**. Without a function, they show up twice:

```text
$ git config --global alias.echo1 '!echo $1'
$ git echo1 hello
hello hello          ← $1 printed "hello", then Git's appended "hello" printed again

$ git config --global alias.echo2 '!f() { echo "$1"; }; f'
$ git echo2 hello
hello                ← the appended word became f's argument, so it's printed once
```

#### Shell alias rules

| Rule | What it means |
|---|---|
| Starts with `!` | The rest runs in a shell. On Windows that's Git's own `sh` (from Git Bash), even when you run the alias from PowerShell or cmd |
| Write `git` yourself | Inside a shell alias, write `git add`, not just `add` |
| Arguments | Use `$1`, `$2`... (or `"$@"` for all of them) inside a function |
| Runs from the repo's top folder | Not from your current subfolder; `$GIT_PREFIX` holds the subfolder you were in |
| Can run any program | `visual = !gitk` opens gitk, Git's graphical history viewer (if it's installed) |

The top-folder rule in action (real output):

```text
$ cd src/app
$ git config --global alias.where '!pwd'
$ git where
/c/Users/YourName/projects/alias-lab     ← the repo's top folder, not src/app

$ git config --global alias.prefix '!echo "GIT_PREFIX=$GIT_PREFIX"'
$ git prefix
GIT_PREFIX=src/app/
```

#### Quoting rules inside the config file

```ini
[alias]
    # ✅ Whole value in "..." and inner quotes written as \"
    acm = "!f() { git add -A && git commit -m \"$1\"; }; f"
    # ❌ No outer quotes: the first ";" starts a comment and cuts the alias short
    bad = !f() { echo "$1"; }; f
```

What Git actually reads from the ❌ line (real output):

```text
$ git config --get alias.bad
!f() { echo $1                      ← cut off at ";" and the quotes were removed
$ git bad hello
f() { echo $1: -c: line 2: syntax error: unexpected end of file
```

> 💡 The easy way is to let `git config` write tricky aliases for you (from Git Bash, using single quotes). It adds the outer quotes and the `\"` escapes itself: it saved `acm` exactly like the ✅ line above.

### 🖼️ Screenshots

![cm = commit -m: an alias that takes an argument](004-Alias_With_Arguments/Resources/001_alias_with_arg.png)

---

## 5. Exploring Existing Useful Aliases Online

> 📁 Folder: [005-Exploring_Existing_Useful_Alias_Online](005-Exploring_Existing_Useful_Alias_Online/)

### 📝 Notes

Lots of people share their alias collections. Browse them and copy what you like into `~/.gitconfig`.

#### What you'll find in each collection

| Collection | What's inside | Good for |
|---|---|---|
| GitAlias | Hundreds of aliases in one big file, grouped by topic | Browsing ideas, or including the whole file |
| mwhite's gist | A compact set of short aliases for everyday commands | A quick starter set |
| durdn's blog post | Advanced examples with explanations (pretty logs, finding files, listing aliases...) | Learning how bigger aliases work |

#### How to borrow safely

1. **Read before you paste.** A `!` alias can run any command on your computer.
2. **Start small.** Add 5–10 aliases you'll really use; you can always add more later.
3. **Watch for dangerous commands** such as `reset --hard`, `clean -f` or `push --force` inside borrowed aliases: they can delete work.
4. **Test them in a practice repo**, and check what an alias does with `git help <alias>`.
5. **Check the names** don't clash with built-in commands (those get ignored) or with your own habits.

#### Keeping a collection in its own file: `[include]`

Instead of pasting hundreds of lines into `~/.gitconfig`, keep them in a separate file and include it:

```ini
# ~/.gitconfig
[include]
    path = ~/.gitconfig-aliases
```

```text
$ cat ~/.gitconfig-aliases
[alias]
    hist = log --oneline --graph

$ git hist -1
* c31496c Add notes
```

#### 🧰 Starter set of useful aliases (all tested)

```ini
[alias]
    # --- everyday shortcuts ---
    st = status -sb
    sw = switch
    co = checkout
    br = branch
    cm = commit -m
    dfs = diff --staged
    # --- history ---
    lg = log --oneline --graph --decorate --all
    last = log -1 HEAD
    hist = log --pretty=format:'%h %ad | %s%d [%an]' --graph --date=short
    # --- undo helpers ---
    unstage = restore --staged
    undo = reset --soft HEAD~1
    amend = commit --amend --no-edit
    # --- shell aliases ---
    save = !git add -A && git commit -m \"SAVEPOINT\"
    acm = "!f() { git add -A && git commit -m \"$1\"; }; f"
    # --- list all your aliases ---
    aliases = config --get-regexp ^alias
```

| You type | Git runs | Use it to |
|---|---|---|
| `git st` | `git status -sb` | See a short status plus the branch line |
| `git sw main` | `git switch main` | Switch branches |
| `git co <ref>` | `git checkout <ref>` | Classic checkout |
| `git br` | `git branch` | List or create branches |
| `git cm "msg"` | `git commit -m "msg"` | Commit quickly |
| `git dfs` | `git diff --staged` | Review what you're about to commit |
| `git lg` | `git log --oneline --graph --decorate --all` | See the whole history as a graph |
| `git last` | `git log -1 HEAD` | Show the latest commit |
| `git hist` | `git log --pretty=format:'...' --graph --date=short` | See history with dates and authors |
| `git unstage <file>` | `git restore --staged <file>` | Take a file out of the staging area |
| `git undo` | `git reset --soft HEAD~1` | Undo the last commit but keep its changes staged |
| `git amend` | `git commit --amend --no-edit` | Add staged changes to the last commit |
| `git save` | `git add -A` + `git commit -m "SAVEPOINT"` | Make a quick checkpoint |
| `git acm "msg"` | `git add -A` + `git commit -m "msg"` | Stage everything and commit |
| `git aliases` | `git config --get-regexp ^alias` | List your aliases |

The starter set in action (real output):

```text
$ git st
## main
?? a.txt

$ git add a.txt
$ git dfs --stat
 a.txt | 1 +
 1 file changed, 1 insertion(+)

$ git cm "Add a"
[main 6ee9da4] Add a
 1 file changed, 1 insertion(+)
 create mode 100644 a.txt

$ git hist
* 6ee9da4 2026-12-12 | Add a (HEAD -> main) [Your Name]
* 0a8a832 2026-12-12 | Initial commit [Your Name]

$ echo "b" > b.txt
$ git save
[main 344350d] SAVEPOINT
 1 file changed, 1 insertion(+)
 create mode 100644 b.txt

$ git last --oneline
344350d SAVEPOINT

$ git undo                   # the SAVEPOINT commit is gone...
$ git st
## main
A  b.txt                     ← ...but b.txt is still staged

$ git amend                  # fold b.txt into the "Add a" commit
[main 32acc4e] Add a
 Date: Sat Dec 12 12:46:02 2026 +0530
 2 files changed, 2 insertions(+)
 create mode 100644 a.txt
 create mode 100644 b.txt

$ git lg
* 32acc4e (HEAD -> main) Add a
* 0a8a832 Initial commit
```

> ⚠️ `undo` and `amend` **rewrite history**: only use them on commits you haven't pushed yet. See [010 → Undoing Commits With Git Reset](../010-Undoing_Changes_And_Time_Traveling/README.md#8-undoing-commits-with-git-reset) and [005 → Fixing Mistakes With Amend](../005-Commits_In_Detail/README.md#8-fixing-mistakes-with-amend).

#### Another option: aliases in your shell

You can also create shortcuts in the shell itself, so you don't even type `git`:

```bash
# Git Bash / macOS / Linux: add to ~/.bashrc (or ~/.zshrc), then open a new terminal
alias gs='git status'
alias glg='git log --oneline --graph --decorate --all'
```

```powershell
# PowerShell: add to your profile, then open a new window
# Create the profile if it doesn't exist yet: if (!(Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force }
# Open it with: notepad $PROFILE
function gs { git status @args }
function glg { git log --oneline --graph --decorate --all @args }
```

> ⚠️ In PowerShell, built-in aliases beat your functions. Names like `gc` (Get-Content), `gp` (Get-ItemProperty), `gl` (Get-Location), `gm` (Get-Member) and `gi` (Get-Item) are already taken, so a `function gc` would never run. Check a name first with `Get-Alias <name>`. If PowerShell says that running scripts is disabled, your execution policy is blocking the profile (see `Get-Help about_Execution_Policies`).

| | Git alias (`git s`) | Shell alias (`gs`) |
|---|---|---|
| Where it lives | `~/.gitconfig` | `~/.bashrc`, `~/.zshrc` or `$PROFILE` |
| Works in every terminal | ✅ anywhere Git runs | ❌ set up separately for each shell |
| Saves typing `git` | ❌ | ✅ |
| Easy to copy to a new computer | ✅ one file | ➖ one file per shell |

### 🔗 References

- GitAlias (a huge collection): <https://github.com/GitAlias/gitalias>
- Git aliases gist by mwhite: <https://gist.github.com/mwhite/6887990>
- Must-have Git aliases: <https://www.durdn.com/blog/2012/11/22/must-have-git-aliases-advanced-examples/>
- Pro Git book, "Git Aliases": <https://git-scm.com/book/en/v2/Git-Basics-Git-Aliases>
- Official docs (see the `alias.*` entry): <https://git-scm.com/docs/git-config>

---

## 🧪 Full Hands-On Walkthrough

Do this in a practice folder. Aliases created with `--global` stay on your computer afterwards (that's the point!). Step 7 shows how to remove the practice ones.

```bash
# 0. (Optional) Back up your global config first
cp ~/.gitconfig ~/.gitconfig.bak

# 1. A practice repo
mkdir alias-lab && cd alias-lab
git init -b main
echo "# Alias Lab" > README.md
git add README.md && git commit -m "Initial commit"

# 2. First aliases, by hand: add these lines at the bottom of the file, then save and close
#      [alias]
#          s = status
#          l = log
git config --global --edit
git s
git l --oneline

# 3. Aliases from the command line (quote anything with spaces)
git config --global alias.lg "log --oneline --graph --decorate --all"
git config --global alias.cm "commit -m"
git config --global alias.last "log -1 HEAD"
git config --global alias.unstage "restore --staged"

# 4. Use them: extra words are appended
echo "body { }" > style.css
git add style.css
git cm "Add stylesheet"
git lg
git last

# 5. Unstage with an alias
echo "temp" > notes.txt
git add notes.txt
git unstage notes.txt
git s -s                         # ?? notes.txt

# 6. A shell alias (Git Bash: single quotes!)
git config --global alias.acm '!f() { git add -A && git commit -m "$1"; }; f'
git acm "Add notes"
git lg

# 7. Inspect, then remove the practice aliases you don't want to keep
git config --global --get-regexp '^alias\.'
git help lg
git config --list --show-origin | grep alias     # PowerShell: ... | Select-String alias
git config --global --unset alias.last
git config --global --unset alias.unstage
```

After step 6, `git lg` should show three commits:

```text
* c31496c (HEAD -> main) Add notes
* 4ee8c97 Add stylesheet
* 5865898 Initial commit
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git config --global --edit` | Edit the global config file |
| `git config --global alias.<name> "<cmd>"` | Create an alias |
| `git config --global --unset alias.<name>` | Remove an alias |
| `git config --get-regexp alias` | List all aliases |
| `git config --global --get alias.<name>` | Show what one alias runs |
| `git help <alias>` | Explain an alias: `'lg' is aliased to '...'` |
| `git config alias.<name> "<cmd>"` | Create an alias for the current repo only |
| `git -c alias.<name>="<cmd>" <name>` | Use a one-off alias for a single command |
| `git config --global --remove-section alias` | ⚠️ Delete all aliases at once |
| `git config --list --show-origin` | Every setting and the file it comes from |
| `git config --list --show-scope` | Every setting and its level (system / global / local) |
| `name = "!f() { ...; }; f"` (in the file) | A shell alias that uses arguments (`$1`, `$2`...) |
| `[include]` + `path = ~/.gitconfig-aliases` | Keep aliases in a separate file |

---

## ✅ Key Takeaways

1. Git reads config at three levels: **system → global (`~/.gitconfig`) → local (`.git/config`)**, and the most specific one wins. Aliases usually go in the **global** file.
2. An alias is one line in the `[alias]` section, `name = command`, **without** the word `git`. Add it by editing the file or with `git config --global alias.<name> "<command>"`.
3. **Quote multi-word values** on the command line. Otherwise Git silently saves only the first word, or refuses.
4. Anything you type after an alias is **appended to the end**, so `cm = commit -m` takes a message.
5. **`!` aliases run in a shell**: write `git` yourself, wrap the code in `f() { ...; }; f` to use `$1`, and put the value in quotes in the file (`;` starts a comment). They run from the repo's top folder.
6. Built-in commands **can't be overridden**. Check an alias with `git help <alias>` and list them all with `git config --get-regexp ^alias`.
7. Borrow from GitAlias and the other collections, but **read before you paste** and start with a few aliases you'll really use.

---

> 🎉 Congratulations: this is the last section of the course!

[⬅️ Previous Section](../019-Reflog_Retrieving_Lost_Work/README.md) | [🏠 Course Home](../README.md)
