# 🔀 007 - Merging Branches

[⬅️ Back to Course Home](../README.md)

Combining work from different branches with `git merge`: fast-forward merges, merge commits, merge conflicts, and how to resolve them.

> 🎯 **By the end of this section you'll be able to:** merge one branch into another, predict whether Git will **fast-forward** or create a **merge commit**, read merges in `git log --graph`, and calmly resolve a **merge conflict** (or abort the merge).

---

## 📑 Topics

1. [Resources](#1-resources)
2. [An Introduction To Merging](#2-an-introduction-to-merging)
3. [Performing A Fast Forward Merge](#3-performing-a-fast-forward-merge)
4. [Visualizing Merges](#4-visualizing-merges)
5. [Generating Merge Commits](#5-generating-merge-commits)
6. [Oh No! Merge Conflicts!](#6-oh-no-merge-conflicts)
7. [Resolving Merge Conflicts](#7-resolving-merge-conflicts)
8. [Merging Exercises](#8-merging-exercises)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Merging](https://www.canva.com/design/DAEUZEra8W0/b4I77uG1YJAu4q6UOTIG6Q/view) *(link may no longer work)*
- 📄 Offline PDF: [006_Git_And_Github_Merging.pdf](../000-Resources/001-Resources/Resources/006_Git_And_Github_Merging.pdf)

---

## 2. An Introduction To Merging

> 📁 Folder: [002-An_Introduction_To_Merging](002-An_Introduction_To_Merging/)

### 📝 Notes

- Branching makes it easy to work in self-contained contexts, but often we want to **bring changes from one branch into another**. That's what **`git merge`** does.
- Two key concepts to remember:
  - ✅ **We merge branches, not specific commits.**
  - ✅ **We always merge INTO the current HEAD branch.**
- **Merging made easy:**
  1. Switch to the branch you want to merge **into** (the *receiving* branch).
  2. Run `git merge <branch>` to bring that branch's changes into the current branch.

```bash
# Merge the bugfix branch into master
git switch master
git merge bugfix
```

- **What it really looks like:** branches are just **pointers** to commits.
  - Before: `master` → `236ff`, `bugfix` → `2456`, with `bugfix` directly ahead of `master`.
  - After the merge, `master` simply moves forward to `2456`. **Master & Bugfix now point to the same commit** until they diverge again. This is a **fast-forward merge**.

```text
Before:  987fac ── 236ff ── 92faa ── 2456
                     ▲                 ▲
              HEAD→master            bugfix

After:   987fac ── 236ff ── 92faa ── 2456
                                       ▲
                               HEAD→master, bugfix
```

#### The two key concepts, visualized

```text
  RULE 1: you merge a BRANCH (all of its new commits), not individual commits
  RULE 2: the changes flow INTO the branch you are standing on (HEAD)

        git switch master     ← 1. stand on the RECEIVING branch
        git merge bugfix      ← 2. name the branch to bring IN

        bugfix  ──(its new commits)──▶  master
        (incoming)                      (receiving = HEAD)
```

#### ⚠️ Common mistake: merging in the wrong direction

| You wanted to | You typed (while still on `bugfix`) | What actually happened |
|---|---|---|
| Bring `bugfix` into `master` | `git merge master` | `master` was merged **into `bugfix`**, and `master` didn't change at all |

Always check which branch you're on (`git branch` or `git status`) **before** merging.

#### The three possible outcomes of a merge

| Situation | Result | Topic |
|---|---|---|
| The receiving branch has **no new commits** | **Fast-forward**: the pointer just moves forward | [3](#3-performing-a-fast-forward-merge) |
| Both branches have new commits, touching **different** lines | A **merge commit** is created automatically | [5](#5-generating-merge-commits) |
| Both branches changed the **same lines** | A **merge conflict**: you decide what to keep | [6](#6-oh-no-merge-conflicts), [7](#7-resolving-merge-conflicts) |

### 🔗 References

- `git merge` docs: <https://git-scm.com/docs/git-merge>

### 🖼️ Screenshots

![Merging](002-An_Introduction_To_Merging/Resources/001_merging.png)
![Two merging concepts](002-An_Introduction_To_Merging/Resources/002_merging.png)
![Merging made easy](002-An_Introduction_To_Merging/Resources/003_merging.png)
![Before fast-forward](002-An_Introduction_To_Merging/Resources/004_fast_forward_merge.png)
![After fast-forward](002-An_Introduction_To_Merging/Resources/005_fast_forward_merge.png)

---

## 3. Performing A Fast Forward Merge

> 📁 Folder: [003-Performing_A_Fast_Forward_Merge](003-Performing_A_Fast_Forward_Merge/)

### 📝 Notes

- A **fast-forward merge** happens when the receiving branch has **no new commits** since the other branch was created. Git just moves the pointer forward, and **no new commit** is created.
- The instructor demonstrates it in the terminal:

```bash
git switch -c bugfix
# ...make commits on bugfix...
git switch master
git merge bugfix        # "Fast-forward"
git branch -v           # Show branches and their last commit (both now at the same commit)
```

#### Step by step, with real output

```text
$ git switch -c bugfix
Switched to a new branch 'bugfix'

$ echo "fixed" >> app.js
$ git commit -am "Fix login bug"
[bugfix 92faa10] Fix login bug
 1 file changed, 1 insertion(+)

$ git switch master
Switched to branch 'master'

$ git merge bugfix
Updating 236ff3a..92faa10
Fast-forward                       ← no new commit, master just moves forward
 app.js | 1 +
 1 file changed, 1 insertion(+)

$ git branch -v
  bugfix 92faa10 Fix login bug
* master 92faa10 Fix login bug     ← both branches point to the same commit
```

#### Why it's called "fast-forward"

`master` is simply **behind** `bugfix` on the same line of history, so Git skips it ahead, like fast-forwarding a video:

```text
 Before:  A ── B ── C ── D
               ▲         ▲
            master     bugfix

 After:   A ── B ── C ── D
                         ▲
                  master, bugfix        (no new commit was created)
```

#### Cleaning up after the merge

```text
$ git branch --merged          # branches whose work is already in the current branch
  bugfix
* master

$ git branch -d bugfix         # safe delete: its commits now live in master
Deleted branch bugfix (was 92faa10).
```

#### Forcing a merge commit with `--no-ff`

Some teams always want a merge commit, so the history shows that a feature branch existed, even when a fast-forward was possible:

```text
 git merge --no-ff bugfix

 A ── B ────────────── M      ← master (M = merge commit)
       \             /
        C ──── D ───┘         ← bugfix
```

---

## 4. Visualizing Merges

> 📁 Folder: [004-Visualizing_Merges](004-Visualizing_Merges/)

### 📝 Notes

- The instructor shows the same fast-forward merge in **GitKraken**: the branch graph shows both branch labels on the same commit after the merge.
- In GitKraken you can also merge by **dragging one branch onto another** or right-clicking a branch → *Merge into current branch*.

#### GitKraken's graph after the fast-forward (simplified)

```text
   master  bugfix   ●  Fix login bug      ← both labels on the same commit
                    │
                    ●  Add homepage
                    │
                    ●  Initial commit
```

#### The same thing in the terminal

```text
Before the merge:
$ git log --oneline --graph --all
* 92faa10 (bugfix) Fix login bug
* 236ff3a (HEAD -> master) Add homepage
* 987fac1 Initial commit

After `git merge bugfix` (fast-forward):
$ git log --oneline --graph --all
* 92faa10 (HEAD -> master, bugfix) Fix login bug
* 236ff3a Add homepage
* 987fac1 Initial commit
```

And this is how a **merge commit** ([Topic 5](#5-generating-merge-commits)) looks in the graph:

```text
$ git log --oneline --graph --all
*   7c1e2d3 (HEAD -> master) Merge branch 'bugfix'
|\
| * 2456abc (bugfix) Fix footer
| * 92faa10 Fix login bug
* | f4faa01 Update README
|/
* 236ff3a Add homepage
* 987fac1 Initial commit
```

#### Reading the graph

| Symbol | Meaning |
|---|---|
| `*` | A commit |
| `\|` | A line of history continuing |
| `\` | A branch splitting off |
| `/` | A branch joining back in |
| `(HEAD -> master, bugfix)` | Where you are, plus every branch label that points at this commit |

---

## 5. Generating Merge Commits

> 📁 Folder: [005-Generating_Merge_Commits](005-Generating_Merge_Commits/)

### 📝 Notes

- **What if we add a commit on master** while working on a branch? (This happens all the time: a teammate merges something to master while you work on a branch.)
- Now the branches have **diverged**, so a fast-forward is impossible.
- Git creates a **merge commit** instead: a **new commit on master** that combines both histories. Git opens the editor and asks for a message (default: `Merge branch 'bugfix'`).
- 🔑 **A merge commit has TWO parent commits.**

```text
987fac ── 236ff ── f4faa ─────────── NEW COMMIT  ◀── HEAD → master
              └── 92faa ── 2456 ───────┘
                             ▲
                           bugfix
```

#### Step by step, with real output

```text
$ git switch master
$ echo "Contact us" >> footer.html
$ git commit -am "Update footer"            ← master moved on, so the branches diverged

$ git merge bugfix
  (the editor opens with the message "Merge branch 'bugfix'": save & close it)
Merge made by the 'ort' strategy.
 app.js | 1 +
 1 file changed, 1 insertion(+)
```

> 💡 Older Git versions print `Merge made by the 'recursive' strategy.` For you, it means exactly the same thing.

#### Proof that it has two parents

```text
$ git log -1
commit 7c1e2d3b9a8f7e6d5c4b3a2f1e0d9c8b7a6f5e4d (HEAD -> master)
Merge: f4faa01 2456abc                       ← the TWO parent commits
Author: Your Name <you@example.com>
Date:   Wed Jan 6 11:30:12 2021 +0530

    Merge branch 'bugfix'
```

```text
 parent 1: master's last commit (f4faa01) ──┐
                                            ├──▶ MERGE COMMIT (7c1e2d3)
 parent 2: bugfix's last commit (2456abc) ──┘
```

#### Skipping the editor

```bash
git merge bugfix --no-edit                     # accept the default "Merge branch 'bugfix'"
git merge bugfix -m "Merge bugfix: login and footer fixes"   # your own message
```

#### Fast-forward vs merge commit

| | Fast-forward | Merge commit |
|---|---|---|
| When | The receiving branch has no new commits | Both branches have new commits |
| New commit created? | No | Yes, with **two parents** |
| Editor opens? | No | Yes (default message `Merge branch '...'`) |
| Shape of the history | A straight line | Two lines that join (a "diamond") |
| Can conflicts happen? | No | Yes, if the same lines changed |

### 🖼️ Screenshots

![What if we add a commit on master?](005-Generating_Merge_Commits/Resources/001_merge_commits.png)
![Merge commit](005-Generating_Merge_Commits/Resources/002_merge_commits.png)

---

## 6. Oh No! Merge Conflicts!

> 📁 Folder: [006-Merge_Conflicts](006-Merge_Conflicts/)

### 📝 Notes

- Depending on the changes, Git may **not be able to merge automatically**. This is a **merge conflict**, which you must **resolve manually**. It usually happens when both branches changed the **same lines** of the same file.
- Git reports it in the console:

```text
CONFLICT (content): Merge conflict in blah.txt
Automatic merge failed; fix conflicts and then commit the result.
```

- Git also **edits the conflicting files** and adds **conflict markers**:

```text
<<<<<<< HEAD
I have 2 cats
I also have chickens
=======
I used to have a dog :(
>>>>>>> bug-fix
```

| Marker | Meaning |
|---|---|
| `<<<<<<< HEAD` | Start of **your current branch's** version |
| `=======` | Divider between the two versions |
| `>>>>>>> bug-fix` | End of the **incoming branch's** version |

#### Why a conflict happens

```text
                ┌── master:   line 1 → "I have 2 cats"
                │                      "I also have chickens"
 pets.txt ──────┤
 (line 1)       │
                └── bug-fix:  line 1 → "I used to have a dog :("

 Both branches changed the SAME line in different ways.
 Git can't know which version is right, so it stops and asks YOU.
```

#### What causes a conflict?

| Situation | Conflict? |
|---|---|
| Different files were changed | ❌ No, merged automatically |
| Same file, **different** lines | ❌ Usually not |
| Same file, **same** lines changed differently | ✅ Yes |
| One branch **deleted** a file that the other **modified** | ✅ Yes (`CONFLICT (modify/delete)`) |

#### What you see during a conflict

```text
$ git merge bug-fix
Auto-merging pets.txt
CONFLICT (content): Merge conflict in pets.txt
Automatic merge failed; fix conflicts and then commit the result.

$ git status
On branch master
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
        both modified:   pets.txt

no changes added to commit (use "git add" and/or "git commit -a")
```

> 💡 Git Bash shows the state in your prompt: `~/pets (master|MERGING)`. Don't panic. Nothing is lost; the merge is just **paused** until you finish it or abort it.

### 🖼️ Screenshots

![Heads Up! Merge conflicts](006-Merge_Conflicts/Resources/001_merge_conflicts.png)
![CONFLICT message](006-Merge_Conflicts/Resources/002_merge_conflicts.png)
![Conflict markers](006-Merge_Conflicts/Resources/003_merge_conflicts.png)
![Resolving Conflicts steps](006-Merge_Conflicts/Resources/004_merge_conflicts.png)

---

## 7. Resolving Merge Conflicts

> 📁 Folder: [007-Resolving_Merge_Conflicts](007-Resolving_Merge_Conflicts/)

### 📝 Notes

**Steps to resolve conflicts:**

1. Open the file(s) with merge conflicts.
2. Edit the file(s) to remove the conflicts. Decide which branch's content to keep, or keep both.
3. **Remove the conflict markers** (`<<<<<<<`, `=======`, `>>>>>>>`).
4. **Add** your changes and **commit**.

```bash
git status                    # See which files are in conflict ("both modified")
# ...edit the files and remove the markers...
git add <resolved-file>
git commit                    # Completes the merge (a merge commit)

git merge --abort             # Give up and go back to the state before the merge
```

> 💡 VS Code shows inline buttons: **Accept Current Change**, **Accept Incoming Change**, **Accept Both Changes**, **Compare Changes**.

#### The ways to resolve the example conflict

| Your choice | The file ends up as | VS Code button |
|---|---|---|
| Keep **yours** (current, `HEAD`) | `I have 2 cats` + `I also have chickens` | Accept Current Change |
| Keep **theirs** (incoming, `bug-fix`) | `I used to have a dog :(` | Accept Incoming Change |
| Keep **both** | All three lines | Accept Both Changes |
| Write something new | e.g. `I have 2 cats and chickens (I used to have a dog)` | *(edit by hand)* |

Whatever you choose, the final file must contain **no markers**, just the text you want.

#### VS Code's conflict view

```text
  Accept Current Change | Accept Incoming Change | Accept Both Changes | Compare Changes
  <<<<<<< HEAD (Current Change)          ← green: your branch (master)
  I have 2 cats
  I also have chickens
  =======
  I used to have a dog :(                ← blue: the branch being merged in (bug-fix)
  >>>>>>> bug-fix (Incoming Change)
```

#### Finishing the merge

```text
$ git add pets.txt                   # tells Git "I resolved this file"
$ git status
On branch master
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)

Changes to be committed:
        modified:   pets.txt

$ git commit                         # the editor opens with "Merge branch 'bug-fix'"
[master 5e6f7a8] Merge branch 'bug-fix'
```

#### Or back out completely

```bash
git merge --abort      # everything returns to how it was before `git merge`
```

#### ⚠️ Common mistakes

- **Leaving markers in the file:** a committed `<<<<<<<` breaks your code. Search for markers before `git add`, or run `git diff --check` (it reports `leftover conflict marker`).
- **Forgetting `git add`** after editing: the file stays "unmerged" until you add it.
- **Resolving in a hurry:** read both versions first. Often the right answer combines them.

#### 💡 How to get fewer conflicts

- Merge the main branch into your branch **often**, so the differences stay small.
- Keep branches **short-lived** and commits **atomic**.
- Talk to your team when two people need to edit the same file.

---

## 8. Merging Exercises

> 📁 Folder: [008-Merging_Exercises](008-Merging_Exercises/)

### 📝 Notes

Practice fast-forward merges, merge commits, and resolving conflicts.

#### Exercise checklist

- [ ] Create a branch, commit on it, switch back and merge it. You should see **Fast-forward**.
- [ ] Create another branch, commit on it **and** on `master`, then merge. That gives a **merge commit** (check it with `git log --oneline --graph`).
- [ ] Change the **same line** on two branches and merge them. Resolve the **conflict**, then `git add` and `git commit`.
- [ ] Start one more conflicting merge and practice `git merge --abort`.
- [ ] Delete the merged branches with `git branch -d`.

### 🔗 References

- 🏋️ Exercise instructions: [Git Merging Exercise (Notion)](https://plum-poppy-0ea.notion.site/Git-Merging-Exercise-0236a17f04c847159a38f5efa978ce2c)

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir pets && cd pets && git init
echo "I have a cat" > pets.txt
git add pets.txt && git commit -m "Add pets file"

# --- 1. Fast-forward merge ---
git switch -c add-fish
echo "I have a fish" >> pets.txt
git commit -am "Add fish"
git switch master
git merge add-fish                 # Fast-forward
git branch -d add-fish

# --- 2. Merge commit ---
git switch -c add-readme
echo "# Pets" > README.md
git add README.md && git commit -m "Add README"
git switch master
echo "I have a dog" >> pets.txt    # master moves on too, so the branches diverge
git commit -am "Add dog"
git merge add-readme --no-edit     # Merge made by the 'ort' strategy.

# --- 3. Merge conflict ---
git switch -c describe-cat
printf "I have a black cat\nI have a fish\nI have a dog\n" > pets.txt
git commit -am "Describe cat"
git switch master
printf "I have two cats\nI have a fish\nI have a dog\n" > pets.txt
git commit -am "Update cat count"
git merge describe-cat             # CONFLICT (content): Merge conflict in pets.txt

# Open pets.txt, make line 1 "I have two black cats", delete the 3 marker lines, then:
git add pets.txt
git commit --no-edit               # completes the merge with the default message

git log --oneline --graph --all
```

You should see something like:

```text
*   e5f6a7b (HEAD -> master) Merge branch 'describe-cat'
|\
| * d4e5f6a (describe-cat) Describe cat
* | c3d4e5f Update cat count
|/
*   b2c3d4e Merge branch 'add-readme'
|\
| * a1b2c3d (add-readme) Add README
* | 9f8e7d6 Add dog
|/
* 8e7d6c5 Add fish
* 7d6c5b4 Add pets file
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git merge <branch>` | Merge `<branch>` into the current branch |
| `git merge <branch> --no-edit` | Merge and accept the default merge message |
| `git merge <branch> -m "msg"` | Merge with your own message |
| `git merge --no-ff <branch>` | Always create a merge commit, even if a fast-forward is possible |
| `git merge --abort` | Cancel a conflicted merge and go back to before it |
| `git status` | See the conflicted files ("both modified") |
| `git add <file>` | Mark a conflict as resolved |
| `git commit` / `git commit --no-edit` | Finish the merge |
| `git diff --check` | Find leftover conflict markers |
| `git branch -v` | Branches with their latest commit |
| `git branch --merged` | Branches already merged into the current one |
| `git branch -d <branch>` | Delete a merged branch |
| `git log --oneline --graph --all` | See merges as a graph |

---

## ✅ Key Takeaways

1. You merge **branches**, always **into the branch you're on**: `git switch <receiver>`, then `git merge <giver>`.
2. If the receiving branch has no new commits → **fast-forward** (the pointer just moves; no new commit).
3. If both branches moved on → a **merge commit** with **two parents**.
4. The same lines changed on both sides → a **conflict**: edit the file, remove the markers, `git add`, `git commit`.
5. `git merge --abort` is your **undo button** while a merge is in progress.
6. Merge often and keep branches small to avoid painful conflicts.

---

[⬅️ Previous Section](../006-Working_With_Branches/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../008-Comparing_Changes_With_Git_Diff/README.md)
