# 🧱 004 - The Very Basics Of Git: Adding & Committing

[⬅️ Back to Course Home](../README.md)

Repositories, `git init`, `git status`, the `.git` folder, staging with `git add`, committing with `git commit`, and viewing history with `git log`.

> 🎯 **By the end of this section you'll be able to:** create a repository, read every part of `git status`, explain the working directory → staging area → repository flow, stage exactly the changes you want, make commits, and read the history with `git log`. **This is the daily core of Git.**

---

## 📑 Topics

1. [Resources](#1-resources)
2. [What Is A Git Repo?](#2-what-is-a-git-repo)
3. [Git Init And Git Status](#3-git-init-and-git-status)
4. [The Mysterious .git Folder](#4-the-mysterious-git-folder)
5. [A Common Early Git Mistake](#5-a-common-early-git-mistake)
6. [The Committing Workflow Overview](#6-the-committing-workflow-overview)
7. [Staging Changes With Git Add](#7-staging-changes-with-git-add)
8. [The Git Commit Command](#8-the-git-commit-command)
9. [The Git Log Command](#9-the-git-log-command)
10. [Committing Exercise](#10-committing-exercise)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Git Basics](https://www.canva.com/design/DAEPH_Lq4Wk/wGpxJyUvCHfQT3jeXcs-Ww/view) *(link may no longer work)*
- 📄 Offline PDF: [003_Git_And_Github_Basic.pdf](../000-Resources/001-Resources/Resources/003_Git_And_Github_Basic.pdf)

---

## 2. What Is A Git Repo?

> 📁 Folder: [002-What_Is_A_Git_Repo](002-What_Is_A_Git_Repo/)

### 📝 Notes

- A Git **"Repo" (repository)** is a **workspace that tracks and manages files within a folder**.
- Whenever you want to use Git with a project or app, you create a new Git repository.
- You can have **as many repos** on your machine as you need, each with **separate histories and contents**.
- Think of a repo as a jar that holds the whole history (all commits) of a project.

#### What a repo looks like

A repo is just a normal folder plus a hidden **`.git`** folder where Git keeps the history:

```text
 my-website/                 ← the repository (a normal folder)
 ├── index.html              ┐
 ├── about.html              ├─ your files (the "working directory")
 ├── css/style.css           ┘
 └── .git/                   ← hidden: ALL of Git's data (commits, branches, config)
```

#### Many repos, completely separate

```text
 ~/projects/
 ├── portfolio/   (.git)  ●──●──●──●            its own history
 ├── blog/        (.git)  ●──●                  its own history
 └── game/        (.git)  ●──●──●──●──●──●      its own history
```

- Each repo knows nothing about the others. A commit in `blog` never appears in `game`.

#### Two ways to get a repo

| Way | Command | When |
|---|---|---|
| Turn an existing folder into a repo | `git init` | Starting your own project (this section) |
| Download an existing repo | `git clone <url>` | Copying a project from GitHub ([Section 011](../011-Github_The_Basics/README.md)) |

### 🖼️ Screenshots

![Repository](002-What_Is_A_Git_Repo/Resources/001_git_repo.png)

---

## 3. Git Init And Git Status

> 📁 Folder: [003-Git_Init_And_Git_Status](003-Git_Init_And_Git_Status/)

### 📝 Notes

- **`git status`** gives information on the **current status of a Git repository** and its contents.
  - It also tells you whether the current directory is a Git repository at all (`fatal: not a git repository` if it isn't).
- **`git init`** creates a **new Git repository**. You must initialize a repo before doing anything Git-related.
  - Do this **once per project**.
  - Initialize the repo in the **top-level folder** of your project.

```bash
git status   # Show the state of the repo (or tell you it's not a repo)
git init     # Initialize a new, empty Git repository in the current folder
```

#### Step by step, with real output

**1. In a normal folder, `git status` says it's not a repo:**

```text
$ mkdir animals && cd animals
$ git status
fatal: not a git repository (or any of the parent directories): .git
```

**2. `git init` creates the repo:**

```text
$ git init
Initialized empty Git repository in /Users/you/Desktop/animals/.git/
```

**3. Now `git status` works:**

```text
$ git status
On branch master

No commits yet

nothing to commit (create/copy files and use "git add" to track)
```

**4. Create some files. Git notices them but doesn't track them yet:**

```text
$ touch cat.txt dog.txt
$ git status
On branch master

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        cat.txt
        dog.txt

nothing added to commit but untracked files present (use "git add" to track)
```

#### How to read `git status`

| Section of the output | Meaning |
|---|---|
| `On branch master` | Which branch you're on ([Section 006](../006-Working_With_Branches/README.md)) |
| `No commits yet` | The repo has no history yet |
| `Untracked files:` | New files Git has **never** tracked |
| `Changes not staged for commit:` | Tracked files you've **modified** but not staged |
| `Changes to be committed:` | **Staged** changes that will go into the next commit |
| `nothing to commit, working tree clean` | Everything is committed. Nothing new |

> 💡 `git status` is **read-only and always safe**. Run it before and after every Git command while you learn. It even tells you which command to run next (the lines in parentheses).

#### Short format

```text
$ git status -s
?? cat.txt         ← ?? = untracked
A  dog.txt         ← A  = new file, staged
 M index.html      ← M in 2nd column = modified, NOT staged
M  style.css       ← M in 1st column = modified AND staged
```

### 🔗 References

- `git init` docs: <https://git-scm.com/docs/git-init>
- `git status` docs: <https://git-scm.com/docs/git-status>

### 🖼️ Screenshots

![git status](003-Git_Init_And_Git_Status/Resources/001_git_status.png)
![git init](003-Git_Init_And_Git_Status/Resources/002_git_init.png)

---

## 4. The Mysterious .git Folder

> 📁 Folder: [004-The_Mysterious_Git_Folder](004-The_Mysterious_Git_Folder/)

### 📝 Notes

- `git init` creates a **hidden `.git` folder** in your project. It contains **all of Git's tracking data**: history, branches, config and objects.
- ⚠️ If you delete the `.git` folder, you lose the whole Git history of the project. The files stay, but they're no longer a repo.
- Hidden folders aren't shown by a plain `ls`.

```bash
ls -a   # List all files, including hidden ones like .git
```

#### What's inside `.git`?

```text
$ ls -a
.  ..  .git  cat.txt  dog.txt

$ ls .git
HEAD  config  description  hooks  info  objects  refs
```

| Item | What it stores | Learn more |
|---|---|---|
| `HEAD` | Which branch you're currently on | [006](../006-Working_With_Branches/README.md), [018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) |
| `config` | Settings for this repo only (local config) | [018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) |
| `objects/` | The actual content: every version of every file, plus commits | [018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) |
| `refs/` | Branches and tags (pointers to commits) | [006](../006-Working_With_Branches/README.md), [017](../017-Git_Tags/README.md) |
| `hooks/` | Optional scripts that run on events (e.g. before a commit) | *(advanced)* |
| `index` | The **staging area** (appears after your first `git add`) | this section |
| `logs/` | The reflog: history of where HEAD has been (appears after the first commit) | [019](../019-Reflog_Retrieving_Lost_Work/README.md) |

```text
 animals/
 ├── cat.txt        ← what you edit
 ├── dog.txt
 └── .git/          ← Git's "brain": delete it and the history is gone
     ├── HEAD
     ├── config
     ├── objects/   ← snapshots of your files
     └── refs/      ← branches & tags
```

> ⚠️ Look inside to learn, but **never edit or delete files in `.git` by hand**. Use Git commands.
>
> 💡 To **un-Git** a folder on purpose (start over, or remove tracking), delete `.git`: `rm -rf .git`. Your files stay; only the history disappears.

---

## 5. A Common Early Git Mistake

> 📁 Folder: [005-A_Common_Early_Git_Mistake](005-A_Common_Early_Git_Mistake/)

### 📝 Notes

- **Git tracks a directory and all nested subdirectories.** Once a folder is a repo, everything inside it is tracked by that repo.
- ⚠️ **DO NOT INIT A REPO INSIDE OF A REPO!**
- Before running `git init`, run **`git status`** to make sure you're **not already inside a repo**.
- If you made a nested repo by mistake, delete the inner `.git` folder (`rm -rf .git` inside the nested folder).

#### Why it's a problem

```text
 projects/              (.git)   ← outer repo tracks EVERYTHING below it
 ├── notes.txt
 └── app/               (.git)   ❌ inner repo: a second history inside the first
     └── index.js
```

- The outer repo now sees `app/` as a strange embedded repo, and it **stops tracking the files inside it** normally.
- Two histories fight over the same files, which gets confusing fast.

#### How to check before running `git init`

```text
$ cd projects/app
$ git status
On branch master          ← ⚠️ you're ALREADY inside a repo, don't init here!
...

$ git rev-parse --show-toplevel
/Users/you/projects       ← shows the top folder of the repo you're in
```

If `git status` says `fatal: not a git repository`, it's safe to `git init`.

#### The other classic mistake: `git init` in your home folder

If you accidentally run `git init` in `~` (your home folder), Git tries to track **every file you own**. The symptom: `git status` lists hundreds of untracked files like `Desktop/`, `Documents/`, `Downloads/`...

```bash
cd ~
ls -a            # see a .git folder here? That's the problem
rm -rf ~/.git    # remove ONLY the .git folder (your files are safe)
```

> ⚠️ Type that carefully: `~/.git`, not `~`.

### 🖼️ Screenshots

![Git tracks nested subdirectories](005-A_Common_Early_Git_Mistake/Resources/001_git.png)
![Do not init a repo inside a repo](005-A_Common_Early_Git_Mistake/Resources/002_git.png)

---

## 6. The Committing Workflow Overview

> 📁 Folder: [006-The_Committing_Workflow_Overview](006-The_Committing_Workflow_Overview/)

### 📝 Notes

- A **commit** is a **checkpoint / snapshot** of your project.
- **Save vs Commit:**
  - *Saving* a file writes **one file** to disk.
  - *Committing* records changes across **multiple files and folders** in one snapshot.
- **The three areas:**

```text
 ┌───────────────────┐  git add   ┌───────────────────┐  git commit  ┌───────────────────┐
 │ WORKING DIRECTORY │ ─────────▶ │   STAGING AREA    │ ───────────▶ │    REPOSITORY     │
 │                   │            │     (index)       │              │   (.git history)  │
 │ files you see     │            │ changes chosen    │              │ permanent         │
 │ and edit          │            │ for the NEXT      │              │ snapshots         │
 │                   │            │ commit            │              │ (commits)         │
 └───────────────────┘            └───────────────────┘              └───────────────────┘
          ▲                                │
          └──── git restore --staged ──────┘   (unstage, Section 010)
```

- **The basic Git workflow:**

| Step | What happens |
|---|---|
| 1️⃣ **Work on stuff** | Make new files, edit files, delete files, etc. |
| 2️⃣ **Add changes** | Group specific changes together to prepare a commit (`git add`) |
| 3️⃣ **Commit** | Commit everything that was previously added (`git commit`) |

#### Analogy: packing a parcel 📦

| Git | Parcel |
|---|---|
| Working directory | Your room, with items everywhere |
| `git add` | Putting chosen items into the box |
| Staging area | The open box: you can still add or remove items |
| `git commit -m "..."` | Sealing the box and writing a label on it |
| Repository | The shelf of sealed, labeled boxes, kept forever in order |

#### Why have a staging area at all?

It lets you make **focused commits**, even when you've changed many things at once:

```text
 You changed 3 files while working:
   navbar.html  (new navbar)        ┐ related → commit 1: "Add navbar"
   navbar.css   (navbar styles)     ┘
   footer.html  (fixed a typo)      → commit 2: "Fix typo in footer"

 git add navbar.html navbar.css
 git commit -m "Add navbar"
 git add footer.html
 git commit -m "Fix typo in footer"
```

#### The life cycle of a file

```text
  ┌──────────┐  git add   ┌────────┐  git commit  ┌─────────────┐
  │UNTRACKED │ ─────────▶ │ STAGED │ ───────────▶ │ UNMODIFIED  │
  │(new file)│            │        │              │ (committed) │
  └──────────┘            └────────┘              └──────┬──────┘
                              ▲                          │ you edit the file
                              │ git add             ┌────▼─────┐
                              └──────────────────── │ MODIFIED │
                                                    └──────────┘
```

### 🖼️ Screenshots

![Working dir, staging, repo](006-The_Committing_Workflow_Overview/Resources/001_add_and_commit.png)
![Save vs Commit](006-The_Committing_Workflow_Overview/Resources/002_save_and_commit.png)
![The Basic Git Workflow](006-The_Committing_Workflow_Overview/Resources/003_basic_git_workflow.png)

---

## 7. Staging Changes With Git Add

> 📁 Folder: [007-Staging_Changes_With_Git_Add](007-Staging_Changes_With_Git_Add/)

### 📝 Notes

- `git add` **stages** changes to be committed.
- It tells Git: *"please include this change in our next commit."*

```bash
git add file1              # Stage one file
git add file1 file2 file3  # Stage multiple files (separate with spaces)
git add .                  # Stage ALL changes in the current directory
```

#### What staging looks like in `git status`

```text
$ git add cat.txt
$ git status
On branch master

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
        new file:   cat.txt                 ← staged (green in the terminal)

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        dog.txt                             ← still untracked (red)
```

After the first commit, editing a tracked file shows up as **not staged** until you add it:

```text
$ echo "meow" >> cat.txt
$ git status
On branch master
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   cat.txt

$ git add cat.txt
$ git status
On branch master
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   cat.txt
```

#### More ways to add

| Command | Stages |
|---|---|
| `git add cat.txt` | One file |
| `git add cat.txt dog.txt` | Several files |
| `git add css/` | Everything inside a folder |
| `git add *.html` | All `.html` files in the current folder (wildcard) |
| `git add .` | All changes (new, modified, deleted) in the current folder **and below** |
| `git add -A` | All changes in the **whole repo**, wherever you are |
| `git add -p` | Interactively choose **parts** of files (hunks) to stage |

#### ⚠️ Common mistakes

- **Edit after add:** staging records the file **as it was when you ran `git add`**. If you edit it again afterwards, `git status` shows it as both staged *and* modified. Run `git add` again to include the latest edits.
- **`git add .` grabs everything**, including files you didn't mean to commit (logs, secrets, `node_modules`). Check `git status` first, and use `.gitignore` ([Section 005](../005-Commits_In_Detail/README.md)).
- **Staged the wrong file?** Unstage it (the file isn't changed): `git restore --staged <file>` (or `git rm --cached <file>` before the very first commit).

### 🔗 References

- `git add` docs: <https://git-scm.com/docs/git-add>

### 🖼️ Screenshots

![Adding](007-Staging_Changes_With_Git_Add/Resources/001_git_add.png)
![git add file1 file2](007-Staging_Changes_With_Git_Add/Resources/002_git_add.png)
![git add .](007-Staging_Changes_With_Git_Add/Resources/003_git_add_all.png)

---

## 8. The Git Commit Command

> 📁 Folder: [008-The_Git_Commit_Command](008-The_Git_Commit_Command/)

### 📝 Notes

- `git commit` **commits the changes from the staging area**.
- Every commit needs a **commit message** that summarizes the changes in the snapshot.
- Plain `git commit` opens a **text editor** and asks for a message.
  - Windows users who followed the install video already set **VS Code** as the default editor in the Git Bash installer.
- The **`-m` flag** passes the message inline, so no editor opens.

```bash
git commit                       # Opens the editor for a commit message
git commit -m "my message"       # Commit with an inline message
git commit -a -m "my message"    # Stage all TRACKED modified files AND commit in one step
```

> 💡 `-a` only stages files Git already tracks. **New (untracked) files** still need `git add` first.

#### Reading the commit output

```text
$ git commit -m "Add cat and dog files"
[master (root-commit) 3b9e7d1] Add cat and dog files
 2 files changed, 1 insertion(+)
 create mode 100644 cat.txt
 create mode 100644 dog.txt
```

| Part | Meaning |
|---|---|
| `master` | The branch the commit was made on |
| `(root-commit)` | This is the **first** commit in the repo (it has no parent) |
| `3b9e7d1` | The start of the new commit's unique **hash** |
| `Add cat and dog files` | Your message |
| `2 files changed, 1 insertion(+)` | A summary of what changed |
| `create mode 100644 cat.txt` | A new file was added (`100644` = a normal file) |

```text
$ git status
On branch master
nothing to commit, working tree clean        ← everything is safely committed
```

#### Committing with the editor

```text
$ git commit
 ┌─ COMMIT_EDITMSG ───────────────────────────────────────────────┐
 │ Add cat and dog files                                          │ ← type your message here
 │ # Please enter the commit message for your changes. Lines      │
 │ # starting with '#' will be ignored, and an empty message      │ ← '#' lines are ignored
 │ # aborts the commit.                                           │
 │ # Changes to be committed:                                     │
 │ #       new file:   cat.txt                                    │
 └────────────────────────────────────────────────────────────────┘
   save the file and close the tab → the commit is made
```

- An **empty message cancels** the commit: `Aborting commit due to empty commit message.`
- Stuck in **Vim**? Press `Esc`, then type `:wq` and Enter to save and quit. See [Section 005](../005-Commits_In_Detail/README.md) to switch to VS Code.

#### What if nothing is staged?

```text
$ git commit -m "Update cat"
On branch master
Changes not staged for commit:
        modified:   cat.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

Nothing happens until you `git add` (or use `-a`).

### 🔗 References

- `git commit` docs: <https://git-scm.com/docs/git-commit>

### 🖼️ Screenshots

![Git Commit](008-The_Git_Commit_Command/Resources/001_git_commit.png)
![git commit opens editor](008-The_Git_Commit_Command/Resources/002_git_commit.png)
![git commit -m](008-The_Git_Commit_Command/Resources/003_git_commit.png)

---

## 9. The Git Log Command

> 📁 Folder: [009-The_Git_Log_Command](009-The_Git_Log_Command/)

### 📝 Notes

- `git log` shows the **commit history** of the repo. You'll use it whenever you need to check history.
- It shows the most recent commits first, each with its **commit hash, author, date and message**, plus where **HEAD** points.

```bash
git log            # Full commit history
git log --oneline  # Compact history: one line per commit (short hash + message)
```

#### Reading `git log`

```text
$ git log
commit 8f2c1a94d3b7e6f5a0c9d8e7b6a5f4e3d2c1b0a9 (HEAD -> master)   ← newest commit
Author: Your Name <you@example.com>                                 ← from git config
Date:   Tue Jan 5 09:14:02 2021 +0530

    Add sound effects to cat                                        ← commit message

commit 3b9e7d1a6c2f4e8b9d0a1c2e3f4a5b6c7d8e9f01                      ← older commit
Author: Your Name <you@example.com>
Date:   Mon Jan 4 10:21:43 2021 +0530

    Add cat and dog files
```

| Part | Meaning |
|---|---|
| `commit 8f2c1a9...` | The commit's full 40-character hash (its unique ID) |
| `(HEAD -> master)` | You're on `master`, and this is its latest commit |
| `Author` / `Date` | Who made the commit, and when |
| Indented text | The commit message |

```text
$ git log --oneline
8f2c1a9 (HEAD -> master) Add sound effects to cat
3b9e7d1 Add cat and dog files
```

- The short hash (first 7 characters) is enough to refer to a commit in other commands.
- If the history is long, `git log` opens a **pager**: use ↑/↓ or Space to scroll, and **`q` to quit**.

> 💡 Many more `git log` options (`--graph`, `-n 5`, `--stat`, `--author`...) are covered in [Section 005](../005-Commits_In_Detail/README.md#6-a-closer-look-at-the-git-log-command).

### 🔗 References

- `git log` docs: <https://git-scm.com/docs/git-log>

---

## 10. Committing Exercise

> 📁 Folder: [010-Committing_Exercise](010-Committing_Exercise/)

### 📝 Notes

Practice the full workflow: create a folder → `git init` → create files → `git add` → `git commit -m` → check with `git status` and `git log`.

#### Exercise checklist

- [ ] Make a new folder and `cd` into it. Confirm with `git status` that it's **not** a repo yet.
- [ ] Run `git init` and confirm the hidden `.git` folder exists (`ls -a`).
- [ ] Create two files and check that `git status` lists them as **untracked**.
- [ ] Stage **only one** file, check `git status`, then commit it with a message.
- [ ] Stage and commit the second file separately.
- [ ] Edit one file, check `git status` (**modified**), then stage and commit it.
- [ ] Run `git log` and `git log --oneline`. You should see **3 commits**, newest first.

### 🔗 References

- 🏋️ Exercise instructions: [Committing Basics Exercise (Notion)](https://plum-poppy-0ea.notion.site/Committing-Basics-Exercise-3dc1ef1873ce45e68cedd2265710d7d8)

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir shopping-list && cd shopping-list
git status                       # fatal: not a git repository  ✅ safe to init
git init                         # Initialized empty Git repository...
ls -a                            # .  ..  .git

echo "milk" > groceries.txt
echo "batteries" > hardware.txt
git status                       # 2 untracked files

git add groceries.txt            # stage only one file
git status                       # groceries.txt staged, hardware.txt untracked
git commit -m "Add groceries list"

git add hardware.txt
git commit -m "Add hardware list"

echo "eggs" >> groceries.txt     # modify a tracked file
git status                       # modified: groceries.txt (not staged)
git commit -am "Add eggs to groceries"   # -a stages tracked changes for you

git log --oneline
```

```text
c41e8b2 (HEAD -> master) Add eggs to groceries
7d93a10 Add hardware list
1f0b6e5 Add groceries list
```

```text
 The history you just built:

 1f0b6e5 ◀── 7d93a10 ◀── c41e8b2 ◀── HEAD -> master
 "Add groceries" "Add hardware" "Add eggs"
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git init` | Create a new repo in the current folder (once per project) |
| `git status` | Show untracked, modified and staged files |
| `git status -s` | Short status format |
| `ls -a` | Show hidden files, including `.git` |
| `git add <file>` | Stage a file |
| `git add <f1> <f2>` | Stage several files |
| `git add .` | Stage all changes in the current folder and below |
| `git add -A` | Stage all changes in the whole repo |
| `git restore --staged <file>` | Unstage a file (keep the changes) |
| `git commit` | Commit staged changes (opens the editor) |
| `git commit -m "msg"` | Commit with an inline message |
| `git commit -am "msg"` | Stage tracked changes and commit |
| `git log` | Full history (newest first; `q` to quit) |
| `git log --oneline` | One line per commit |
| `rm -rf .git` | Remove Git tracking from a folder (history lost!) |

---

## ✅ Key Takeaways

1. A **repository** = your project folder + a hidden **`.git`** folder holding the entire history.
2. `git init` once per project, at the **top-level folder**. **Never init inside another repo** (check with `git status` first).
3. Changes flow **working directory → (`git add`) → staging area → (`git commit`) → repository**.
4. The staging area lets you build **focused commits** from a messy set of changes.
5. **`git status` is your best friend.** It tells you what's untracked, modified and staged, and what to do next.
6. `git log` shows the history, **newest first**. Each commit has a unique **hash**, an author, a date and a message.

---

[⬅️ Previous Section](../003-Installation_And_Setup/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../005-Commits_In_Detail/README.md)
