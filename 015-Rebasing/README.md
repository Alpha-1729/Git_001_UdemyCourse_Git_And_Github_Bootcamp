# 🪜 015 - The Dreaded Git Rebase

[⬅️ Back to Course Home](../README.md)

What `git rebase` does, how it compares to merging, the golden rule of when **not** to rebase, and how to handle conflicts during a rebase.

> 📄 Offline slides PDF: [014_Git_And_Github_Rebasing.pdf](../000-Resources/001-Resources/Resources/014_Git_And_Github_Rebasing.pdf)
>
> 🎯 **By the end of this section you'll be able to:** explain what "rebase" means, rebase a feature branch onto the latest `master`/`main` for a clean linear history, choose between merge and rebase, follow the **golden rule** (never rebase shared commits), and get through rebase conflicts with `--continue`, `--skip` or `--abort`.

---

## 📑 Topics

1. [Why Is Rebasing Scary? Is It?](#1-why-is-rebasing-scary-is-it)
2. [Comparing Merging & Rebasing](#2-comparing-merging--rebasing)
3. [The Golden Rule: When NOT To Rebase](#3-the-golden-rule-when-not-to-rebase)
4. [Handling Conflicts & Rebasing](#4-handling-conflicts--rebasing)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Why Is Rebasing Scary? Is It?

> 📁 Folder: [001-Why_Is_Rebasing_Scary](001-Why_Is_Rebasing_Scary/)

### 📝 Notes

- Rebasing has a scary reputation because it **rewrites history**. Used correctly, it's safe and very useful.
- There are **two main ways** to use `git rebase`:
  1. As an **alternative to merging**. (This section.)
  2. As a **cleanup tool** (interactive rebase). See [Section 016](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md).

#### What does "re-base" mean?

Every branch starts from some commit: its **base**. Rebasing **changes the base**. It picks up your branch's commits and replays them on top of a newer starting point, as if you had started your work **today** instead of last week.

```text
 "I started my feature from B..."              "...let's pretend I started it from F instead"

 master    A ── B ── E ── F                    master    A ── B ── E ── F
                 \                                                       \
 feature          C ── D                       feature                    C' ── D'
                 ▲                                                        ▲
              old base                                                  new base
```

| Use of rebase | Command | Covered in |
|---|---|---|
| Alternative to merging: move your branch onto the latest `master` | `git rebase master` | This section |
| Cleanup tool: reword, squash, drop or reorder your own commits | `git rebase -i HEAD~4` | [Section 016](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md) |

> 💡 Is it really scary? Not if you follow **one rule** ([Topic 3](#3-the-golden-rule-when-not-to-rebase)). And if a rebase goes wrong, you can undo it: `git rebase --abort` while it's in progress, or `git reset --hard ORIG_HEAD` right after it finishes, or the reflog ([Section 019](../019-Reflog_Retrieving_Lost_Work/README.md)).

### 🖼️ Screenshots

![Rebasing: alternative to merging, and a cleanup tool](001-Why_Is_Rebasing_Scary/Resources/001_rebasing.png)

---

## 2. Comparing Merging & Rebasing

> 📁 Folder: [002-Comparing_Merging_And_Rebasing](002-Comparing_Merging_And_Rebasing/)

### 📝 Notes

- **The problem with merging:** while you work on a feature branch, master keeps moving. If you merge master into your feature branch often to stay current, the feature branch collects **a bunch of merge commits**. If master is very active, **the feature branch's history gets muddied**.
- **Rebasing:** instead, **rebase the feature branch onto master**. This moves the entire feature branch so that it **begins at the tip of master**. All the work is still there, but **history has been rewritten**.
  - Instead of a merge commit, rebasing **creates new commits** (with **new commit hashes**) for each of the original feature branch commits.
- You can also **wait until you're done** with a feature and then rebase the feature branch onto master.

```text
Before:                              After git rebase master:
A──B──────E──F   (master)            A──B──E──F                 (master)
    \                                          \
     C──D        (feature)                      C'──D'          (feature)
```

```bash
# Bring the latest master changes into my feature branch, without a merge commit
git switch master
git pull origin master
git switch feature
git rebase master
```

- **Why rebase?** A **much cleaner project history**. No unnecessary merge commits. You end up with a **linear project history**.

#### Merging master in again and again vs rebasing

```text
 MERGING master INTO feature to stay up to date:

 master    A ── B ─────── E ─────────── G
                 \         \             \
 feature          C ── D ── M1 ── F ──── M2 ── H     ← M1, M2: merge commits that say
                                                        nothing about the feature

 REBASING feature ONTO master instead:

 master    A ── B ── E ── G
                          \
 feature                   C' ── D' ── F' ── H'      ← one straight line, no noise
```

#### What `git rebase master` does, step by step

```text
 1. Find where feature split off from master ............ commit B
 2. Set aside feature's own commits ..................... C, D
 3. Move feature to the tip of master ................... F
 4. Re-apply the set-aside commits one by one ........... C → C', D → D'
    (same changes and messages, but NEW commits with NEW hashes)
```

#### With real output

```text
$ git log --oneline feature
d4c3b2a (feature) Add dark mode styles        ← D
c9e8f7a Add dark mode toggle                  ← C
b1a2c3d Add homepage                          ← B
9f8e7d6 Initial commit                        ← A

$ git switch feature
$ git rebase master
Successfully rebased and updated refs/heads/feature.

$ git log --oneline feature
71f0e9d (HEAD -> feature) Add dark mode styles   ← D' (same message, NEW hash)
5a6b7c8 Add dark mode toggle                     ← C' (same message, NEW hash)
f6e5d4c (master) Fix footer                      ← F, master's latest commit
e3d2c1b Update navbar                            ← E
b1a2c3d Add homepage                             ← B
9f8e7d6 Initial commit                           ← A
```

#### Finishing up: a fast-forward merge

After the rebase, `feature` sits directly on top of `master`, so merging it is a simple **fast-forward**, with no merge commit:

```text
$ git switch master
$ git merge feature
Updating f6e5d4c..71f0e9d
Fast-forward

 A ── B ── E ── F ── C' ── D'     ← master, feature   (perfectly linear history)
```

#### Merge vs rebase

| | `git merge` | `git rebase` |
|---|---|---|
| History shape | Shows the true, branching history | A clean straight line |
| Extra commits | A merge commit each time | None |
| Rewrites existing commits? | ❌ No (safe on shared branches) | ✅ Yes, new hashes (only for **unshared** commits) |
| Conflicts | Resolved once, in the merge commit | Possibly once **per replayed commit** |
| Typical use | Merging finished work into `main`; shared branches | Updating **your own** feature branch; tidying before a PR |

> 💡 You can also rebase when pulling, so your local commits go **on top of** your teammates' instead of creating a merge commit: `git pull --rebase` (or set `git config --global pull.rebase true`, see [Section 012](../012-Fetching_And_Pulling/README.md#5-git-pull-the-basics)).

### 🔗 References

- `git rebase` docs: <https://git-scm.com/docs/git-rebase>

### 🖼️ Screenshots

![A feature branch muddied with merge commits](002-Comparing_Merging_And_Rebasing/Resources/001_merging.png)
![Rebasing the feature branch onto master creates new commits](002-Comparing_Merging_And_Rebasing/Resources/001_rebasing.png)
![Rebasing once the feature is finished](002-Comparing_Merging_And_Rebasing/Resources/002_rebasing.png)

---

## 3. The Golden Rule: When NOT To Rebase

> 📁 Folder: [003-When_Not_To_Rebase](003-When_Not_To_Rebase/)

### 📝 Notes

- ⚠️ **WARNING! Never rebase commits that have been shared with others.** If you've already pushed commits to GitHub, **do not rebase them** unless you're positive no one on the team is using them.
- **SERIOUSLY!** You don't want to rewrite any Git history that other people already have. Reconciling the alternate histories is a pain.
- ✅ Rebasing **your own local, unpushed** feature branch commits is fine.

#### Why it goes wrong

```text
 GitHub and your teammates have:        A ── B ── C ── D               ← main

 You rebase those SAME commits:         A ── B ── E ── C' ── D'        ← your main
                                        (C' and D' are NEW commits; C and D still exist everywhere else)

 git push        →  ! [rejected] main -> main (non-fast-forward)
 git push --force → GitHub now has C', D'... but your teammates still have C, D.
                   Their next pull brings C, D AND C', D' together:
                   duplicate commits, strange conflicts, confusion. 😱
```

#### Safe or not?

| ✅ Safe to rebase | ❌ Don't rebase |
|---|---|
| Commits that exist **only on your machine** | `main` / `master` or any branch others have pulled |
| Your own feature branch that **nobody else** works on | A feature branch shared with teammates |
| Tidying your commits **before** opening a PR | Commits that are already merged |

> 💡 **Special case:** you've pushed **your own** PR branch (nobody else uses it) and you want to rebase it onto the latest `main`. That's acceptable, but the push then needs force. Use the safer version:
>
> `git push --force-with-lease`
>
> Unlike `--force`, it **refuses** to overwrite the remote branch if someone else pushed to it in the meantime.

### 🖼️ Screenshots

![Why rebase? A clean, linear history](003-When_Not_To_Rebase/Resources/001_no_rebase.png)
![WARNING: never rebase commits shared with others](003-When_Not_To_Rebase/Resources/002_no_rebase.png)
![SERIOUSLY: don't rewrite history others already have](003-When_Not_To_Rebase/Resources/003_no_rebase.png)

---

## 4. Handling Conflicts & Rebasing

> 📁 Folder: [004-Handling_Conflicts_And_Rebasing](004-Handling_Conflicts_And_Rebasing/)

### 📝 Notes

- Conflicts can happen during a rebase **just like during a merge**. Git stops at the commit that conflicts.
- You have two choices:

```bash
git rebase master          # Conflict! Rebase pauses

# Option A: give up and go back to how things were before the rebase
git rebase --abort

# Option B: fix it and carry on
#   1. Fix the conflicts in the files
#   2. Stage them. Do NOT commit
git add <conflicted-file>
git rebase --continue      # Repeat for every commit that conflicts
```

- Also available: `git rebase --skip` drops the commit that's causing trouble.

#### What you'll see

```text
$ git rebase master
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
error: could not apply 5a6b7c8... Add dark mode toggle
hint: Resolve all conflicts manually, mark them as resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
hint: You can instead skip this commit: run "git rebase --skip".
hint: To abort and get back to the state before "git rebase", run "git rebase --abort".

$ git status
rebase in progress; onto f6e5d4c
You are currently rebasing branch 'feature' on 'f6e5d4c'.
  (fix conflicts and then run "git rebase --continue")
  (use "git rebase --skip" to skip this patch)
  (use "git rebase --abort" to check out the original branch)

Unmerged paths:
  (use "git restore --staged <file>..." to unstage)
  (use "git add <file>..." to mark resolution)
        both modified:   index.html
```

#### The rebase-conflict loop

```text
 git rebase master
       │
       ▼
 replay commit 1 ──ok──▶ replay commit 2 ──CONFLICT──┐
                                                      │
        ┌─────────────────────────────────────────────┤
        │                                             │
        ▼                                             ▼
  fix the files                          git rebase --skip    (drop THIS commit, keep going)
  git add <file>                         git rebase --abort   (undo the WHOLE rebase)
  git rebase --continue
        │
        ▼
 replay commit 3 ...  ──▶  "Successfully rebased and updated refs/heads/feature."
```

#### ⚠️ Surprise: "ours" and "theirs" are swapped

| In the conflict markers | During a **merge** | During a **rebase** |
|---|---|---|
| `<<<<<<< HEAD` (current) | **Your** branch | The branch you're rebasing **onto** (`master` + the commits replayed so far) |
| `>>>>>>> ...` (incoming) | The other branch | **Your** commit being replayed |

That's because a rebase works by standing on `master` and re-applying **your** commits one by one. Read the markers carefully before choosing "Accept Current / Incoming" in VS Code.

#### 💡 Fewer rebase conflicts

- Rebase **often**, so each rebase has only a few new commits to deal with.
- Small, atomic commits produce smaller, easier conflicts.
- If a rebase keeps conflicting on every commit, `git rebase --abort` and do a normal `git merge`. That's perfectly fine.

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir rebase-lab && cd rebase-lab && git init -b master
echo "<h1>Home</h1>" > index.html
git add . && git commit -m "Add homepage"

# Feature branch with 2 commits
git switch -c feature
echo "dark mode toggle" > toggle.txt
git add . && git commit -m "Add dark mode toggle"
echo "dark mode styles" > dark.css
git add . && git commit -m "Add dark mode styles"

# Meanwhile, master moves on
git switch master
echo "footer" > footer.html
git add . && git commit -m "Add footer"

# 1. Rebase the feature onto the new master
git switch feature
git log --oneline                     # note the hashes
git rebase master                     # Successfully rebased...
git log --oneline --graph --all       # a straight line: hashes of the 2 feature commits changed

# 2. Fast-forward master
git switch master
git merge feature                     # Fast-forward

# 3. Now create a conflict on purpose
git switch -c feature2
echo "<h1>Welcome!</h1>" > index.html
git commit -am "Change heading on feature2"
git switch master
echo "<h1>Hello!</h1>" > index.html
git commit -am "Change heading on master"
git switch feature2
git rebase master                     # CONFLICT in index.html
# fix index.html (keep one heading, remove the markers), then:
git add index.html
git rebase --continue                 # (an editor may open for the message; save & close)
git log --oneline --graph --all
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git rebase master` | Replay the current branch's commits on top of `master` |
| `git rebase --continue` | Continue after resolving and staging conflicts |
| `git rebase --abort` | Cancel the rebase and restore the original branch |
| `git rebase --skip` | Skip the commit that's causing the conflict |
| `git merge feature` (after the rebase) | Fast-forward `master` to the rebased feature |
| `git pull --rebase` | Pull, putting your local commits on top of the remote's |
| `git reset --hard ORIG_HEAD` | Undo a rebase that just finished |
| `git push --force-with-lease` | Safely update **your own** rebased branch on GitHub |

---

## ✅ Key Takeaways

1. **Rebase = change the base.** Your commits are replayed on top of another branch as **new commits with new hashes**.
2. Rebasing gives a **clean, linear history** with no "merge master into feature" noise.
3. Typical flow: `git switch feature` → `git rebase master` → `git switch master` → `git merge feature` (fast-forward).
4. **The golden rule:** never rebase commits that **other people already have**. Rebase only your own, unshared work.
5. Rebase conflicts: fix → `git add` → `git rebase --continue` (or `--skip` / `--abort`). Don't `git commit` in the middle.
6. In rebase conflict markers, **HEAD is the branch you rebase onto**, not your work.
7. Not sure? `git merge` is always the safe choice.

---

[⬅️ Previous Section](../014-Git_Collaboration_Workflow/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md)
