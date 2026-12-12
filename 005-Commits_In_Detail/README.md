# 📝 005 - Commits In Detail

[⬅️ Back to Course Home](../README.md)

Navigating the Git docs, atomic commits, commit message style, the default editor (and escaping Vim), more `git log` options, committing with a GUI, `--amend`, and `.gitignore`.

> 🎯 **By the end of this section you'll be able to:** look up any Git command in the official docs, split your work into small, focused (atomic) commits, write clear commit messages, survive Vim (or replace it with VS Code), format and filter `git log`, fix your last commit with `--amend`, and keep unwanted files out of Git with `.gitignore`.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [Navigating The Git Documentation](#2-navigating-the-git-documentation)
3. [Keeping Your Commits Atomic](#3-keeping-your-commits-atomic)
4. [Commit Messages: Present Or Past Tense?](#4-commit-messages-present-or-past-tense)
5. [Escaping Vim & Configuring Git's Default Editor](#5-escaping-vim--configuring-gits-default-editor)
6. [A Closer Look At The Git Log Command](#6-a-closer-look-at-the-git-log-command)
7. [Committing With A GUI](#7-committing-with-a-gui)
8. [Fixing Mistakes With Amend](#8-fixing-mistakes-with-amend)
9. [Ignoring Files With .gitignore](#9-ignoring-files-with-gitignore)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Committing In Detail](https://www.canva.com/design/DAEXMibkysc/uO4KEygGGLG13bkHSnzbgQ/view) *(link may no longer work)*
- 📄 Offline PDF: [004_Git_And_Github_Basic_Committing_In_Detail.pdf](../000-Resources/001-Resources/Resources/004_Git_And_Github_Basic_Committing_In_Detail.pdf)

---

## 2. Navigating The Git Documentation

> 📁 Folder: [002-Navigating_The_Git_Documentation](002-Navigating_The_Git_Documentation/)

### 📝 Notes

- The official reference docs list every Git command and all of its options.
- The free **Pro Git** e-book covers Git concepts in depth.
- Built-in help is also available from the terminal:

```bash
git help <command>     # e.g. git help commit
git <command> --help   # same as above
git <command> -h       # short summary of the options, printed right in the terminal
```

#### Where the help opens

| Platform | `git help commit` opens... | How to close it |
|---|---|---|
| Windows (Git Bash) | The HTML docs page in your **browser** | Close the tab |
| macOS / Linux | The **man page** in the terminal | Press `q` |

Inside a man page: `↑`/`↓` or `Space` to scroll, `/word` to search, `n` for the next match, and `q` to quit.

#### How a docs page is laid out

```text
 ┌─ git-commit ────────────────────────────────────────────────┐
 │ NAME         git-commit - Record changes to the repository  │ ← one-line summary
 │ SYNOPSIS     git commit [-a | --interactive] [-m <msg>] ... │ ← every way to call it
 │ DESCRIPTION  Create a new commit containing ...             │ ← what it does
 │ OPTIONS      -a, --all    Automatically stage files ...     │ ← every flag explained
 │              -m <msg>     Use the given <msg> as the ...    │
 │ EXAMPLES     ...                                            │ ← real usage
 │ SEE ALSO     git-add, git-log, ...                          │ ← related commands
 └─────────────────────────────────────────────────────────────┘
```

#### Reading the SYNOPSIS

The SYNOPSIS uses a small notation. Once you know it, every docs page makes sense:

```text
git commit [-a | --interactive | --patch] [-s] [-v] [--amend]
           [-F <file> | -m <msg>] [--allow-empty] ...
           [--] [<pathspec>...]
```

| Notation | Meaning | Example |
|---|---|---|
| `[ ]` | Optional: you can leave it out | `[--amend]` |
| `< >` | Placeholder: replace it with your own value | `<msg>` → `"Fix typo"` |
| `a \| b` | Choose **one** of these | `-F <file> \| -m <msg>` |
| `...` | Can be repeated | `<pathspec>...` → several files |
| `--` | "End of options": everything after it is a file name | `git log -- index.html` |

#### Quick help in the terminal

```text
$ git commit -h
usage: git commit [<options>] [--] <pathspec>...

    -q, --quiet           suppress summary after successful commit
    -v, --verbose         show diff in commit message template
    ...
    -m, --message <message>
                          commit message
    ...
    -a, --all             commit all changed files
    ...
```

> 💡 Can't remember a flag? `git <command> -h` is the fastest way to check, and you never leave the terminal.

#### Pro Git chapters that match this course

| Pro Git chapter | Course sections |
|---|---|
| 1. Getting Started | [002](../002-Introducing_Git/README.md), [003](../003-Installation_And_Setup/README.md) |
| 2. Git Basics | [004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md), this section, [010](../010-Undoing_Changes_And_Time_Traveling/README.md), [017](../017-Git_Tags/README.md), [020](../020-Writing_Custom_Git_Aliases/README.md) |
| 3. Git Branching | [006](../006-Working_With_Branches/README.md), [007](../007-Merging_Branches/README.md), [012](../012-Fetching_And_Pulling/README.md), [015](../015-Rebasing/README.md) |
| 6. GitHub | [011](../011-Github_The_Basics/README.md), [013](../013-Github_Grab_Bag_Odds_And_Ends/README.md), [014](../014-Git_Collaboration_Workflow/README.md) |
| 7. Git Tools | [009](../009-Ins_And_Outs_Of_Stashing/README.md), [016](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md), [019](../019-Reflog_Retrieving_Lost_Work/README.md) |
| 10. Git Internals | [018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) |

### 🔗 References

- Git Reference Docs: <https://git-scm.com/docs>
- Pro Git e-book: <https://git-scm.com/book/en/v2>

---

## 3. Keeping Your Commits Atomic

> 📁 Folder: [003-Keeping_Your_Commits_Atomic](003-Keeping_Your_Commits_Atomic/)

### 📝 Notes

- **Atomic commits:** when possible, a commit should cover **a single feature, change or fix**. Keep each commit **focused on a single thing**.
- Benefits:
  - Much easier to **undo or roll back** changes later.
  - Makes your code / project **easier to review**.
- 💡 Use `git add <specific files>` (not always `git add .`) to group related changes into separate commits.

#### One big commit vs atomic commits

```text
 BAD: one big commit                       GOOD: atomic commits
 ───────────────────────────────           ──────────────────────────────────────
 a1b2c3d  "Lots of changes"                e4f5a6b  Add dark mode toggle
          (dark mode + login fix +         c7d8e9f  Fix login button alignment
           README + new logo, all          0a1b2c3  Update install steps in README
           mixed together)                 9d8c7b6  Replace logo with SVG version
```

Now imagine the login fix turns out to introduce a new bug:

| | One big commit | Atomic commits |
|---|---|---|
| Undo only the login fix | ❌ Impossible without also undoing dark mode, the README and the logo | ✅ `git revert c7d8e9f` undoes just that change ([Section 010](../010-Undoing_Changes_And_Time_Traveling/README.md)) |
| Code review | The reviewer must untangle 4 changes at once | Each commit is small and easy to check |
| Reading `git log` | "Lots of changes" tells you nothing | Every line says exactly what happened |
| Finding the commit that broke something | Hard | Easy: each commit does one thing |

> 💡 **Rule of thumb:** if you need the word **"and"** to describe a commit ("Add dark mode *and* fix login"), it should probably be two commits.

#### Splitting work into atomic commits

You worked for an hour and changed four files. Group them into focused commits:

```bash
git status                                  # see everything you changed
git add theme.css theme-toggle.js           # only the dark-mode files
git commit -m "Add dark mode toggle"
git add login.css
git commit -m "Fix login button alignment"
git add README.md
git commit -m "Update install steps in README"
```

#### Staging part of a file with `git add -p`

When **one file** contains two unrelated changes, `-p` (patch mode) lets you stage it piece by piece ("hunk" by hunk):

```text
$ git add -p app.js
@@ -10,6 +10,7 @@ function login() {
+  validateEmail(email);
(1/2) Stage this hunk [y,n,q,a,d,s,e,?]? y

@@ -42,3 +43,4 @@ function renderFooter() {
+  // TODO: new footer links
(2/2) Stage this hunk [y,n,q,a,d,s,e,?]? n
```

| Key | Meaning |
|---|---|
| `y` | Yes, stage this hunk |
| `n` | No, skip it (it stays unstaged) |
| `s` | Split it into smaller hunks |
| `q` | Quit (keep what you've staged so far) |
| `?` | Help for all the keys |

The exact list of keys varies slightly between Git versions.

### 🖼️ Screenshots

![Atomic Commits](003-Keeping_Your_Commits_Atomic/Resources/001_atomic_commits.png)

---

## 4. Commit Messages: Present Or Past Tense?

> 📁 Folder: [004-Commit_Messages_Present_Or_Past_Tense](004-Commit_Messages_Present_Or_Past_Tense/)

### 📝 Notes

- **Git docs recommend present-tense imperative style:**
  > *Describe your changes in imperative mood, e.g. "make xyzzy do frotz" instead of "[This patch] makes xyzzy do frotz" or "I changed xyzzy to do frotz", as if you are giving orders to the codebase to change its behavior.*
- ✅ `Add navbar to homepage` (imperative) vs. `Added navbar to homepage` (past tense)
- **You do NOT have to follow this pattern.** Many developers prefer past tense. What matters is **consistency**, especially on a team with many people committing.

#### The "If applied, this commit will..." test

A good imperative summary completes this sentence:

```text
 If applied, this commit will ... Add navbar to homepage          ✅
 If applied, this commit will ... Fix crash when cart is empty    ✅
 If applied, this commit will ... Added navbar to homepage        ❌ reads oddly
 If applied, this commit will ... fixed stuff                     ❌ says nothing
```

This is also why Git's own messages use the imperative: `Merge branch 'feature'`, `Revert "Add navbar"`.

#### Anatomy of a great commit message

```text
 Add password strength meter to signup form       ← summary: ~50 chars max, imperative, no period
                                                  ← blank line
 Users kept choosing weak passwords. The meter    ← body (optional): WHAT changed and WHY,
 shows weak / medium / strong as they type          wrapped at ~72 characters per line
 and blocks the form when the password is weak.

 Closes #42                                       ← optional: link to an issue
```

Write it in the editor (`git commit`), or with several `-m` flags. Each `-m` becomes its own paragraph:

```bash
git commit -m "Add password strength meter to signup form" -m "Users kept choosing weak passwords."
```

#### Vague vs clear messages

| ❌ Vague | ✅ Clear |
|---|---|
| `fixed stuff` | `Fix crash when cart is empty` |
| `update` | `Update Node version to 20 in CI config` |
| `changes` | `Rename getData to fetchUserProfile` |
| `asdfgh` | `Add unit tests for price calculator` |
| `WIP` | `Add checkout page skeleton (no styling yet)` |

#### Bonus: Conventional Commits

Many teams add a **type prefix**, so the history is easy to scan and changelogs can be generated automatically:

```text
feat: add dark mode toggle
fix: correct login button alignment
docs: update install steps in README
style: format CSS with Prettier
refactor: extract price calculation into a helper
test: add tests for price calculator
chore: bump dependencies
```

> 💡 Whichever style you choose, **be consistent**, and follow your team's convention if there is one.

### 🔗 References

- Blog: <https://medium.com/@corrodedlotus/which-tense-should-be-used-on-a-git-commit-message-121cb641134b>
- Blog: <https://www.danclarke.com/git-tense>
- Quora discussion: <https://www.quora.com/Which-tense-should-be-used-in-a-git-commit-message-past-present-and-why>
- Stack Overflow: <https://stackoverflow.com/questions/3580013/should-i-use-past-or-present-tense-in-git-commit-messages>
- Extra: How to Write a Git Commit Message: <https://cbea.ms/git-commit/>
- Extra: Conventional Commits: <https://www.conventionalcommits.org/>

### 🖼️ Screenshots

![Present-Tense Imperative Style](004-Commit_Messages_Present_Or_Past_Tense/Resources/001_present_or_past.png)
![You do NOT have to follow this pattern](004-Commit_Messages_Present_Or_Past_Tense/Resources/002_present_or_past.png)

---

## 5. Escaping Vim & Configuring Git's Default Editor

> 📁 Folder: [005-Escaping_Vim_And_Configuring_Gits_Default_Editor](005-Escaping_Vim_And_Configuring_Gits_Default_Editor/)

### 📝 Notes

- `git commit` (without `-m`) opens a text editor. On Mac/Linux the default is often **Vim**.
- Windows users already set VS Code as the editor in the Git Bash installer.

**Committing with Vim:**

1. Run `git commit`.
2. Press **`i`** to enter insert mode.
3. Type your commit message.
4. Press **`Esc`** to leave insert mode.
5. Type **`:wq`** and press Enter (**w**rite and **q**uit).

#### Vim in one picture

```text
          press  i                  press  Esc
 ┌─────────────┐ ──────▶ ┌─────────────┐ ──────▶ ┌────────────────────────┐
 │ NORMAL mode │         │ INSERT mode │         │ NORMAL mode            │
 │ keys are    │         │ type your   │         │ :wq + Enter            │
 │ commands    │         │ message     │         │   = save & quit        │
 └─────────────┘         └─────────────┘         │ :q! + Enter            │
                                                 │   = quit without saving│
                                                 └────────────────────────┘
```

| Keys (in normal mode) | Action |
|---|---|
| `i` | Start typing (insert mode) |
| `Esc` | Stop typing (back to normal mode) |
| `:wq` + Enter | **W**rite (save) and **q**uit → the commit is made |
| `:x` + Enter, or `ZZ` | Same as `:wq` |
| `:q!` + Enter | Quit **without** saving → the commit is cancelled |

> ⚠️ If you quit without writing a message, Git cancels: `Aborting commit due to empty commit message.` Nothing is lost. Your changes are still staged, so just run `git commit` again.

#### Set VS Code as Git's default editor

```bash
git config --global core.editor "code --wait"
```

- `--wait` tells Git to **wait until you close the tab**. Without it, VS Code returns immediately, Git sees an empty message, and the commit is cancelled.
- The `code` command must work in your terminal. On macOS: open VS Code → Command Palette (`Cmd+Shift+P`) → **"Shell Command: Install 'code' command in PATH"**.

```text
 git commit ──▶ VS Code opens COMMIT_EDITMSG ──▶ type the message ──▶ save + close the tab ──▶ commit created ✅
```

#### Other editors

| Editor | Command |
|---|---|
| VS Code | `git config --global core.editor "code --wait"` |
| Nano (simple terminal editor) | `git config --global core.editor "nano"` |
| Vim | `git config --global core.editor "vim"` |
| Sublime Text | `git config --global core.editor "subl -n -w"` |
| Notepad++ (Windows) | `git config --global core.editor "'C:/Program Files/Notepad++/notepad++.exe' -multiInst -notabbar -nosession -noPlugin"` |

Check the current setting with `git config --global core.editor`.

> 💡 In the editor, the first line is the commit **summary**. Leave a blank line, then write a longer **description** if needed. Save and close the file to finish the commit.

### 🔗 References

- Git setup & config: <https://git-scm.com/book/en/v2/Appendix-C%3A-Git-Commands-Setup-and-Config>

### 🖼️ Screenshots

![git commit opens editor](005-Escaping_Vim_And_Configuring_Gits_Default_Editor/Resources/001_git_commit.png)

---

## 6. A Closer Look At The Git Log Command

> 📁 Folder: [006-A_Closer_Look_At_The_Git_Log_Command](006-A_Closer_Look_At_The_Git_Log_Command/)

### 📝 Notes

`git log` has many options for formatting and filtering history:

```bash
git log                   # Full history
git log --abbrev-commit   # Show shortened commit hashes
git log --oneline         # One line per commit: short hash + message
                          # (shorthand for --pretty=oneline --abbrev-commit)
```

#### Same history, different views

```text
$ git log --abbrev-commit
commit 8f2c1a9 (HEAD -> master)
Author: Your Name <you@example.com>
Date:   Tue Jan 5 09:14:02 2021 +0530

    Add sound effects to cat

commit 3b9e7d1
Author: Your Name <you@example.com>
Date:   Mon Jan 4 10:21:43 2021 +0530

    Add cat and dog files

$ git log --oneline
8f2c1a9 (HEAD -> master) Add sound effects to cat
3b9e7d1 Add cat and dog files
```

In a repo with branches ([Sections 006](../006-Working_With_Branches/README.md) & [007](../007-Merging_Branches/README.md)), add `--graph --all`:

```text
$ git log --oneline --graph --all
*   4f6a2c1 (HEAD -> master) Merge branch 'search'
|\
| * 9b8e7d6 (search) Add search bar
* | 3c2b1a0 Fix footer typo
|/
* 1a2b3c4 Initial commit
```

#### Formatting options

| Command | Shows |
|---|---|
| `git log --oneline` | One line per commit |
| `git log --graph` | An ASCII graph of branches and merges |
| `git log --all` | Commits from **all** branches, not only the current one |
| `git log --stat` | Which files changed in each commit, and by how much |
| `git log -p` | The full diff (patch) of each commit |
| `git log --pretty=format:"..."` | A custom format that you design |

```text
$ git log --stat -1
commit 8f2c1a94d3b7e6f5a0c9d8e7b6a5f4e3d2c1b0a9 (HEAD -> master)
Author: Your Name <you@example.com>
Date:   Tue Jan 5 09:14:02 2021 +0530

    Add sound effects to cat

 cat.txt   |   2 ++
 sound.mp3 | Bin 0 -> 48213 bytes
 2 files changed, 2 insertions(+)
```

Custom format placeholders:

| Placeholder | Meaning |
|---|---|
| `%h` / `%H` | Short / full commit hash |
| `%an` / `%ae` | Author name / email |
| `%ar` / `%ad` | Author date: relative ("2 days ago") / absolute |
| `%s` | Subject (first line of the message) |
| `%d` | Branch and tag names |

```text
$ git log --pretty=format:"%h - %an, %ar : %s"
8f2c1a9 - Your Name, 2 days ago : Add sound effects to cat
3b9e7d1 - Your Name, 3 days ago : Add cat and dog files
```

#### Filtering options

| Command | Shows only commits... |
|---|---|
| `git log -3` (or `-n 3`) | The 3 most recent ones |
| `git log --author="Colt"` | By a matching author |
| `git log --since="2 weeks ago"` | Newer than a date (`--until` for older) |
| `git log --grep="navbar"` | Whose **message** contains "navbar" |
| `git log -S "loginUser"` | That **added or removed** the text `loginUser` in the code |
| `git log -- index.html` | That changed `index.html` |
| `git log main..feature` | That are on `feature` but not yet on `main` |

Options can be combined: `git log --oneline -5 --author="Colt" -- index.html`.

#### Moving around a long log (the pager)

| Key | Action |
|---|---|
| `Space` / `b` | Next page / previous page |
| `↑` / `↓` | Scroll one line |
| `/word` then `n` | Search for "word", then jump to the next match |
| `q` | Quit and return to the prompt |

> 💡 Typing `git log --oneline --graph --all` a lot? Turn it into a short alias ([Section 020](../020-Writing_Custom_Git_Aliases/README.md)).

### 🔗 References

- `git log` docs: <https://git-scm.com/docs/git-log>

---

## 7. Committing With A GUI

> 📁 Folder: [007-Committing_With_A_Gui](007-Committing_With_A_Gui/)

### 📝 Notes

- The instructor shows staging and committing through the **GitKraken** UI:
  1. Unstaged files appear in the right-hand panel.
  2. Click **Stage File** (or **Stage all changes**).
  3. Enter a commit **summary** (and optional description).
  4. Click **Commit changes**.
- Same workflow as the command line (add → commit), with visual buttons.

#### GitKraken's commit panel (simplified)

```text
 ┌──────────────────────────────────┬──────────────────────────────────┐
 │ COMMIT GRAPH                     │ 2 file changes on master         │
 │                                  │                                  │
 │  o  // WIP                       │ Unstaged Files (2)               │
 │  o  Add cat and dog files        │   index.html        [Stage File] │
 │  o  Initial commit               │   style.css         [Stage File] │
 │                                  │ [Stage all changes]              │
 │                                  │                                  │
 │                                  │ Staged Files (0)                 │
 │                                  │                                  │
 │                                  │ Commit                           │
 │                                  │   Summary:     [______________]  │
 │                                  │   Description: [______________]  │
 │                                  │ [Commit changes to 0 files]      │
 └──────────────────────────────────┴──────────────────────────────────┘
```

#### GUI action ↔ terminal command

| In GitKraken | Same as |
|---|---|
| **Stage File** | `git add <file>` |
| **Stage all changes** | `git add -A` |
| **Unstage File** | `git restore --staged <file>` |
| Summary + Description | First line + body of the commit message |
| **Commit changes** | `git commit` |
| The graph on the left | `git log --oneline --graph --all` |
| Clicking a file to see its changes | `git diff` ([Section 008](../008-Comparing_Changes_With_Git_Diff/README.md)) |

#### VS Code has a Git GUI built in

Open the **Source Control** panel (`Ctrl+Shift+G`, or `Cmd+Shift+G` on Mac):

1. Hover over a changed file and click **`+`** to stage it (or the `+` next to "Changes" to stage everything).
2. Type the message in the box at the top.
3. Click **✓ Commit** (or press `Ctrl+Enter`).

> 💡 GUIs and the command line work on the **same `.git` folder**, so you can mix them freely: stage in VS Code, commit in the terminal, view the graph in GitKraken.

---

## 8. Fixing Mistakes With Amend

> 📁 Folder: [008-Fixing_Mistakes_With_Amend](008-Fixing_Mistakes_With_Amend/)

### 📝 Notes

- Suppose you just made a commit and then realized you **forgot to include a file**, or made a **typo in the commit message**.
- Instead of making a brand new commit, **"redo" the previous commit** with `--amend`.
- ⚠️ This only works on the **most recent commit**.

```bash
git commit -m "some commit"
git add forgotten_file
git commit --amend          # Adds the staged file to the previous commit
                            # (the editor opens, so you can also edit the message)

git commit --amend          # With nothing staged: just edit the last commit message
git commit --amend -m "New message"   # Replace the message inline
```

#### What `--amend` really does

Amend doesn't edit the old commit. It **replaces** it with a brand-new commit that has a new hash:

```text
 Before:   A ─── B ─── C          ← master (HEAD)
                       "Add navbr"  (typo, and navbar.css was forgotten)

 $ git add navbar.css
 $ git commit --amend -m "Add navbar"

 After:    A ─── B ─── C'         ← master (HEAD)
                  \    "Add navbar" (includes navbar.css, NEW hash)
                   \
                    C             (the old commit: no longer on the branch,
                                   still recoverable for a while, Section 019)
```

#### Example session

```text
$ git commit -m "Add navbr"
[master 5d41a2b] Add navbr
 1 file changed, 12 insertions(+)

$ git add navbar.css                      # the file you forgot
$ git commit --amend -m "Add navbar"
[master 9e107d9] Add navbar               # ← a new hash
 Date: Tue Jan 5 10:02:11 2021 +0530
 2 files changed, 30 insertions(+)

$ git log --oneline
9e107d9 (HEAD -> master) Add navbar       # still ONE commit, not two
1a2b3c4 Initial commit
```

#### Useful variations

| Command | What it does |
|---|---|
| `git commit --amend` | Add the staged changes to the last commit and edit the message in the editor |
| `git commit --amend -m "New message"` | Same, with the new message inline |
| `git commit --amend --no-edit` | Add the staged changes and **keep** the old message |
| `git commit --amend --reset-author --no-edit` | Fix the author after correcting `user.name` / `user.email` |

> ⚠️ **Only amend commits you haven't pushed or shared yet.** Amending creates a new hash, so your history no longer matches your teammates' copies ([Section 015](../015-Rebasing/README.md) explains this golden rule).
>
> 💡 Need to fix an **older** commit, not the last one? Use interactive rebase ([Section 016](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md)).

### 🔗 References

- `git commit` docs: <https://git-scm.com/docs/git-commit>

### 🖼️ Screenshots

![Amending Commits](008-Fixing_Mistakes_With_Amend/Resources/001_git_amend.png)

---

## 9. Ignoring Files With .gitignore

> 📁 Folder: [009-Ignoring_Files_With_Gitignore](009-Ignoring_Files_With_Gitignore/)

### 📝 Notes

- A **`.gitignore`** file tells Git which files and directories to **ignore** in a repository.
- Useful for files you **NEVER** want to commit:
  - Secrets, API keys, credentials, etc.
  - Operating system files (`.DS_Store` on Mac)
  - Log files
  - Dependencies & packages (e.g. `node_modules/`)
- Create a file named `.gitignore` in the **root** of the repository and write patterns inside:

```gitignore
# ignore files named .DS_Store
.DS_Store

# ignore an entire directory
folderName/

# ignore any file with the .log extension
*.log

# ignore secrets / environment files
.env

# ignore dependencies
node_modules/
```

> 💡 In `.gitignore`, a `#` comment must be on its own line.

#### Before and after `.gitignore`

```text
$ git status
Untracked files:
        .DS_Store
        .env
        debug.log
        index.html
        node_modules/

$ printf ".DS_Store\n.env\n*.log\nnode_modules/\n" > .gitignore
$ git status
Untracked files:
        .gitignore          ← commit this file, so your whole team shares the rules
        index.html          ← only the files you really want to track are left
```

#### Pattern cheat sheet

| Pattern | Ignores |
|---|---|
| `secrets.txt` | Any file named `secrets.txt`, in any folder |
| `/secrets.txt` | Only `secrets.txt` in the **root** of the repo |
| `logs/` | Any folder named `logs` (and everything inside it) |
| `*.log` | Every file ending in `.log` |
| `!keep.log` | **Exception:** do NOT ignore `keep.log`, even though `*.log` matches it |
| `build/*.js` | `.js` files directly inside `build/` (not in its subfolders) |
| `**/temp` | `temp` at any depth |
| `docs/**/*.pdf` | Every PDF anywhere inside `docs/` |

#### ⚠️ Files that are already tracked are NOT ignored

`.gitignore` only affects **untracked** files. If you committed a file before adding it to `.gitignore`, Git keeps tracking it. To stop tracking it (the file stays on your disk):

```bash
git rm --cached .env                 # remove it from Git, keep the local file
git commit -m "Stop tracking .env"
```

> ⚠️ If a **secret** (password, API key) was ever committed and pushed, treat it as leaked and change it. It is still inside the old commits.

#### Handy extras

```bash
git check-ignore -v debug.log     # Which rule ignores this file?
# → .gitignore:3:*.log    debug.log

git status --ignored              # Also list the ignored files

# A personal, global ignore file for OS/editor junk (applies to all your repos):
git config --global core.excludesFile ~/.gitignore_global
```

- Git doesn't track **empty folders**. To keep one, put a placeholder file in it (by convention named `.gitkeep`).
- Ready-made templates for almost every language and framework: <https://github.com/github/gitignore>

### 🔗 References

- Generate `.gitignore` templates: <https://www.toptal.com/developers/gitignore/>
- `gitignore` docs: <https://git-scm.com/docs/gitignore>
- GitHub docs on ignoring files: <https://docs.github.com/en/get-started/getting-started-with-git/ignoring-files>

### 🖼️ Screenshots

![Ignoring Files](009-Ignoring_Files_With_Gitignore/Resources/001_gitignore.png)
![.gitignore patterns](009-Ignoring_Files_With_Gitignore/Resources/002_gitignore.png)

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir recipes && cd recipes
git init

# 1. Ignore junk BEFORE the first commit
printf "*.log\n.env\n" > .gitignore
echo "SECRET_KEY=abc123" > .env
echo "debug info" > debug.log
git status                              # only .gitignore is listed; .env and debug.log are hidden
git add .gitignore
git commit -m "Add .gitignore"

# 2. A commit with a mistake...
echo "# Pancakes" > pancakes.md
git add pancakes.md
git commit -m "Add pancake recipie"     # typo in the message!

# ...fixed with --amend (forgotten content + message in one go)
echo "- 2 eggs" >> pancakes.md
git add pancakes.md
git commit --amend -m "Add pancake recipe"

# 3. Another atomic commit
echo "# Waffles" > waffles.md
git add waffles.md
git commit -m "Add waffle recipe"

# 4. Look at the history in different ways
git log --oneline
git log --stat -1
git log --pretty=format:"%h | %an | %ar | %s"
git log --oneline -- pancakes.md
```

```text
$ git log --oneline
d4e5f6a (HEAD -> master) Add waffle recipe
b7e2f90 Add pancake recipe           ← the amended commit (the typo commit is gone)
4c1d3a8 Add .gitignore
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git help <cmd>` / `git <cmd> --help` | Full docs for a command |
| `git <cmd> -h` | Short summary of the options in the terminal |
| `git add -p` | Stage parts of a file, hunk by hunk |
| `git commit` | Commit using the editor (summary + body) |
| `git commit -m "summary" -m "body"` | Multi-paragraph message without the editor |
| `git config --global core.editor "code --wait"` | Use VS Code for commit messages |
| `i`, `Esc`, `:wq` / `:q!` (Vim) | Type, stop typing, save & quit / quit without saving |
| `git log --oneline` | One line per commit |
| `git log --oneline --graph --all` | Graph of all branches |
| `git log --stat` / `git log -p` | Files changed / full diffs |
| `git log -3 --author="X" --grep="Y"` | Filter commits |
| `git log -- <file>` | History of one file |
| `git commit --amend` | Redo the last commit (add files / fix the message) |
| `git commit --amend --no-edit` | Add staged files, keep the message |
| `git rm --cached <file>` | Stop tracking a file, keep it on disk |
| `git check-ignore -v <file>` | Show which `.gitignore` rule matches a file |

---

## ✅ Key Takeaways

1. The **docs** are your friend: `git help <cmd>` for the full page, `git <cmd> -h` for a quick reminder. Learn to read the SYNOPSIS: `[]` optional, `<>` placeholder, `|` choose one.
2. Make **atomic commits**: one change per commit. If the description needs "and", split it.
3. Write messages in the **imperative** ("Add navbar"). The exact style matters less than **consistency**.
4. In Vim: `i` to type, `Esc`, then `:wq`. Or switch to VS Code with `core.editor "code --wait"`.
5. `git log` can be **formatted** (`--oneline`, `--graph`, `--stat`, `--pretty`) and **filtered** (`-n`, `--author`, `--grep`, `-- <file>`).
6. `--amend` **replaces** the last commit with a new one. Only use it on commits you haven't pushed.
7. `.gitignore` keeps secrets, logs, OS junk and dependencies out of the repo, but only for files that **aren't tracked yet**.

---

[⬅️ Previous Section](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../006-Working_With_Branches/README.md)
