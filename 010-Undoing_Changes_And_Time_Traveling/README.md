# ⏪ 010 - Undoing Changes & Time Traveling

[⬅️ Back to Course Home](../README.md)

Visiting old commits (detached HEAD), referencing commits relative to HEAD, discarding and unstaging changes with `checkout` and `restore`, and undoing commits with `reset` and `revert`.

> 🎯 **By the end of this section you'll be able to:** travel to any old commit and come back safely, explain "detached HEAD", refer to commits as `HEAD~1`, `HEAD~2`..., throw away unwanted edits, unstage files, remove commits with `git reset` (soft / mixed / hard), and undo shared commits safely with `git revert`.
>
> 🧭 Not sure which undo command you need? Jump to the **[Undo Decision Guide](#-undo-decision-guide)**.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [Checking Out Old Commits](#2-checking-out-old-commits)
3. [Re-Attaching Our Detached HEAD!](#3-re-attaching-our-detached-head)
4. [Referencing Commits Relative To HEAD](#4-referencing-commits-relative-to-head)
5. [Discarding Changes With Git Checkout](#5-discarding-changes-with-git-checkout)
6. [Un-Modifying With Git Restore](#6-un-modifying-with-git-restore)
7. [Un-Staging Changes With Git Restore](#7-un-staging-changes-with-git-restore)
8. [Undoing Commits With Git Reset](#8-undoing-commits-with-git-reset)
9. [Reverting Commits With Git Revert](#9-reverting-commits-with-git-revert)
10. [Undoing Changes Exercise](#10-undoing-changes-exercise)

Extras: [🧭 Undo Decision Guide](#-undo-decision-guide) · [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Undoing Stuff](https://www.canva.com/design/DAEPZZHOafo/9A9-EiaOr5ODgIyT_GBpYw/view) *(link may no longer work)*
- 📄 Offline PDF: [009_Git_And_Github_UndoingStuff.pdf](../000-Resources/001-Resources/Resources/009_Git_And_Github_UndoingStuff.pdf)

---

## 2. Checking Out Old Commits

> 📁 Folder: [002-Checking_Out_Old_Commits](002-Checking_Out_Old_Commits/)

### 📝 Notes

- **`git checkout` is like a Git Swiss Army knife.** Many developers think it's overloaded, which led to the addition of **`git switch`** and **`git restore`**.
- With `checkout` you can create branches, switch branches, restore files, and undo history.
- **View a previous commit** with `git checkout <commit-hash>`. Get hashes from `git log`; the **first 7 characters** are enough.

```bash
git log --oneline
git checkout d8194d6
```

- Git then prints a message. **Don't panic:**
  > *You are in 'detached HEAD' state. You can look around, make experimental changes and commit them, and you can discard any commits you make in this state without impacting any branches by switching back to a branch.*

**How HEAD normally works:**

- **HEAD is a pointer to the current branch reference.**
- **The branch reference is a pointer to the last commit** made on that branch.
- When you make a new commit, the **branch reference moves** to the new commit. **HEAD stays the same**, because it points at the branch, not at a commit.
- When you **switch branches**, HEAD is updated to point at that branch reference (e.g. `git switch bugfix` → `HEAD → bugfix`).
- 🔑 So HEAD usually refers to a **branch**, NOT a specific commit.

**Detached HEAD:**

- When you check out a particular commit, **HEAD points at that commit** instead of a branch pointer.

```text
          HEAD                Master
            │                   │
            ▼                   ▼
987fac ── d8194d6 ─────────── 171615
              ⚠️ DETACHED HEAD!
```

- **Your options in detached HEAD:**
  1. **Stay** to examine the old commit: poke around, view the files, etc.
  2. **Leave** and go back to wherever you were before (**reattach HEAD**).
  3. **Create a new branch** and switch to it. You can now make and save changes, since HEAD is no longer detached.

#### Attached vs detached, side by side

```text
  NORMAL (attached)                          DETACHED
  ─────────────────                          ────────
  HEAD                                       HEAD
   │                                          │
   ▼                                          │
  master                                      │         master
   │                                          │           │
   ▼                                          ▼           ▼
  987fac ── d8194d6 ── 171615                987fac ── d8194d6 ── 171615

  HEAD → branch → commit                     HEAD → commit (no branch in between)
```

#### The full message you'll see

```text
$ git checkout d8194d6
Note: switching to 'd8194d6'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at d8194d6 Add chickens
```

- Your files now look **exactly** as they did in that commit. Open them, run the app, look around. Nothing is broken.
- Git Bash shows the state in the prompt: `((d8194d6...))` instead of `(master)`.
- With the newer command, it's `git switch --detach d8194d6`. Plain `git switch d8194d6` refuses, because `switch` expects a branch.

#### ⚠️ What happens to commits made while detached?

```text
  987fac ── d8194d6 ── 171615   ← master
                 \
                  a7b8c9d       ← HEAD (a commit made while detached; NO branch points here)
```

If you switch away without creating a branch, Git warns you that this commit is being left behind:

```text
$ git switch master
Warning: you are leaving 1 commit behind, not connected to
any of your branches:

  a7b8c9d Experiment

If you want to keep it by creating a new branch, this may be a good time
to do so with:

 git branch <new-branch-name> a7b8c9d

Switched to branch 'master'
```

### 🖼️ Screenshots

![Checkout: Git Swiss Army knife](002-Checking_Out_Old_Commits/Resources/001_old_commit.png)
![git checkout <commit-hash>](002-Checking_Out_Old_Commits/Resources/002_old_commit.png)
![Detached HEAD message](002-Checking_Out_Old_Commits/Resources/003_old_commit.png)
![HEAD usually points to a branch reference](002-Checking_Out_Old_Commits/Resources/004_old_commit.png)
![How it works](002-Checking_Out_Old_Commits/Resources/005_old_commit.png)
![New commit moves the branch reference](002-Checking_Out_Old_Commits/Resources/006_old_commit.png)
![HEAD still points to master](002-Checking_Out_Old_Commits/Resources/007_old_commit.png)
![HEAD pointing to master](002-Checking_Out_Old_Commits/Resources/008_old_commit.png)
![git switch bugfix moves HEAD](002-Checking_Out_Old_Commits/Resources/009_old_commit.png)
![HEAD usually refers to a branch, not a commit](002-Checking_Out_Old_Commits/Resources/010_old_commit.png)
![Checking out a commit detaches HEAD](002-Checking_Out_Old_Commits/Resources/011_old_commit.png)
![Detached HEAD options](002-Checking_Out_Old_Commits/Resources/012_old_commit.png)

---

## 3. Re-Attaching Our Detached HEAD!

> 📁 Folder: [003-Reattaching_Detached_Head](003-Reattaching_Detached_Head/)

### 📝 Notes

- In detached HEAD, **`.git/HEAD` contains a commit hash** instead of `ref: refs/heads/<branch>`.
- To **reattach HEAD**, switch back to a branch:

```bash
git switch master      # Go back to a specific branch
git switch -           # Go back to the previous branch
git checkout -         # Same, with checkout
```

- To **keep work** made in detached HEAD, create a branch right there:

```bash
git switch -c new-branch    # HEAD is now attached to new-branch
```

#### See it in the `.git/HEAD` file

```text
$ cat .git/HEAD                      ← attached
ref: refs/heads/master

$ git checkout d8194d6
$ cat .git/HEAD                      ← detached: a raw commit hash
d8194d6a3b1c2e4f5a6b7c8d9e0f1a2b3c4d5e6f

$ git switch -
$ cat .git/HEAD                      ← attached again
ref: refs/heads/master
```

#### Choosing your way out

```text
                         ┌── just looking? ──────────────────▶ git switch master   (or git switch -)
  DETACHED HEAD at  ─────┤
  an old commit          ├── made commits and want to keep them? ─▶ git switch -c experiment
                         │
                         └── already left and lost them? ─────▶ git reflog (Section 019)
```

### 🖼️ Screenshots

![Detached HEAD options](003-Reattaching_Detached_Head/Resources/001_detached_head.png)

---

## 4. Referencing Commits Relative To HEAD

> 📁 Folder: [004-Referencing_Commits_Relative_To_HEAD](004-Referencing_Commits_Relative_To_Head/)

### 📝 Notes

- `git checkout` supports a slightly odd syntax for referencing commits **relative to a particular commit**:
  - `HEAD~1` → the commit **before** HEAD (parent)
  - `HEAD~2` → **2 commits** before HEAD (grandparent)
  - `HEAD~3`, and so on.
- Not essential, but it looks weird if you've never seen it.

```bash
git checkout HEAD~1
git checkout HEAD~2
```

```text
HEAD~3      HEAD~2      HEAD~1      HEAD → Master
987fac ──── d8194d6 ─── 171615 ──── f9e321
```

#### It works anywhere Git expects a commit

| Example | Meaning |
|---|---|
| `git show HEAD~2` | Show the commit two steps back |
| `git diff HEAD~1 HEAD` | What the last commit changed ([Section 008](../008-Comparing_Changes_With_Git_Diff/README.md)) |
| `git restore --source HEAD~1 app.js` | Get `app.js` back as it was one commit ago |
| `git reset HEAD~1` | Remove the last commit ([Topic 8](#8-undoing-commits-with-git-reset)) |
| `master~3` / `bugfix~1` | Relative to a **branch** instead of HEAD |
| `d8194d6~1` | Relative to a **hash** |

#### Bonus: `~` vs `^`

| Syntax | Meaning |
|---|---|
| `HEAD~1` = `HEAD^` | The parent |
| `HEAD~2` = `HEAD^^` | The grandparent |
| `HEAD^2` | The **second parent** of a merge commit (the branch that was merged in) |

> 💡 Stick to `~`. In Windows `cmd`, `^` is a special character and needs quotes (`"HEAD^"`), while `~` works everywhere.

### 🖼️ Screenshots

![HEAD~1 syntax](004-Referencing_Commits_Relative_To_Head/Resources/001_git_head.png)
![HEAD~1, HEAD~2, HEAD~3](004-Referencing_Commits_Relative_To_Head/Resources/002_git_head.png)

---

## 5. Discarding Changes With Git Checkout

> 📁 Folder: [005-Discarding_Changes_With_Git_Checkout](005-Discarding_Changes_With_Git_Checkout/)

### 📝 Notes

- Suppose you changed a file but don't want to keep the changes. To revert the file to how it looked at the **last commit**:

```bash
git checkout HEAD <file>        # Discard changes in that file (back to HEAD)
git checkout HEAD dog.txt
git checkout HEAD .             # All files

# Shorter: use -- instead of HEAD
git checkout -- <file>
git checkout -- dog.txt cat.txt
git checkout -- .

# Modern alternative
git restore .
```

> ⚠️ Discarded changes are **gone**. They were never committed, so Git can't bring them back.

#### Example session

```text
$ echo "oops, wrong text" >> dog.txt
$ git status -s
 M dog.txt                                 ← modified

$ git checkout -- dog.txt
Updated 1 path from the index

$ git status
On branch master
nothing to commit, working tree clean      ← dog.txt is back to the committed version
```

#### Why the `--`?

`--` means "**what follows are file names**". Without it, Git could confuse a file with a branch: if you had a branch named `dog`, `git checkout dog` would **switch branches** instead of restoring a file named `dog`.

#### `HEAD <file>` vs `-- <file>`: a small difference

| Command | Restores the file from... | If you had staged a change... |
|---|---|---|
| `git checkout HEAD <file>` | The **last commit** | The staged change is discarded too |
| `git checkout -- <file>` | The **staging area** | The staged version is kept; only the unstaged edits are discarded |

If nothing is staged, both give the same result.

### 🖼️ Screenshots

![Discarding changes: git checkout HEAD <file>](005-Discarding_Changes_With_Git_Checkout/Resources/001_discard_changes.png)
![Another option: git checkout -- <file>](005-Discarding_Changes_With_Git_Checkout/Resources/002_discard_changes.png)

---

## 6. Un-Modifying With Git Restore

> 📁 Folder: [006-Unmodifying_With_Git_Restore](006-Unmodifying_With_Git_Restore/)

### 📝 Notes

- **`git restore`** is a newer Git command that helps with undoing operations. Most older tutorials and books don't mention it, but it's worth knowing.
- `git checkout` does a million different things, which confuses many users. **`git restore`** was introduced alongside **`git switch`** as alternatives to some uses of `checkout`.
- **Unmodifying files:** you changed a file since your last commit, saved it, and now **definitely don't want** those changes. Restore the file to its contents in HEAD:

```bash
git restore <file-name>
```

> ⚠️ **NOTE:** this is not "undoable". Uncommitted changes in the file will be lost!

- `git restore <file-name>` uses **HEAD as the default source**. Change that with **`--source`**:

```bash
git restore --source HEAD~1 home.html   # Restore home.html as it was in the commit before HEAD
git restore --source HEAD~2 cat.txt
git restore --source <commit-hash> app.js
```

> 🔎 **More precisely:** for the working directory, `git restore <file>` takes the version from the **staging area**, which is the same as HEAD unless you've staged changes to that file. To go all the way back to the last commit even if you staged something, run `git restore --staged --worktree <file>` (or unstage first with `git restore --staged <file>`).

#### Getting an old version of a file back

```text
$ git restore --source HEAD~1 home.html
$ git status -s
 M home.html          ← the OLD version is now in your working directory as a normal change

$ git commit -am "Bring back the previous home page"    ← commit it to make it permanent
```

The history is untouched: you just copied an old version of **one file** into your working directory.

#### `checkout` → `switch` / `restore`: old vs new commands

| Old way (`checkout`) | New way | Does |
|---|---|---|
| `git checkout <branch>` | `git switch <branch>` | Switch branches |
| `git checkout -b <new>` | `git switch -c <new>` | Create a branch and switch to it |
| `git checkout <hash>` | `git switch --detach <hash>` | Visit an old commit |
| `git checkout -- <file>` | `git restore <file>` | Discard unstaged changes |
| `git checkout <hash> -- <file>` | `git restore --source <hash> <file>` | Get an old version of a file |
| `git reset HEAD <file>` | `git restore --staged <file>` | Unstage a file |

### 🔗 References

- `git restore` docs: <https://git-scm.com/docs/git-restore>

### 🖼️ Screenshots

![Restore](006-Unmodifying_With_Git_Restore/Resources/001_restore.png)
![Unmodifying files with restore](006-Unmodifying_With_Git_Restore/Resources/002_restore.png)
![git restore --source](006-Unmodifying_With_Git_Restore/Resources/003_restore.png)

---

## 7. Un-Staging Changes With Git Restore

> 📁 Folder: [007-Unstaging_Changes_With_Git_Restore](007-Unstaging_Changes_With_Git_Restore/)

### 📝 Notes

- If you accidentally added a file to the staging area with `git add` and don't want it in the next commit, use `git restore --staged` to **remove it from staging**. The changes stay in your working directory.

```bash
git restore --staged <file-name>
git restore --staged app.js
```

- **Feeling confused? `git status` reminds you what to use:**

```text
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   cat2.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   cat2.txt
```

#### What unstaging does

```text
  WORKING DIRECTORY   ◀──── git restore --staged secrets.txt ────   STAGING AREA
  (your edits are                                                   (the file is no longer
   still here, safe)                                                 part of the next commit)
```

#### Example session

```text
$ git add .
$ git status -s
M  app.js
A  secrets.txt               ← oops, this should NOT be committed!

$ git restore --staged secrets.txt
$ git status -s
M  app.js
?? secrets.txt               ← back to untracked; the file itself is untouched

$ echo "secrets.txt" >> .gitignore      ← and make sure it never gets added again
```

#### The `restore` family

| Command | Working directory | Staging area |
|---|---|---|
| `git restore <file>` | ↩️ edits discarded | unchanged |
| `git restore --staged <file>` | unchanged (edits kept) | ↩️ unstaged |
| `git restore --staged --worktree <file>` | ↩️ discarded | ↩️ unstaged |

> 💡 Older Git versions suggested `git reset HEAD <file>` to unstage, and you'll still see it in many tutorials. It does the same thing as `git restore --staged <file>`.

### 🖼️ Screenshots

![Unstaging files with restore](007-Unstaging_Changes_With_Git_Restore/Resources/001_unstage.png)
![git status reminds you what to use](007-Unstaging_Changes_With_Git_Restore/Resources/002_unstage.png)

---

## 8. Undoing Commits With Git Reset

> 📁 Folder: [008-Undoing_Commits_With_Git_Reset](008-Undoing_Commits_With_Git_Reset/)

### 📝 Notes

- Suppose you made a couple of commits on `master` but meant to make them on a separate branch. **`git reset`** undoes those commits.
- **`git reset <commit-hash>`** resets the repo back to a specific commit. The **commits after it are gone**, but **the changes stay** in your working directory (this is the default *mixed* reset).
- **`git reset --hard <commit>`** undoes **both the commits AND the actual changes** in your files.
  - e.g. `git reset --hard HEAD~1` deletes the last commit and its changes.

```bash
git reset <commit-hash>          # Remove commits after <commit-hash>, keep the changes as unstaged edits
git reset --hard <commit-hash>   # Remove commits AND discard their changes
git reset --hard HEAD~1          # Throw away the last commit completely
```

**💡 Move the last 2 commits from master to a new branch:**

```bash
git reset HEAD~2          # Commits are removed from master, changes remain in the working directory
git switch -c new-branch  # Create a new branch (the changes come along)
git add .
git commit -m "Move work to new-branch"
```

| Mode | Commits | Staging area | Working directory |
|---|---|---|---|
| `--soft` | Removed | Changes kept **staged** | Kept |
| *(default)* `--mixed` | Removed | Unstaged | Kept |
| `--hard` | Removed | Cleared | ⚠️ **Changes discarded** |

#### What reset does to the branch

```text
 Before:  d8194d6 ── 171615a ── f9e321c        ← master (HEAD)

 $ git reset d8194d6        (same as: git reset HEAD~2)

 After:   d8194d6                              ← master (HEAD)  the branch pointer moved BACK
                 ╲
                  171615a ── f9e321c           no branch points here any more
                                               (with --mixed/--soft their CHANGES are still in your files)
```

#### With real output

```text
$ git log --oneline
f9e321c (HEAD -> master) Add mobile layout
171615a Add hero image
d8194d6 Add chickens
987fac1 Initial commit

$ git reset HEAD~2
Unstaged changes after reset:
M       index.html
M       style.css                      ← the work from both commits is still here

$ git log --oneline
d8194d6 (HEAD -> master) Add chickens
987fac1 Initial commit

$ git reset --hard HEAD~1
HEAD is now at 987fac1 Initial commit  ← commit AND changes are gone
```

#### The three modes, visualized

```text
                         COMMITS          STAGING AREA       WORKING DIRECTORY
 git reset --soft  X     moved back to X  changes STAGED     changes kept
 git reset X             moved back to X  changes unstaged   changes kept       ← default (--mixed)
 git reset --hard  X     moved back to X  cleared            ⚠️ changes DELETED
```

| Use case | Command |
|---|---|
| "Undo my last commit but keep the work, ready to commit again" | `git reset --soft HEAD~1` |
| "Squash my last 3 local commits into one" | `git reset --soft HEAD~3` then `git commit -m "One clean commit"` |
| "Undo the commits and let me re-stage things my way" | `git reset HEAD~2` (mixed) |
| "Throw it all away, back to how it was" | `git reset --hard HEAD~1` |
| "Throw away ALL my uncommitted changes" | `git reset --hard HEAD` |

> ⚠️ `--hard` is the only **dangerous** mode. Uncommitted changes it deletes are gone forever. Commits removed by reset can usually still be rescued for a while with `git reflog` ([Section 019](../019-Reflog_Retrieving_Lost_Work/README.md)), e.g. `git reset --hard HEAD@{1}`.
>
> ⚠️ Don't `reset` commits you've already **pushed / shared**. Use `git revert` instead ([Topic 9](#9-reverting-commits-with-git-revert)).

### 🔗 References

- `git reset` docs: <https://git-scm.com/docs/git-reset>

### 🖼️ Screenshots

![Git Reset](008-Undoing_Commits_With_Git_Reset/Resources/001_git_reset.png)
![Reset --hard](008-Undoing_Commits_With_Git_Reset/Resources/002_git_reset.png)

---

## 9. Reverting Commits With Git Revert

> 📁 Folder: [009-Reverting_Commits_With_Git_Revert](009-Reverting_Commits_With_Git_Revert/)

### 📝 Notes

- **`git revert`** is yet another similar-sounding (and confusing) command for undoing changes.
- `git revert` and `git reset` both "undo" changes, but in different ways:
  - **`git reset`** moves the branch pointer **backwards**, eliminating commits.
  - **`git revert`** creates a **brand new commit** that reverses the changes from a commit. Because it's a new commit, you'll be asked for a commit message.

```bash
git revert <commit-hash>
git revert 51494a6        # New commit that undoes the changes from 51494a6
```

```text
●───●───[51494a6]───●(new: reverses 51494a6)  ◀── HEAD → Master
```

- **Which one should I use?** It matters when **collaborating**:
  - If you **reset** commits that teammates already have, your history no longer matches theirs. That causes confusion and conflicts.
  - With **revert**, you undo the same commits by **ADDING a new commit** to the chain, so everyone's history stays consistent.
- ✅ **Rule of thumb:**
  - Reverse commits **other people already have** → use **`git revert`**.
  - Reverse commits you **haven't shared** → `git reset` is fine.
- Reverting can cause conflicts, which you resolve like merge conflicts.

#### Reset vs revert, side by side

```text
 Start:             A ── B ── C ── D          ← master   (teammates already have A–D)

 git reset B:       A ── B                    ← master   C and D are GONE from your history
                                                         ⚠️ teammates still have them → confusion

 git revert D:      A ── B ── C ── D ── D'    ← master   D' = "the opposite of D"
                                                         ✅ history only grows, safe to share
```

#### With real output

```text
$ git revert 51494a6
  (the editor opens with this message; save & close it)
  │ Revert "Add chickens"
  │
  │ This reverts commit 51494a6e2c1f3d4b5a6978e8f7d6c5b4a3e2f1d0.
[master 2c3d4e5] Revert "Add chickens"
 1 file changed, 1 deletion(-)

$ git log --oneline
2c3d4e5 (HEAD -> master) Revert "Add chickens"     ← a NEW commit
51494a6 Add chickens                                ← the original is still there
```

| Option | Does |
|---|---|
| `git revert --no-edit <hash>` | Use the default message, no editor |
| `git revert HEAD` | Undo the most recent commit |
| `git revert --continue` | Finish after resolving a conflict (`git add` the files first) |
| `git revert --abort` | Cancel the revert |

#### `reset` vs `revert` summary

| | `git reset` | `git revert` |
|---|---|---|
| How it undoes | Moves the branch **back**, removing commits | **Adds** a new commit that does the opposite |
| History | Rewritten (commits disappear) | Preserved (grows by one commit) |
| Safe on shared / pushed branches? | ❌ No | ✅ Yes |
| Can also discard file changes? | Yes, with `--hard` | No, it only adds the inverse change |
| Typical use | Cleaning up **local** mistakes | Undoing something that's **already shared** |

### 🔗 References

- `git revert` docs: <https://git-scm.com/docs/git-revert>

### 🖼️ Screenshots

![git revert](009-Reverting_Commits_With_Git_Revert/Resources/001_git_revert.png)
![Git Revert vs Reset](009-Reverting_Commits_With_Git_Revert/Resources/002_git_revert.png)
![git reset HEAD~2 erases the 2 later commits](009-Reverting_Commits_With_Git_Revert/Resources/003_git_revert.png)
![git revert 51494a6 creates a new commit](009-Reverting_Commits_With_Git_Revert/Resources/004_git_revert.png)
![Which one should I use?](009-Reverting_Commits_With_Git_Revert/Resources/005_git_revert.png)
![Shared history: teammates already have commits 1-3](009-Reverting_Commits_With_Git_Revert/Resources/006_git_revert.png)
![Using git reset on shared commits breaks history](009-Reverting_Commits_With_Git_Revert/Resources/007_git_revert.png)
![Revert adds a new commit for collaborators](009-Reverting_Commits_With_Git_Revert/Resources/008_git_revert.png)

---

## 10. Undoing Changes Exercise

> 📁 Folder: [010-Undoing_Changes_Exercise](010-Undoing_Changes_Exercise/)

### 📝 Notes

Practice checking out old commits, restoring files, unstaging, resetting and reverting.

#### Exercise checklist

- [ ] Make 4 commits. Check out the 2nd one by its hash, look at the files, then `git switch -` back.
- [ ] Visit `HEAD~2`, make a commit there, and save it with `git switch -c experiment`.
- [ ] Modify a file and discard the change with `git restore`.
- [ ] Stage a file and unstage it with `git restore --staged`.
- [ ] Bring back an old version of one file with `git restore --source HEAD~2 <file>`.
- [ ] `git reset HEAD~1` (changes kept), then recommit. Then try `git reset --hard HEAD~1` and watch the changes disappear.
- [ ] `git revert` a commit and notice the new "Revert ..." commit in `git log`.

### 🔗 References

- 🏋️ Exercise instructions: [Undoing Things Exercise (Notion)](https://plum-poppy-0ea.notion.site/Undoing-Things-Exercise-d2fc1825dcc047c291a9a960848fdf71)

---

## 🧭 Undo Decision Guide

```text
 What do you want to undo?
 │
 ├─ Edits in a file that are NOT staged ──────────────▶ git restore <file>             ⚠️ edits are lost
 │
 ├─ A file I staged by mistake (keep the edits) ──────▶ git restore --staged <file>
 │
 ├─ My LAST commit (wrong message / forgot a file) ───▶ git commit --amend             (Section 005)
 │
 ├─ Commits only I have (not pushed yet) ─────────────▶ git reset <hash>               keep the changes
 │                                                      git reset --hard <hash>        discard them ⚠️
 │
 ├─ Commits OTHERS already have (pushed) ─────────────▶ git revert <hash>              safe
 │
 ├─ I just want to LOOK at an old version ────────────▶ git checkout <hash>  …then  git switch -
 │
 ├─ Get ONE file back from an old commit ─────────────▶ git restore --source <hash> <file>
 │
 └─ "I reset / deleted something by mistake!" ────────▶ git reflog                     (Section 019)
```

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir undo-lab && cd undo-lab && git init
for n in 1 2 3 4; do echo "line $n" >> story.txt; git add story.txt; git commit -m "Add line $n"; done
git log --oneline                    # 4 commits

# 1. Time travel
git checkout HEAD~2                  # detached HEAD: story.txt has only 2 lines
cat story.txt
git switch -                         # back to master (4 lines)

# 2. Discard + unstage
echo "garbage" >> story.txt
git restore story.txt                # edit discarded
echo "maybe" >> story.txt
git add story.txt
git restore --staged story.txt       # unstaged (edit still there)
git restore story.txt                # and now discarded too

# 3. One file from the past
git restore --source HEAD~3 story.txt   # the 1-line version, as a normal change
git restore story.txt                   # changed my mind: back to the current version

# 4. Reset (local commits only!)
git reset HEAD~1                     # "Add line 4" is gone, its change is unstaged
git commit -am "Add line 4 (again)"  # recommit it
git reset --hard HEAD~1              # gone for good (from the branch)

# 5. Revert (safe for shared history)
git revert --no-edit HEAD            # new commit that removes "line 3"
git log --oneline
```

---

## 🧾 Quick Reference

| Goal | Command |
|---|---|
| Look at an old commit | `git checkout <hash>` (detached HEAD) / `git switch --detach <hash>` |
| Leave detached HEAD | `git switch <branch>` / `git switch -` |
| Keep work from detached HEAD | `git switch -c <new-branch>` |
| Refer to older commits | `HEAD~1`, `HEAD~2`, `master~3`, `<hash>~1` |
| Discard changes in a file | `git restore <file>` / `git checkout -- <file>` |
| Restore a file from an older commit | `git restore --source HEAD~1 <file>` |
| Unstage a file | `git restore --staged <file>` |
| Undo the last commit, keep it staged | `git reset --soft HEAD~1` |
| Remove commits, keep changes | `git reset <hash>` |
| Remove commits and changes | `git reset --hard <hash>` |
| Undo a shared commit safely | `git revert <hash>` |
| Recover after a bad reset | `git reflog` → `git reset --hard HEAD@{1}` |

---

## ✅ Key Takeaways

1. **HEAD** normally points to a **branch**. Checking out a commit **detaches** it: look around, then `git switch -`, or save new work with `git switch -c <name>`.
2. `HEAD~n` means "n commits before HEAD", and it works in almost every command.
3. `git restore <file>` **discards** edits (permanently!). `git restore --staged <file>` only **unstages**.
4. `git reset` moves the branch **back**: `--soft` keeps the changes staged, `--mixed` (default) keeps them unstaged, and `--hard` **deletes** them.
5. `git revert` **adds** an opposite commit. It's the safe choice for anything **already shared**.
6. Uncommitted work is the only thing Git can't save you from. **Commit often**, and commits are nearly impossible to lose (thanks to the reflog).

---

[⬅️ Previous Section](../009-Ins_And_Outs_Of_Stashing/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../011-Github_The_Basics/README.md)
