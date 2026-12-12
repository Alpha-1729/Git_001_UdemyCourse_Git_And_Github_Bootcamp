# 🫙 009 - The Ins And Outs Of Stashing

[⬅️ Back to Course Home](../README.md)

Saving uncommitted work temporarily with `git stash`, getting it back with `pop` and `apply`, working with several stashes, and cleaning the stash up.

> 🎯 **By the end of this section you'll be able to:** park unfinished work without committing it, switch branches with a clean working directory, bring the work back with `pop` or `apply`, manage several stashes (list, show, apply a specific one), and clean up with `drop` and `clear`.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [Why We Need Git Stash](#2-why-we-need-git-stash)
3. [Stashing Basics: Git Stash Save & Pop](#3-stashing-basics-git-stash-save--pop)
4. [Practicing With Git Stash Apply](#4-practicing-with-git-stash-apply)
5. [Working With Multiple Stashes](#5-working-with-multiple-stashes)
6. [Dropping & Clearing The Stash](#6-dropping--clearing-the-stash)
7. [Stashing Exercise](#7-stashing-exercise)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Stashing](https://www.canva.com/design/DAEPsQa6BFE/uNs08sHSGN1XziSUt1BLHQ/view) *(link may no longer work)*
- 📄 Offline PDF: [008_Git_And_Github_Stashing.pdf](../000-Resources/001-Resources/Resources/008_Git_And_Github_Stashing.pdf)

---

## 2. Why We Need Git Stash

> 📁 Folder: [002-Why_We_Need_Stash](002-Why_We_Need_Stash/)

### 📝 Notes

- **Scenario:** you're on the `puppy` branch, you change `cat.py` and `dog.py`, but you **don't commit**. Then you need to switch back to `master`. What happens?
- One of two things:
  1. **Your changes come with you** to the destination branch (if there's no conflict). You probably didn't want that.
  2. **Git won't let you switch** if it detects potential conflicts:
     > *error: Your local changes to the following files would be overwritten by checkout. Please commit your changes or stash them before you switch branches.*
- Committing half-finished work just to switch branches creates unnecessary commits. **Stashing** solves this.

#### The situation

```text
  master   ●───●                     ← an urgent bug is reported here 🐞
                \
  puppy          ●───●               ← you're here, halfway through a feature
                      \
                       (cat.py, dog.py modified, NOT committed)

  "I need to switch to master NOW, but my work isn't ready to commit!"
```

#### Outcome 1: the changes follow you (probably not what you want)

```text
$ git switch master
M       cat.py                 ← your half-finished puppy work is now on master
Switched to branch 'master'
```

#### Outcome 2: Git blocks the switch

```text
$ git switch master
error: Your local changes to the following files would be overwritten by checkout:
        dog.py
Please commit your changes or stash them before you switch branches.
Aborting
```

#### Your options

| Option | Good when... | Downside |
|---|---|---|
| Commit the half-done work | It's a meaningful step anyway | Messy "WIP" commits in the history |
| **Stash it** | You'll be back soon and just need a clean working directory | Easy to forget stashes if you leave them for long |
| Carry the changes over | You really want them on the other branch | Mixes unrelated work |

> 💡 Think of the stash as a **drawer**: sweep your unfinished work off the desk into the drawer, do the urgent job, then take the work back out.

### 🖼️ Screenshots

![Uncommitted work: what happens when I switch back to master?](002-Why_We_Need_Stash/Resources/001_git_stash.png)
![Changes come with you, or Git blocks the switch](002-Why_We_Need_Stash/Resources/002_git_stash.png)

---

## 3. Stashing Basics: Git Stash Save & Pop

> 📁 Folder: [003-Stashing_Basics_Git_Stash_Save_And_Pop](003-Stashing_Basics_Git_Stash_Save_And_Pop/)

### 📝 Notes

- **Stashing:** Git gives you an easy way to **stash uncommitted changes** so you can come back to them later, **without making unnecessary commits**.
- **`git stash`** takes **all uncommitted changes (staged and unstaged)**, stashes them, and **reverts those changes in your working copy**, leaving a clean working directory.
  - You can also use `git stash save` (older syntax; `git stash push` is the modern form).
- **`git stash pop`** **removes the most recently stashed changes** from the stash and **re-applies them** to your working copy.

```bash
git stash                    # Stash all uncommitted changes (staged + unstaged)
git stash save               # Older equivalent
git stash pop                # Re-apply the latest stash AND remove it from the stash

# Name a stash so it's easy to find later
git stash push -m "my_stash_name"
git stash apply stash^{/my_stash_name}   # Apply a stash by searching its message
```

> 💡 By default untracked (new) files are **not** stashed. Use `git stash -u` to include them.

#### The stash round trip

```text
  WORKING DIRECTORY                    STASH
  (cat.py, dog.py changed)
          │
          │  git stash  ──────────────▶  stash@{0}: WIP on puppy: 3c4d5e6 Add puppy page
          ▼
  (clean: nothing to commit)
          │
          │  ...switch to master, fix the bug, commit, switch back to puppy...
          │
          │  git stash pop  ◀──────────  stash@{0} is re-applied, then removed
          ▼
  (cat.py, dog.py changed again: back where you were)
```

#### With real output

```text
$ git status -s
 M cat.py
 M dog.py

$ git stash
Saved working directory and index state WIP on puppy: 3c4d5e6 Add puppy page

$ git status
On branch puppy
nothing to commit, working tree clean          ← safe to switch branches now

$ git stash pop
On branch puppy
Changes not staged for commit:
        modified:   cat.py
        modified:   dog.py

Dropped refs/stash@{0} (b5f1a2c9d8e7f6a5b4c3d2e1f0a9b8c7d6e5f4a3)
```

> 💡 Changes that were **staged** come back as **unstaged** after `pop`. Use `git stash pop --index` if you want them restored to the staging area as well.

#### What gets stashed?

| Kind of change | `git stash` | `git stash -u` | `git stash -a` |
|---|---|---|---|
| Modified tracked files | ✅ | ✅ | ✅ |
| Staged changes | ✅ | ✅ | ✅ |
| New **untracked** files | ❌ | ✅ | ✅ |
| **Ignored** files (`.gitignore`) | ❌ | ❌ | ✅ |

#### Named and partial stashes

```text
$ git stash push -m "half-done puppy form"
Saved working directory and index state On puppy: half-done puppy form

$ git stash push -m "only the cat change" -- cat.py     ← stash just one file
```

> ℹ️ `git stash save "msg"` still works, but it has been deprecated since Git 2.16 in favor of `git stash push -m "msg"`.

### 🔗 References

- `git stash` docs: <https://git-scm.com/docs/git-stash>

### 🖼️ Screenshots

![Stashing](003-Stashing_Basics_Git_Stash_Save_And_Pop/Resources/001_stashing.png)
![git stash](003-Stashing_Basics_Git_Stash_Save_And_Pop/Resources/002_stashing.png)
![git stash pop](003-Stashing_Basics_Git_Stash_Save_And_Pop/Resources/003_stashing.png)

---

## 4. Practicing With Git Stash Apply

> 📁 Folder: [004-Git_Stash_Apply](004-Git_Stash_Apply/)

### 📝 Notes

- **`git stash apply`** applies whatever is stashed **without removing it from the stash**.
- Useful when you want to apply the same stashed changes to **multiple branches**.
- If applying causes a conflict, resolve it like a merge conflict.

```bash
git stash apply              # Apply the latest stash (it stays in the stash)
git stash apply 1            # Apply stash@{1}
git stash apply stash@{1}    # Same thing
```

| | `git stash pop` | `git stash apply` |
|---|---|---|
| Re-applies changes | ✅ | ✅ |
| Removes the stash afterwards | ✅ | ❌ (stays in the list) |

#### Applying the same stash to several branches

```text
                       git switch branch-a && git stash apply
                    ┌──────────────────────────────────────────▶  branch-a gets the changes
  stash@{0}  ───────┤
  (stays in         └──────────────────────────────────────────▶  branch-b gets them too
   the stash)          git switch branch-b && git stash apply

  When you're done:  git stash drop     (apply never removes it by itself)
```

#### When the stash conflicts

If the files changed since you stashed, `pop`/`apply` can hit a conflict:

```text
$ git stash pop
Auto-merging cat.py
CONFLICT (content): Merge conflict in cat.py
The stash entry is kept in case you need it again.
```

1. Fix the conflict markers in the file, exactly like a merge conflict ([Section 007](../007-Merging_Branches/README.md#7-resolving-merge-conflicts)).
2. `git add cat.py`, or just keep working.
3. Because of the conflict the stash was **not** removed: run `git stash drop` once you're happy.

> 💡 Rule of thumb: use **`pop`** for the usual "put it back" case, and **`apply`** when you might need the same changes again.

### 🖼️ Screenshots

![Stash Apply](004-Git_Stash_Apply/Resources/001_git_stash.png)

---

## 5. Working With Multiple Stashes

> 📁 Folder: [005-Working_With_Multiple_Stashes](005-Working_With_Multiple_Stashes/)

### 📝 Notes

- You can add **multiple stashes** onto the stack of stashes. They're kept **in the order you added them**. The newest is always `stash@{0}`.
- **`git stash list`** shows all stashes:

```text
$ git stash list
stash@{0}: WIP on master: 049d078 Create index file
stash@{1}: WIP on master: c264051 Revert "Add file_size"
stash@{2}: WIP on master: 21d80a5 Add number to log
```

- `git stash apply` assumes the **most recent** stash, but you can name a specific one:

```bash
git stash apply stash@{2}
```

> 💡 Honestly, keeping lots of stashes around gets confusing. Most people stash one thing at a time.

#### The stash is a stack

```text
  1st git stash  →  stash@{0}
  2nd git stash  →  the new one becomes stash@{0}, the older one moves down to stash@{1}

  ┌──────────────────────────────────────────────┐
  │ stash@{0}  WIP on master: 049d078 ...        │ ← newest: the default for
  ├──────────────────────────────────────────────┤   pop / apply / drop / show
  │ stash@{1}  WIP on master: c264051 ...        │
  ├──────────────────────────────────────────────┤
  │ stash@{2}  WIP on master: 21d80a5 ...        │ ← oldest
  └──────────────────────────────────────────────┘
```

> ⚠️ The numbers **shift**: after you `pop` or `drop` `stash@{0}`, the old `stash@{1}` becomes the new `stash@{0}`. Run `git stash list` again before using a number.

#### Peek inside a stash before applying it

```text
$ git stash show stash@{1}
 cat.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

$ git stash show -p stash@{1}      ← -p shows the full diff
```

#### Turn a stash into a branch

```bash
git stash branch puppy-form stash@{1}
# creates the branch "puppy-form" from the commit where you made the stash,
# switches to it, applies the stash and drops it (if it applied cleanly)
```

Handy when a stash no longer applies cleanly to the branch where you made it.

### 🖼️ Screenshots

![Stashing multiple times](005-Working_With_Multiple_Stashes/Resources/001_multiple_stash.png)
![Viewing stashes with git stash list](005-Working_With_Multiple_Stashes/Resources/002_multiple_stash.png)
![Applying specific stashes](005-Working_With_Multiple_Stashes/Resources/003_multiple_stash.png)

---

## 6. Dropping & Clearing The Stash

> 📁 Folder: [006-Dropping_And_Clearing_The_Stash](006-Dropping_And_Clearing_The_Stash/)

### 📝 Notes

```bash
git stash drop stash@{2}     # Delete one specific stash: git stash drop <stash-id>
git stash clear              # Delete ALL stashes
```

#### With real output

```text
$ git stash list
stash@{0}: WIP on master: 049d078 Create index file
stash@{1}: WIP on master: c264051 Revert "Add file_size"
stash@{2}: WIP on master: 21d80a5 Add number to log

$ git stash drop stash@{2}
Dropped stash@{2} (9c8b7a6f5e4d3c2b1a0f9e8d7c6b5a4f3e2d1c0b)

$ git stash drop                    ← no id = drops stash@{0}
Dropped refs/stash@{0} (1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b)

$ git stash clear                   ← no output and NO confirmation!
$ git stash list
$                                   ← empty
```

> ⚠️ `drop` and `clear` don't ask "are you sure?". Before deleting, check what's inside with `git stash show -p stash@{n}`. Recovering a dropped stash is possible only with advanced tools (`git fsck`), so don't count on it.

### 🖼️ Screenshots

![Dropping stashes](006-Dropping_And_Clearing_The_Stash/Resources/001_drop_stash.png)
![Clearing the stash](006-Dropping_And_Clearing_The_Stash/Resources/002_clear_stash.png)

---

## 7. Stashing Exercise

> 📁 Folder: [007-Stashing_Exercise](007-Stashing_Exercise/)

### 📝 Notes

Practice stashing changes, switching branches, and bringing the changes back with `pop` / `apply`.

#### Exercise checklist

- [ ] On a feature branch, modify a tracked file **and** create a new file. Run `git stash` and notice that the new file stays behind. Then try `git stash -u`.
- [ ] Switch to `master`, make a commit, and switch back.
- [ ] Use `git stash pop` and confirm that both changes are back.
- [ ] Make two different stashes with `git stash push -m "..."` and look at them with `git stash list` and `git stash show -p`.
- [ ] Apply the **older** one by its id (`stash@{1}`), then remove everything with `git stash clear`.

### 🔗 References

- 🏋️ Exercise instructions: [Stashing Exercise (Notion)](https://plum-poppy-0ea.notion.site/Stashing-Exercise-b6b4ac460c0a4798845de177fc1eb86d)

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir petshop && cd petshop && git init
echo "print('cat')" > cat.py
echo "print('dog')" > dog.py
git add . && git commit -m "Add cat and dog"

# Start a feature
git switch -c puppy
echo "print('puppy!')" >> dog.py
echo "print('kitten!')" >> cat.py
echo "TODO" > notes.txt              # a new, untracked file

# 🐞 An urgent bug on master! Park everything (including the new file):
git stash push -u -m "puppy work in progress"
git status                           # nothing to commit, working tree clean
git stash list                       # stash@{0}: On puppy: puppy work in progress

# Fix the bug on master
git switch master
echo "print('cat v2')" > cat.py
git commit -am "Fix cat bug"

# Back to the feature
git switch puppy
git stash pop                        # all 3 changes are back, and the stash is removed
git status -s                        #  M cat.py   M dog.py   ?? notes.txt
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git stash` / `git stash save` | Stash staged + unstaged changes, clean the working directory |
| `git stash push -m "name"` | Stash with a message |
| `git stash push -- <file>` | Stash only certain files |
| `git stash -u` | Also stash untracked files |
| `git stash -a` | Also stash untracked **and** ignored files |
| `git stash list` | List all stashes |
| `git stash show [-p] [stash@{n}]` | Summary (or full diff) of a stash |
| `git stash pop` | Apply the latest stash and remove it |
| `git stash pop --index` | Same, and also restore what was staged |
| `git stash apply [stash@{n}]` | Apply a stash and keep it |
| `git stash branch <name> [stash@{n}]` | Create a branch from a stash |
| `git stash drop stash@{n}` | Delete one stash |
| `git stash clear` | Delete all stashes |

---

## ✅ Key Takeaways

1. Stash = a temporary **drawer** for uncommitted work, so you can switch branches with a **clean working directory**.
2. `git stash` saves **staged + unstaged** changes. Add `-u` for **new files** (and `-a` for ignored files too).
3. **`pop`** = apply + remove. **`apply`** = apply and keep (handy for several branches).
4. Stashes form a **stack**: `stash@{0}` is always the newest, and the numbers shift as you pop or drop.
5. Name your stashes (`push -m`), peek before applying (`show -p`), and clean up (`drop`, `clear`).
6. Stashes are for **short breaks**. For anything longer, a real commit on your branch is safer.

---

[⬅️ Previous Section](../008-Comparing_Changes_With_Git_Diff/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../010-Undoing_Changes_And_Time_Traveling/README.md)
