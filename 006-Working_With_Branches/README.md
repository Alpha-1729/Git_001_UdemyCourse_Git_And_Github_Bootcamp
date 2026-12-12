# 🌿 006 - Working With Branches

[⬅️ Back to Course Home](../README.md)

What branches are, master vs main, HEAD, viewing, creating, switching, deleting and renaming branches, and how Git stores HEAD and branches internally.

> 🎯 **By the end of this section you'll be able to:** explain what a branch and HEAD really are, create and move between branches confidently, know what happens to uncommitted work when you switch, clean up old branches, and read the `.git` files that make it all work.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [Introducing Branches](#2-introducing-branches)
3. [The Master Branch (Or Is It Main?)](#3-the-master-branch-or-is-it-main)
4. [What On Earth Is HEAD?](#4-what-on-earth-is-head)
5. [Viewing All Branches With Git Branch](#5-viewing-all-branches-with-git-branch)
6. [Creating & Switching Branches](#6-creating--switching-branches)
7. [More Practice With Branching](#7-more-practice-with-branching)
8. [Another Option: Git Checkout Vs Git Switch](#8-another-option-git-checkout-vs-git-switch)
9. [Switching Branches With Unstaged Changes](#9-switching-branches-with-unstaged-changes)
10. [Deleting & Renaming Branches](#10-deleting--renaming-branches)
11. [How Git Stores HEAD & Branches](#11-how-git-stores-head--branches)
12. [Branching Exercise](#12-branching-exercise)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Branching](https://www.canva.com/design/DAEPOwX2Zzs/QZsec8RgUmTA5T5zSLkPgQ/view) *(link may no longer work)*
- 📄 Offline PDF: [005_Git_And_Github_Branching.pdf](../000-Resources/001-Resources/Resources/005_Git_And_Github_Branching.pdf)

---

## 2. Introducing Branches

> 📁 Folder: [002-Introducing_Branches](002-Introducing_Branches/)

### 📝 Notes

#### Commits form a chain

- Every commit has:
  - a unique **hash** (its ID, e.g. `236ff6`),
  - a **message** (e.g. `"fix typo"`),
  - a reference to its **parent** commit (the commit that came right before it).
- The **first commit has no parent**. Every later commit points **backwards** to the one before it, so history is a chain you can walk back through.

```text
987fac (parent: none) ◀── 236ff6 (parent: 987fac) ◀── 171615 (parent: 236ff6)
"remove x..."              "fix typo"                   "add banner"
```

> 💡 The arrows point **backwards** because a commit knows its parent, but a parent never knows its children.

#### The problem: many things happening at once

On a real project several pieces of work are in progress **at the same time**:

1. Two different **color-scheme variations** you're testing.
2. A **tricky bug** that needs code toggled on and off while you debug.
3. A teammate building a **new chat widget** (it may never ship).
4. A coworker improving **search-bar autocomplete**.
5. A developer doing an **experimental redesign** of the whole layout.

If everyone committed all of this onto one single line of history, unfinished and experimental work would get tangled together and break things for everyone.

#### The solution: branches

- **Branches** are an essential part of Git. Think of them as **alternative timelines** for a project.
- Each branch is a **separate context** where you can try new things or work on several ideas **in parallel**.
- ✅ **Changes on one branch do NOT affect other branches** unless you **merge** them (see [Section 007](../007-Merging_Branches/README.md)).
- When the work on a branch is finished and tested, you merge it back into the main line. If it fails, you just throw the branch away and nothing else is affected.

```text
              ┌── C ── D            (feature: chat-widget)
A ── B ───────┤
              └── E ── F ── G       (master)
```

> 💡 Branches in Git are **cheap and fast**. Creating one is instant because Git just writes a tiny pointer (see [Topic 11](#11-how-git-stores-head--branches)). It doesn't copy your files, so use branches freely.

### 🖼️ Screenshots

![Commits with parent references](002-Introducing_Branches/Resources/001_branching.png)
![Contexts](002-Introducing_Branches/Resources/002_branching.png)
![Branches](002-Introducing_Branches/Resources/003_branching.png)
![Branches and merge diagram](002-Introducing_Branches/Resources/004_branching.png)

---

## 3. The Master Branch (Or Is It Main?)

> 📁 Folder: [003-The_Master_Branch_Or_Is_It_Main](003-The_Master_Branch_Or_Is_It_Main/)

### 📝 Notes

- In Git, **you are always working on a branch**. Even before you create one yourself, your first commit goes onto the default branch, which is called **`master`** by default.
- **`master` has no special powers.** Git treats it exactly like any other branch. You can rename it, delete it (from another branch), or never use it.
- Many teams treat `master` as the **"source of truth"** or **"official branch"**: the stable, working version of the code. That's only a **convention**, not a rule. It doesn't have to hold the "master copy".

#### Master? Main?

- In **2020, GitHub renamed its default branch from `master` to `main`**. New GitHub repos start with `main`.
- **Git itself still defaults to `master`** when you run `git init` locally (newer versions show a hint suggesting you choose a name).
- They behave exactly the same. Only the name differs. You'll see both in tutorials and real projects.

```bash
# Make all NEW repos on your machine start with "main"
git config --global init.defaultBranch main

# Rename the branch in an EXISTING repo (while on it)
git branch -m master main
```

#### A common workflow

1. Start on `master` (stable code).
2. **Branch off** to add a new feature (e.g. `experimental`).
3. Make commits on the feature branch. `master` is untouched.
4. When the feature is done, **merge it back** into `master`.

```text
master:        A ── B ─────────────── M   ← merge commit brings the feature in
                     \               /
experimental:         C ── D ── E ──┘
```

- Multiple people work this way **at the same time**, each on their own branch (e.g. *Ethel's branch*, *Fitz's branch*), and merge into `master` when ready.

### 🖼️ Screenshots

![The Master Branch](003-The_Master_Branch_Or_Is_It_Main/Resources/001_branch.png)
![Master is just a branch](003-The_Master_Branch_Or_Is_It_Main/Resources/002_branch.png)
![Master? Main?](003-The_Master_Branch_Or_Is_It_Main/Resources/003_branch.png)
![Branching: master and experimental](003-The_Master_Branch_Or_Is_It_Main/Resources/004_branch.png)
![A Common Workflow](003-The_Master_Branch_Or_Is_It_Main/Resources/005_branch.png)
![Multiple developer branches](003-The_Master_Branch_Or_Is_It_Main/Resources/006_branch.png)

---

## 4. What On Earth Is HEAD?

> 📁 Folder: [004-What_On_Earth_Is_Head](004-What_On_Earth_Is_Head/)

### 📝 Notes

- In `git log` you'll see something like this on the newest commit:

```text
commit c1e1cb2ff2134754b44aa6f857ad61cda7111e24 (HEAD -> master)
Author: Your Name <you@example.com>
Date:   Mon Jan 4 10:21:43 2021 -0800

    add banner
```

- **`HEAD -> master`** means: *"HEAD is pointing at the `master` branch, and `master` is pointing at this commit."*

#### What is HEAD?

- **HEAD is a pointer to your current "location"** in the repository: *"where am I right now?"*
- Normally **HEAD points to a branch** (not directly to a commit). The branch then points to its latest commit.
- So there are **two levels of pointers**:

```text
HEAD ──▶ master ──▶ c1e1cb2 (latest commit on master)
```

- **When you commit**, the branch HEAD points to **moves forward** to the new commit, and HEAD comes along because it points at the branch.
- **When you switch branches**, HEAD is re-pointed to the other branch, and your working files change to match that branch's latest commit.

#### Analogy: bookmarks 📖

- Each **branch** is a bookmark sitting at some page (commit).
- **HEAD** is *the bookmark you're currently reading from*.
- Switching branches = picking up a different bookmark and flipping to its page.

#### Example: HEAD moving between branches

```text
1) On master:                         2) After switching to DarkMode and committing twice:

HEAD → master                                    master            HEAD → DarkMode
         │                                         │                        │
         ▼                                         ▼                        ▼
987fac ── 236ff                        987fac ── 236ff ──┬── 92faa ──── 232fa
                                                         (DarkMode commits)
```

- `master` stayed at `236ff`. Only `DarkMode` moved forward, because HEAD was pointing at `DarkMode` when you committed.

> ℹ️ HEAD can also point **directly at a commit** instead of a branch. That's called **detached HEAD**, covered in [Section 010](../010-Undoing_Changes_And_Time_Traveling/README.md).

### 🖼️ Screenshots

![HEAD -> master](004-What_On_Earth_Is_Head/Resources/001_head.png)
![git log with HEAD -> master](004-What_On_Earth_Is_Head/Resources/002_head.png)
![HEAD definition](004-What_On_Earth_Is_Head/Resources/003_head.png)
![HEAD on Ethel's branch](004-What_On_Earth_Is_Head/Resources/004_head.png)
![2nd commit on new branch](004-What_On_Earth_Is_Head/Resources/005_head.png)

---

## 5. Viewing All Branches With Git Branch

> 📁 Folder: [005-Viewing_All_Branches_With_Git_Branch](005-Viewing_All_Branches_With_Git_Branch/)

### 📝 Notes

- **`git branch`** lists your existing **local** branches.
- The **`*`** (often shown in green) marks the branch you're currently on, i.e. where HEAD points.

```text
$ git branch
  bugfix
  dark-mode
* master
```

- **`git branch -v`** also shows the **latest commit** (short hash + message) on each branch:

```text
$ git branch -v
  bugfix     236ff6a fix typo
  dark-mode  232fa91 add dark background
* master     c1e1cb2 add banner
```

| Command | Shows |
|---|---|
| `git branch` | Local branches, `*` = current |
| `git branch -v` | Local branches + latest commit on each |
| `git branch -a` | Local **and** remote-tracking branches (after GitHub, see [Section 012](../012-Fetching_And_Pulling/README.md)) |
| `git log --oneline --graph --all` | A visual graph of **all** branches and where they split |

> 💡 If `git branch` prints nothing in a brand-new repo, that's normal. A branch only really exists once it has at least one commit.

### 🔗 References

- `git branch` docs: <https://git-scm.com/docs/git-branch>

### 🖼️ Screenshots

![Viewing Branches](005-Viewing_All_Branches_With_Git_Branch/Resources/001_branch.png)

---

## 6. Creating & Switching Branches

> 📁 Folder: [006-Creating_And_Switching_Branches](006-Creating_And_Switching_Branches/)

### 📝 Notes

#### Creating a branch: `git branch <branch-name>`

- Creates a new branch that starts at the **current HEAD commit**: wherever you are now.
- ⚠️ It **only creates** the branch. It does **not** switch to it. HEAD stays on the branch you were already on.
- The new branch and the old one point to the **same commit** until you make new commits.

#### Switching branches: `git switch <branch-name>`

- Moves **HEAD** to the given branch.
- Updates the files in your **working directory** to match that branch's latest commit. Files can appear, disappear or change content.

```bash
git branch bugfix    # Create "bugfix" (still on master)
git switch bugfix    # Move HEAD to "bugfix"
git switch master    # Go back to master
git switch -         # Shortcut: switch to the PREVIOUS branch (like "cd -")
```

#### What happens step by step

```text
1) Start:                       2) git branch bugfix:            3) git switch bugfix:
HEAD → master → 236ff           HEAD → master → 236ff            master → 236ff
                                       bugfix → 236ff            HEAD → bugfix → 236ff

4) Commit on bugfix:
master → 236ff
HEAD → bugfix → 9a1b2   (bugfix moved forward; master did not)
```

#### Branching from somewhere else

```bash
git branch hotfix <commit-hash>   # Start a branch at an older commit
git branch feature-b feature-a    # Start a branch at the tip of another branch
```

#### Branch naming tips

- **No spaces.** Use hyphens or slashes: `dark-mode`, `feature/login`, `bugfix/header-typo`.
- Make names **descriptive and short**, so the name says what the work is.
- Names are case-sensitive, so stick to lowercase to avoid confusion (especially on Windows/macOS).

#### ⚠️ Common mistakes

- **Committing on the wrong branch:** you ran `git branch new-feature` but forgot to switch, so your commits landed on `master`. Always check `git status` or `git branch` before committing.
- **Switching to a branch that doesn't exist:**

```text
$ git switch logn
fatal: invalid reference: logn
```

  Use `git switch -c logn` if you meant to create it.

### 🔗 References

- `git switch` docs: <https://git-scm.com/docs/git-switch>

### 🖼️ Screenshots

![Creating Branches](006-Creating_And_Switching_Branches/Resources/001_create_branch.png)
![git branch bugfix](006-Creating_And_Switching_Branches/Resources/002_create_branch.png)
![Switching Branches](006-Creating_And_Switching_Branches/Resources/004_switch_branch.png)
![git switch bugfix](006-Creating_And_Switching_Branches/Resources/005_switch_branch.png)

---

## 7. More Practice With Branching

> 📁 Folder: [007-More_Practice_With_Branching](007-More_Practice_With_Branching/)

### 📝 Notes

- Create several branches, make commits on each, and switch between them. Watch the **files in your working directory change** to match each branch. Files added on one branch disappear when you switch to a branch that doesn't have them, and come back when you switch back.
- Use `git log --oneline` on each branch: every branch shows **its own history**, and they share the commits that came before they split.

#### Shortcut: stage and commit in one step

```bash
git commit -a -m "message"     # Same as: git commit -am "message"
```

- `-a` automatically stages **all modified and deleted tracked files** before committing.
- ⚠️ It does **not** include **new (untracked) files**. Those still need `git add <file>` first.

| Situation | Command |
|---|---|
| Edited files Git already tracks | `git commit -am "msg"` ✅ |
| Created a brand-new file | `git add <file>` then `git commit -m "msg"` |
| Want to commit only some changed files | `git add <those files>` then `git commit -m "msg"` |

#### Example practice run

```bash
git switch -c oldies
echo "Twist and Shout" >> playlist.txt
git commit -am "add oldies song"

git switch -c 80s master        # Branch from master, not from oldies
echo "Take On Me" >> playlist.txt
git commit -am "add 80s song"

git log --oneline --graph --all # See both branches splitting off master
```

---

## 8. Another Option: Git Checkout Vs Git Switch

> 📁 Folder: [008-Another_Option_Git_Checkout_Vs_Git_Switch](008-Another_Option_Git_Checkout_Vs_Git_Switch/)

### 📝 Notes

- Historically, **`git checkout <branch-name>`** was *the* way to switch branches. **It still works**, and you'll see it in most older tutorials, Stack Overflow answers and scripts.
- The problem: `checkout` does **many unrelated jobs** (switching branches, checking out old commits, restoring files), which confused beginners.
- So **Git 2.23 (2019)** added two focused commands:
  - **`git switch`** for switching branches.
  - **`git restore`** for restoring files (see [Section 010](../010-Undoing_Changes_And_Time_Traveling/README.md)).

#### Create AND switch in one step

```bash
git switch -c <new-branch-name>     # Modern: -c = "create"
git checkout -b <new-branch-name>   # Older equivalent: -b = "branch"

git checkout <branch-name>          # Switch to an existing branch (older way)
git switch <branch-name>            # Switch to an existing branch (modern way)
```

| Task | Older command | Modern command |
|---|---|---|
| Switch to a branch | `git checkout dark-mode` | `git switch dark-mode` |
| Create + switch | `git checkout -b dark-mode` | `git switch -c dark-mode` |
| Go to previous branch | `git checkout -` | `git switch -` |
| Discard changes to a file | `git checkout -- file.txt` | `git restore file.txt` |

| Aspect | `git checkout` | `git switch` |
|---|---|---|
| Purpose | Multi-functional (branches, commits, files) | Dedicated to branch switching |
| Introduced | Early Git versions | Git **2.23** |
| Simplicity | Can be complex for new users | More straightforward for branch tasks |
| File operations | Can check out files or commits | Does not support file operations |

> 💡 **Recommendation:** use `switch` (and `restore`) in your own work, since they're clearer and harder to misuse. Still learn to **read** `checkout`, because it's everywhere.

### 🔗 References

- `git checkout` docs: <https://git-scm.com/docs/git-checkout>

### 🖼️ Screenshots

![Another way of switching](008-Another_Option_Git_Checkout_Vs_Git_Switch/Resources/001_git_checkout.png)
![git switch -c](008-Another_Option_Git_Checkout_Vs_Git_Switch/Resources/002_git_switch.png)
![checkout vs switch comparison](008-Another_Option_Git_Checkout_Vs_Git_Switch/Resources/003_comparison.png)

---

## 9. Switching Branches With Unstaged Changes

> 📁 Folder: [009-Switching_Branches_With_Unstaged_Changes](009-Switching_Branches_With_Unstaged_Changes/)

### 📝 Notes

Uncommitted changes (staged or not) **don't belong to any branch yet**. They live in your working directory and staging area. So what happens when you switch with work in progress?

#### Case 1: a new (untracked) file ➜ it comes with you

- You create `notes.txt` on `bugfix` but don't commit it.
- `git switch master` works fine, and **`notes.txt` is still there** on `master`.
- Git doesn't track it yet, so it just leaves it alone in your folder.

#### Case 2: a modified file that's the same on both branches ➜ it comes with you

- You edit `app.js`, and `app.js` is **identical** on both branches.
- Git can switch safely and **carries your edit over** to the other branch.

#### Case 3: a modified file that's different on the target branch ➜ Git blocks you

- You edit `app.js`, but the target branch has a **different version** of `app.js`. Switching would overwrite your work, so Git refuses:

```text
$ git switch master
error: Your local changes to the following files would be overwritten by checkout:
        app.js
Please commit your changes or stash them before you switch branches.
Aborting
```

#### How to fix it

| Option | Command | When to use it |
|---|---|---|
| **Commit** the work | `git commit -am "WIP: half-done header"` | The work belongs on this branch |
| **Stash** the work | `git stash` → switch → later `git stash pop` | You want to set it aside temporarily (see [Section 009](../009-Ins_And_Outs_Of_Stashing/README.md)) |
| **Discard** the work | `git restore app.js` | You don't need the changes ⚠️ (they're gone) |

> ⚠️ Cases 1 and 2 surprise beginners: you switch branches and your uncommitted change is still there. That's expected. Commit or stash first if you want each branch to stay clean.
>
> 💡 Always run **`git status`** before switching. It tells you exactly what's uncommitted.

---

## 10. Deleting & Renaming Branches

> 📁 Folder: [010-Deleting_And_Renaming_Branches](010-Deleting_And_Renaming_Branches/)

### 📝 Notes

#### Deleting branches

- You **can't delete the branch you're currently on**. Switch to a different branch first.

```text
$ git branch -d bugfix          # while on bugfix
error: Cannot delete branch 'bugfix' checked out at '/path/to/repo'
```

- **`-d` (safe delete):** only deletes the branch if it's **fully merged**, i.e. its commits are already part of another branch, so nothing would be lost.
- **`-D` (force delete):** deletes the branch **even if it isn't merged**. Its unmerged commits become unreachable. ⚠️ Use only when you're sure you don't need that work.

```text
$ git branch -d experiment
error: The branch 'experiment' is not fully merged.
If you are sure you want to delete it, run 'git branch -D experiment'.
```

```bash
git switch master
git branch -d <branch-name>                 # Delete a fully merged branch (safe)
git branch -D <branch-name>                 # Force-delete an unmerged branch
git branch --delete --force <branch-name>   # Same as -D, spelled out
```

> 💡 Deleted a branch by mistake? Its commits still exist for a while. Find the hash with `git reflog` and recreate it: `git branch <name> <hash>` (see [Section 019](../019-Reflog_Retrieving_Lost_Work/README.md)).

#### Renaming branches

- **`git branch -m <new-name>`** renames the **current** branch, so you must be **on** it first (`-m` = "move").
- You can also rename any branch from anywhere by giving both names.

```bash
# Rename the branch you're on
git switch <old-branch-name>
git branch -m <new-branch-name>

# Rename another branch without switching
git branch -m <old-branch-name> <new-branch-name>
```

| Command | Effect |
|---|---|
| `git branch -d name` | Delete if merged |
| `git branch -D name` | Delete even if not merged |
| `git branch -m new` | Rename current branch |
| `git branch -m old new` | Rename a specific branch |

> ℹ️ These commands affect **local** branches only. Deleting or renaming a branch **on GitHub** is covered in the GitHub sections (e.g. `git push origin --delete <branch>`).

---

## 11. How Git Stores HEAD & Branches

> 📁 Folder: [011-How_Git_Stores_Head_And_Branches](011-How_Git_Stores_Head_And_Branches/)

### 📝 Notes

Branches and HEAD aren't magic. They're **tiny text files** inside the hidden `.git` folder.

#### `.git/HEAD`: which branch am I on?

- Contains a reference to the **current branch**, pointing at a file inside `.git/refs/heads/`:

```text
$ cat .git/HEAD
ref: refs/heads/master
```

- After `git switch bugfix` it changes to `ref: refs/heads/bugfix`. **Switching branches is basically rewriting this one line** (plus updating your working files).

#### `.git/refs/heads/<branch-name>`: where does this branch point?

- **One file per local branch.** Each contains just the **40-character SHA-1 hash** of that branch's latest commit:

```text
$ ls .git/refs/heads
bugfix  dark-mode  master

$ cat .git/refs/heads/master
c1e1cb2ff2134754b44aa6f857ad61cda7111e24
```

- When you commit on `master`, Git simply **overwrites this file** with the new commit's hash. That's what "the branch moves forward" means.
- A branch named with a slash, like `feature/login`, is stored as a **sub-folder**: `.git/refs/heads/feature/login`.

#### Putting it together

```text
.git/HEAD                      →  "ref: refs/heads/master"
.git/refs/heads/master         →  "c1e1cb2..."   ← the commit you're on
.git/refs/heads/bugfix         →  "236ff6a..."
```

- **Creating a branch** = writing one new ~41-byte file. That's why branches are **so cheap and instant** in Git.
- **Deleting a branch** = deleting that file. The commits themselves stay in `.git/objects` (until Git eventually cleans up unreachable ones).

> ℹ️ In older or larger repos some refs may be packed into a single file, **`.git/packed-refs`**, instead of individual files. It's the same information in a different place.
>
> ⚠️ Look, but don't edit these files by hand. Use Git commands instead.

---

## 12. Branching Exercise

> 📁 Folder: [012-Branching_Exercise](012-Branching_Exercise/)

### 📝 Notes

Practice creating branches, switching, committing on different branches, and checking `git log` / `git branch`. A good checklist:

- [ ] Create a new repo with `git init` and make a first commit on `master`.
- [ ] Create two branches from `master` and switch between them.
- [ ] Make different commits on each branch and watch the files change when you switch.
- [ ] Use `git branch -v` and `git log --oneline --graph --all` to see where each branch points.
- [ ] Try switching with an uncommitted change and see when Git allows it and when it blocks you.
- [ ] Rename one branch and delete another (try both `-d` and `-D`).

### 🔗 References

- 🏋️ Exercise instructions: [Branching Exercise (Notion)](https://plum-poppy-0ea.notion.site/Branching-Exercise-b5460c881d56400cb046357d9a430bf8)

---

## 🧪 Full Hands-On Walkthrough

Run this in an empty folder to see everything from this section in action:

```bash
mkdir branch-demo && cd branch-demo
git init
echo "Home page" > index.html
git add index.html
git commit -m "initial commit"            # first commit on master

git branch                                # * master
git switch -c dark-mode                   # create + switch
echo "body { background: black; }" > style.css
git add style.css
git commit -m "add dark background"

git switch master                         # style.css disappears from the folder
ls                                        # index.html only
git switch dark-mode                      # style.css is back
ls                                        # index.html  style.css

git switch master
git switch -c bugfix
echo "Home page (fixed typo)" > index.html
git commit -am "fix typo on home page"

git branch -v                             # see each branch's latest commit
git log --oneline --graph --all           # visualize the split

cat .git/HEAD                             # ref: refs/heads/bugfix
cat .git/refs/heads/dark-mode             # dark-mode's commit hash

git switch master
git branch -m bugfix hotfix               # rename bugfix → hotfix
git branch -D dark-mode                   # force delete (not merged)
git branch                                # hotfix, * master
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git branch` | List local branches (`*` = current) |
| `git branch -v` | List branches with their latest commit |
| `git branch -a` | List local + remote-tracking branches |
| `git branch <name>` | Create a branch at HEAD (don't switch) |
| `git branch <name> <commit>` | Create a branch at a specific commit |
| `git switch <name>` | Switch to a branch |
| `git switch -c <name>` | Create and switch |
| `git switch -` | Switch to the previous branch |
| `git checkout <name>` | Switch (older syntax) |
| `git checkout -b <name>` | Create and switch (older syntax) |
| `git commit -am "msg"` | Stage tracked changes and commit |
| `git branch -d <name>` | Delete a merged branch |
| `git branch -D <name>` | Force-delete an unmerged branch |
| `git branch -m <new>` | Rename the current branch |
| `git branch -m <old> <new>` | Rename a specific branch |
| `git log --oneline --graph --all` | Visualize all branches |
| `cat .git/HEAD` | See which branch HEAD points to |
| `cat .git/refs/heads/<name>` | See the commit a branch points to |

---

## ✅ Key Takeaways

1. A **branch** is just a **movable pointer to a commit**. Creating one is instant and cheap.
2. **HEAD** points to the branch you're on. Committing moves **that** branch forward, and nothing else.
3. `master` / `main` are **ordinary branches**. Being the "official" one is a team convention.
4. `git branch <name>` **creates**; `git switch <name>` **moves**; `git switch -c <name>` does **both**.
5. Uncommitted work isn't on any branch. It may follow you when you switch, or Git may block you. **Commit or stash first.**
6. `-d` deletes safely (merged only), `-D` forces. You can't delete the branch you're on.
7. Under the hood: `.git/HEAD` holds the current branch name, and `.git/refs/heads/<branch>` holds a commit hash.

---

[⬅️ Previous Section](../005-Commits_In_Detail/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../007-Merging_Branches/README.md)
