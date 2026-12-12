# 🛟 019 - The Power Of Reflog: Retrieving "Lost" Work

[⬅️ Back to Course Home](../README.md)

How Git records every movement of HEAD and branch tips in reference logs, and how to use `git reflog` with `name@{qualifier}` references to recover commits after a hard reset or a rebase.

> 📄 Offline slides PDF: [017_Git_And_Github_Reflogs.pdf](../000-Resources/001-Resources/Resources/017_Git_And_Github_Reflogs.pdf)
>
> 🎯 **By the end of this section you'll be able to:** read the reflog, refer to past positions with `HEAD@{n}`, `main@{1}` and `@{yesterday}`, rescue commits "lost" after `git reset --hard` or a deleted branch, and **undo a rebase**. You'll also know the reflog's limits.

---

## 📑 Topics

1. [Introducing Reflogs](#1-introducing-reflogs)
2. [The Limitations Of Reflogs](#2-the-limitations-of-reflogs)
3. [The Git Reflog Show Command](#3-the-git-reflog-show-command)
4. [Passing Reflog References Around](#4-passing-reflog-references-around)
5. [Time-Based Reflog Qualifiers](#5-time-based-reflog-qualifiers)
6. [Rescuing Lost Commits With Reflog](#6-rescuing-lost-commits-with-reflog)
7. [Undoing A Rebase With Reflog: It's A Miracle!](#7-undoing-a-rebase-with-reflog-its-a-miracle)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

> ℹ️ All the outputs in this section come from a real practice repo (Git 2.52). Your hashes will differ.

---

## 1. Introducing Reflogs

> 📁 Folder: [001-Introducing_Reflogs](001-Introducing_Reflogs/)

### 📝 Notes

- **Reflogs** (reference logs): Git keeps a record of **when the tips of branches and other references were updated** in the repo.
- View and update these logs with **`git reflog`**.
- Where they live:
  - `.git/logs/HEAD` records **every move of HEAD** (commits, checkouts/switches, resets, merges, rebases...).
  - `.git/logs/refs/heads/<branch>` records the movement of each **branch tip**.
  - `.git/logs/refs/remotes/...` does the same for remote tracking branches.
- **HEAD reflog example:** commit G (new commit) → commit H (new commit) → commit D (switched to main from feature). Every one of those moves gets an entry.

#### `git log` vs `git reflog`

| | `git log` | `git reflog` |
|---|---|---|
| Shows | The **family tree** of commits (follows parents) | HEAD's **diary**: every place it has been |
| After `git reset --hard HEAD~2` | The 2 newer commits are **gone** from the list | They're **still listed**, with what happened |
| Includes switches, resets, rebases? | ❌ | ✅ |
| Shared via push / clone? | ✅ (commits are) | ❌ (local only) |

> 💡 Think of the reflog as an airplane's **black box**: it quietly records every move, so after a "crash" you can see what happened and go back.

#### The raw file

Each line in `.git/logs/HEAD` stores *old hash → new hash*, who, when, and what happened:

```text
$ cat .git/logs/HEAD
0000000... a0b79dc... Your Name <you@example.com> 1797059889 +0530  commit (initial): Add line 1
a0b79dc... 186274a... Your Name <you@example.com> 1797059889 +0530  commit: Add line 2
...
```

### 🖼️ Screenshots

![Reflogs: a record of when references were updated](001-Introducing_Reflogs/Resources/001_reflog.png)
![HEAD reflog records commits and switches](001-Introducing_Reflogs/Resources/002_reflog.png)

---

## 2. The Limitations Of Reflogs

> 📁 Folder: [002-Limitation_Of_Reflogs](002-Limitation_Of_Reflogs/)

### 📝 Notes

- Git only keeps reflogs for your **local** activity. They are **not shared with collaborators** (pushing doesn't send them, and cloning doesn't bring anyone else's).
- **Reflogs expire.** Git cleans out old entries after about **90 days** (configurable via `gc.reflogExpire`).

#### All the limits in one table

| Limit | Details |
|---|---|
| 🏠 **Local only** | Your teammate's reflog can't help you, and a fresh clone starts with an empty reflog |
| ⏳ **Entries expire** | 90 days by default (`gc.reflogExpire`); entries for commits that are no longer on any branch expire after **30 days** (`gc.reflogExpireUnreachable`) |
| 📝 **Only committed work** | The reflog tracks **commits**. Uncommitted changes wiped by `git reset --hard` or `git restore` are **not** in it |
| 🗑️ **Deleting a branch deletes its reflog** | ...but HEAD's reflog still remembers the commits you visited on it |

> ⚠️ The lesson: **commit often**. Anything committed is almost impossible to lose (for a while, at least). Anything uncommitted is easy to lose forever.

### 🖼️ Screenshots

![Limitations: local only, entries expire after ~90 days](002-Limitation_Of_Reflogs/Resources/001_reflog_limitation.png)

---

## 3. The Git Reflog Show Command

> 📁 Folder: [003-Git_Reflog_Show_Command](003-Git_Reflog_Show_Command/)

### 📝 Notes

- `git reflog` has subcommands **`show`**, **`expire`**, **`delete`** and **`exists`**. **`show`** is the only commonly used one, and it's the **default**.
- `git reflog show` shows the log for a specific reference (**defaults to HEAD**).

```bash
git reflog show HEAD      # Same as: git reflog
git reflog
git reflog show main      # History of the tip of the main branch
```

```text
$ git reflog
a3037e0 (HEAD -> main) HEAD@{0}: commit: Create README.md
daacc7e HEAD@{1}: checkout: moving from feature to main
35a6c49 HEAD@{2}: commit: fix another navbar typo
```

#### Reading a reflog line

```text
  186274a   HEAD@{0}:   reset: moving to HEAD~2
  ───┬───   ────┬────   ───────────┬───────────
     │          │                  └─ WHAT happened (commit, checkout, reset, merge, rebase...)
     │          └─ the reflog reference: "HEAD, 0 moves ago" (= now)
     └─ the commit HEAD pointed to after that move
```

#### HEAD's reflog vs a branch's reflog (real output)

```text
$ git reflog                                    ← HEAD: every move, on every branch
186274a HEAD@{0}: reset: moving to HEAD~2
a09b94f HEAD@{1}: commit: Add line 4
f993047 HEAD@{2}: checkout: moving from feature to main
3545542 HEAD@{3}: commit: Add feature file
f993047 HEAD@{4}: checkout: moving from main to feature
f993047 HEAD@{5}: commit: Add line 3
186274a HEAD@{6}: commit: Add line 2
a0b79dc HEAD@{7}: commit (initial): Add line 1

$ git reflog show main                          ← only the moves of the main branch
186274a main@{0}: reset: moving to HEAD~2
a09b94f main@{1}: commit: Add line 4
f993047 main@{2}: commit: Add line 3
186274a main@{3}: commit: Add line 2
a0b79dc main@{4}: commit (initial): Add line 1
```

| Variation | Shows |
|---|---|
| `git reflog -10` | Only the 10 most recent entries |
| `git reflog --date=relative` | `HEAD@{2 hours ago}` instead of `HEAD@{3}` |
| `git reflog --date=iso` | Exact timestamps |
| `git log -g --oneline` | The same reflog walk in `git log` format |

### 🔗 References

- `git reflog` docs: <https://git-scm.com/docs/git-reflog>

### 🖼️ Screenshots

![git reflog show HEAD / git reflog](003-Git_Reflog_Show_Command/Resources/001_reflog_show_command.png)

---

## 4. Passing Reflog References Around

> 📁 Folder: [004-Passing_Reflog_References_Around](004-Passing_Reflog_References_Around/)

### 📝 Notes

- Reach specific entries with **`name@{qualifier}`**, e.g. `HEAD@{2}` = *where HEAD was 2 moves ago*, `main@{1}` = *where main was before its last update*.
- Pass these references to other commands, including **checkout**, **reset**, **merge** and **diff**.

```bash
git reflog show HEAD@{10}       # Reflog entries starting from HEAD@{10} (older entries)
git checkout HEAD@{2}           # Go back to where HEAD was 2 moves ago (detached HEAD)
git diff HEAD@{0} HEAD@{5}      # Compare now with 5 moves ago
```

> 💡 `HEAD~2` follows **commit parents**. `HEAD@{2}` follows the **reflog** (HEAD's movement history). They're often different.

#### `HEAD~1` vs `HEAD@{1}`: a real example

Right after `git reset --hard HEAD~2` (HEAD is now at `186274a "Add line 2"`):

```text
   a0b79dc ──── 186274a ──── f993047 ──── a09b94f
 "Add line 1"  "Add line 2"  "Add line 3"  "Add line 4"
      ▲              ▲                         ▲
   HEAD~1          HEAD                     HEAD@{1}
 (its PARENT)     (now)              (where HEAD was ONE MOVE AGO,
                                       i.e. before the reset)
```

#### Handy uses

| Command | Does |
|---|---|
| `git show HEAD@{1}` | Show the commit you were on one move ago |
| `git diff HEAD@{1} HEAD` | What changed with your last move (e.g. a reset or a pull) |
| `git log --oneline main@{1}` | The history as it looked before `main`'s last change |
| `git switch -c rescued HEAD@{1}` | Create a branch where HEAD was one move ago |
| `git reset --hard main@{1}` | Put `main` back where it was before its last change |

> ⚠️ The numbers **shift**: every new move adds an entry at `@{0}`, so yesterday's `HEAD@{3}` is today's `HEAD@{5}`. Always look at `git reflog` right before using a number.

### 🖼️ Screenshots

![Reflog references: name@{qualifier}](004-Passing_Reflog_References_Around/Resources/001_reflog_references.png)

---

## 5. Time-Based Reflog Qualifiers

> 📁 Folder: [005-Time_Based_Reflog_Qualifiers](005-Time_Based_Reflog_Qualifiers/)

### 📝 Notes

- Every reflog entry has a **timestamp**, so you can filter by time/date with qualifiers like:
  - `1.day.ago`, `2.days.ago` (or `two.days.ago`), `one.week.ago`
  - `3.minutes.ago`
  - `yesterday`
  - `Fri, 12 Feb 2021 14:06:21 -0800`

```bash
git reflog master@{one.week.ago}
git reflog show HEAD@{2.days.ago}
git checkout bugfix@{2.days.ago}
git diff main@{0} main@{yesterday}
git diff HEAD HEAD@{yesterday}
```

#### Questions you can answer

| Question | Command |
|---|---|
| "What did `main` look like this morning?" | `git log --oneline main@{8.hours.ago}` |
| "What have I changed since yesterday?" | `git diff HEAD@{yesterday} HEAD` |
| "Where was this branch before last week's mess?" | `git show bugfix@{one.week.ago}` |

> 💡 The dots replace spaces: `@{2.days.ago}`. If you prefer spaces, quote the whole thing: `git show "main@{2 days ago}"`.
>
> ⚠️ Asking for a time **older than the reflog** gives a warning like `warning: log for 'main' only goes back to <date>`, and Git uses the oldest entry it has.

### 🖼️ Screenshots

![Timed references: one.week.ago, 2.days.ago, yesterday](005-Time_Based_Reflog_Qualifiers/Resources/001_time_based_reflogs.png)

---

## 6. Rescuing Lost Commits With Reflog

> 📁 Folder: [006-Rescuing_Lost_Commit_With_Reflog](006-Rescuing_Lost_Commit_With_Reflog/)

### 📝 Notes

- **Reflogs rescue:** reflog entries can often reach commits that **seem lost** and no longer show up in `git log`.
- **Scenario:** you ran `git reset --hard <commit-hash>` and lost your latest commits.

```bash
git reset --hard <older-commit>     # Oops! The newer commits disappear from git log

# Option 1: find the lost commit and look at it
git reflog show master              # Copy the hash of the lost commit
git checkout <lost-commit-hash>     # Detached HEAD: inspect it, or branch from it

# Option 2: put the branch back where it was before the reset
git reflog show master
git reset --hard master@{1}         # master's previous position
```

#### The rescue, step by step (real output)

```text
$ git log --oneline
a09b94f Add line 4
f993047 Add line 3
186274a Add line 2
a0b79dc Add line 1

$ git reset --hard HEAD~2                       ← 😱 oops
HEAD is now at 186274a Add line 2

$ git log --oneline                             ← "Add line 3" and "Add line 4" are gone...
186274a Add line 2
a0b79dc Add line 1

$ git reflog show main                          ← ...but the reflog remembers
186274a main@{0}: reset: moving to HEAD~2
a09b94f main@{1}: commit: Add line 4            ← where main was before the reset
...

$ git reset --hard main@{1}                     ← put main back
HEAD is now at a09b94f Add line 4

$ git log --oneline                             ← 🎉 all 4 commits are back
a09b94f Add line 4
f993047 Add line 3
186274a Add line 2
a0b79dc Add line 1
```

```text
 Before the accident:  a0b79dc ── 186274a ── f993047 ── a09b94f   ← main

 git reset --hard HEAD~2
                       a0b79dc ── 186274a                         ← main
                                          ╲
                                           f993047 ── a09b94f     "lost": no branch points here,
                                                                  but the commits still exist and
                                                                  the reflog remembers a09b94f
 git reset --hard main@{1}
                       a0b79dc ── 186274a ── f993047 ── a09b94f   ← main ✅
```

#### Rescuing a deleted branch

```text
$ git branch -D feature
Deleted branch feature (was 3545542).           ← Git even prints the hash you need!

$ git branch feature 3545542                    ← recreate it (or find the hash in: git reflog)
```

| Rescue option | Use it when |
|---|---|
| `git reset --hard <branch>@{1}` | You want the branch **exactly** as it was before the accident |
| `git branch rescued <hash>` / `git switch -c rescued HEAD@{n}` | You want to keep the current state **and** get the lost commits on a separate branch |
| `git cherry-pick <hash>` | You only need **one** of the lost commits |

### 🖼️ Screenshots

![Reflogs rescue lost commits](006-Rescuing_Lost_Commit_With_Reflog/Resources/001_reflog_rescue.png)

---

## 7. Undoing A Rebase With Reflog: It's A Miracle!

> 📁 Folder: [007-Undoing_A_Rebase_With_Reflog](007-Undoing_A_Rebase_With_Reflog/)

### 📝 Notes

- A rebase (including an interactive rebase that squashed or dropped commits) is also recorded in the reflog, so you can get back to the state **before the rebase**.

```bash
git reflog show feature             # Find the entry from before the rebase (the "rebase (finish)" line is the rebase itself)
git reset --hard feature@{2}        # Move the branch back to that point (the number depends on YOUR reflog)
```

#### What a rebase leaves in the reflogs (real output)

```text
$ git rebase main
Successfully rebased and updated refs/heads/feature.

$ git reflog show feature                        ← the BRANCH's reflog: one entry for the whole rebase
dcdbcc7 feature@{0}: rebase (finish): refs/heads/feature onto a09b94f0aab9e41217823d6ca8c00ebe91e44cd3
3545542 feature@{1}: commit: Add feature file    ← 👈 the state BEFORE the rebase
f993047 feature@{2}: branch: Created from HEAD

$ git reflog -4                                  ← HEAD's reflog: every step of the rebase
dcdbcc7 HEAD@{0}: rebase (finish): returning to refs/heads/feature
dcdbcc7 HEAD@{1}: rebase (pick): Add feature file
a09b94f HEAD@{2}: rebase (start): checkout main
3545542 HEAD@{3}: checkout: moving from main to feature   ← 👈 also the state before the rebase
```

#### Undo it

```text
$ git reset --hard feature@{1}
HEAD is now at 3545542 Add feature file

$ git log --oneline --graph --all                ← the original, un-rebased history is back
* 3545542 Add feature file
| * a09b94f Add line 4
|/
* f993047 Add line 3
* 186274a Add line 2
* a0b79dc Add line 1
```

> 💡 **How to find the right entry:** in the **branch's** reflog, take the line just **below** `rebase (finish)`. In **HEAD's** reflog, take the line just **below** `rebase (start)`. Interactive rebases look the same (older Git versions write `rebase -i (start)` etc.).
>
> 💡 **Shortcut:** right after a rebase, `git reset --hard ORIG_HEAD` also undoes it (Git saves the pre-rebase position in `ORIG_HEAD`). The reflog works even days later.

---

## 🧪 Full Hands-On Walkthrough

This is the exact script that produced the outputs above. Run it in an empty folder:

```bash
mkdir reflog-lab && cd reflog-lab && git init -b main
for n in 1 2 3; do echo "line $n" >> story.txt; git add story.txt; git commit -m "Add line $n"; done
git switch -c feature
echo "f" > f.txt && git add f.txt && git commit -m "Add feature file"
git switch main
echo "line 4" >> story.txt && git commit -am "Add line 4"

# 1. "Lose" two commits
git reset --hard HEAD~2
git log --oneline                 # only 2 commits left
git reflog                        # ...but the reflog has everything

# 2. Get them back
git reset --hard main@{1}
git log --oneline                 # 4 commits again

# 3. Rebase, then undo the rebase
git switch feature
git rebase main
git reflog show feature           # rebase (finish) at @{0}
git reset --hard feature@{1}      # back to before the rebase
git log --oneline --graph --all

# 4. Delete a branch and bring it back
git switch main
git branch -D feature             # Deleted branch feature (was 3545542).
git branch feature 3545542        # use YOUR hash from the message above
git branch                        # feature is back
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git reflog` / `git reflog show HEAD` | Show HEAD's movement history |
| `git reflog show <branch>` | Show a branch tip's history |
| `git reflog --date=relative` | Show times instead of numbers |
| `HEAD@{n}` / `<branch>@{n}` | Reference the nth previous position |
| `<ref>@{yesterday}` / `@{2.days.ago}` | Time-based reference |
| `git checkout HEAD@{n}` | Inspect an old position |
| `git diff HEAD@{0} HEAD@{5}` | Compare reflog positions |
| `git reset --hard <branch>@{1}` | Undo a reset or rebase |
| `git reset --hard ORIG_HEAD` | Undo the last reset / rebase / merge right away |
| `git branch <name> <hash>` | Recreate a deleted branch / save lost commits |

---

## ✅ Key Takeaways

1. The **reflog** is Git's local diary of every move of HEAD and of each branch: commits, switches, resets, merges, rebases.
2. `git log` shows **ancestry**; `git reflog` shows **movement**. "Lost" commits are still in the reflog.
3. `HEAD@{n}` = where HEAD was *n moves ago*; `HEAD~n` = *n parents back*. They're different things.
4. Rescue recipe: `git reflog` → find the entry from before the accident → `git reset --hard <ref>@{n}` (or create a branch there).
5. Undo a rebase: in the branch's reflog, take the entry just **below** `rebase (finish)`.
6. Limits: **local only**, entries **expire** (90 / 30 days), and **uncommitted work isn't recorded**, so commit often!

---

[⬅️ Previous Section](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../020-Writing_Custom_Git_Aliases/README.md)
