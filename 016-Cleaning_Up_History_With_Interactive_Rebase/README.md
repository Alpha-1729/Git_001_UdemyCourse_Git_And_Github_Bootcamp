# 🧹 016 - Cleaning Up History With Interactive Rebase

[⬅️ Back to Course Home](../README.md)

Using `git rebase -i` to rewrite, reword, reorder, squash, fix up and drop commits **before sharing them**.

> 📄 Offline slides PDF: [014_Git_And_Github_Rebasing.pdf](../000-Resources/001-Resources/Resources/014_Git_And_Github_Rebasing.pdf)
>
> 🎯 **By the end of this section you'll be able to:** open an interactive rebase for the last *n* commits, read the todo list, and use `reword`, `edit`, `squash`, `fixup`, `drop` and reordering to turn a messy series of "oops" commits into a clean, reviewable history, safely, before you push.

---

## 📑 Topics

1. [Introducing Interactive Rebase](#1-introducing-interactive-rebase)
2. [Fixing Up & Squashing Commits With Interactive Rebase](#2-fixing-up--squashing-commits-with-interactive-rebase)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Introducing Interactive Rebase

> 📁 Folder: [001-Introducing_Interactive_Rebase](001-Introducing_Interactive_Rebase/)

### 📝 Notes

- **Rewriting history:** sometimes you want to rewrite, delete, rename or even reorder commits (**before sharing them**). `git rebase` can do this.
- **Interactive rebase:** `git rebase -i` enters **interactive mode**, where you can edit commits, add files, drop commits, and so on.
  - You must say **how far back** you want to rewrite, e.g. `HEAD~4`.
  - You're **not rebasing onto another branch**. You're rebasing a series of commits onto the **HEAD they're already based on**.

```bash
git rebase -i HEAD~4      # Edit the last 4 commits
```

- **What now?** Git opens your editor (the `git-rebase-todo` file) with a list of commits (**oldest at the top**) and a list of commands. Change the word in front of each commit, then save and close:

| Command | Short | Meaning |
|---|---|---|
| `pick` | `p` | Use the commit |
| `reword` | `r` | Use the commit, but **edit the commit message** |
| `edit` | `e` | Use the commit, but **stop for amending** |
| `squash` | `s` | Use the commit, but **meld it into the previous commit** and combine both messages |
| `fixup` | `f` | Like squash, but **discard this commit's message** (keep the previous one) |
| `drop` | `d` | **Remove** the commit |

```text
pick f7f3f6d Change my name a bit          drop   f7f3f6d Change my name a bit
pick 310154e Update README          ──▶    pick   310154e Update README
pick a5f4a0d Add cat-file                  reword a5f4a0d Add cat-file
```

- Example from the lecture: change `pick` to **`reword`** on `cbee26b I added project files`, save, and Git opens another editor so you can type the new message.
- ⚠️ Rewritten commits get **new hashes**. Only do this on commits you **haven't pushed** (see [the golden rule](../015-Rebasing/README.md#3-the-golden-rule-when-not-to-rebase)).

#### The goal: from messy to clean

```text
 BEFORE (what really happened)                    AFTER (what you share)
 ─────────────────────────────                    ──────────────────────
 35a6c49 fix another navbar typo                  8e7f6d5 Add top navbar
 4f6d68d fix navbar typos                         1a2b3c4 Add Bootstrap
 71b0efb add top navbar                           5e1f2a3 Add project files
 923b820 my cat made this commit
 4c6cb28 whoops forgot to add bootstrap js script
 21acd17 add bootstrap
 cbee26b I added project files

 (both lists in git log order: newest at the top)
```

#### Which commits does `HEAD~4` include?

```text
  HEAD~4        HEAD~3        HEAD~2        HEAD~1        HEAD
  9ab3a0c ──── cbee26b ──── 2b23f4d ──── 4f6d68d ──── 71b0efb
  (the base,    └──────────── these 4 appear in the todo list ────────────┘
   NOT listed)
```

`HEAD~4` is the **base**: the last commit that stays untouched. Everything after it can be edited.

#### The todo file, exactly as Git shows it

```text
pick cbee26b I added project files            ← OLDEST at the top (the opposite of git log!)
pick 2b23f4d add top navbar
pick 4f6d68d fix navbar typos
pick 71b0efb add footer                       ← newest at the bottom

# Rebase 9ab3a0c..71b0efb onto 9ab3a0c (4 commands)
#
# Commands:
# p, pick <commit> = use commit
# r, reword <commit> = use commit, but edit the commit message
# e, edit <commit> = use commit, but stop for amending
# s, squash <commit> = use commit, but meld into previous commit
# f, fixup <commit> = like "squash" but keep only the previous
#                     commit's log message
# x, exec <command> = run command (the rest of the line) using shell
# b, break = stop here (continue rebase later with 'git rebase --continue')
# d, drop <commit> = remove commit
#
# These lines can be re-ordered; they are executed from top to bottom.
#
# If you remove a line here THAT COMMIT WILL BE LOST.
#
# However, if you remove everything, the rebase will be aborted.
```

#### Reword in action

```text
$ git rebase -i HEAD~4
  1st editor: change  "pick cbee26b I added project files"
                 to   "reword cbee26b I added project files"   → save & close
  2nd editor: change the message to "Add project files"        → save & close

[detached HEAD 5e1f2a3] Add project files
 Date: Mon Mar 1 10:12:44 2021 +0530
 3 files changed, 40 insertions(+)
Successfully rebased and updated refs/heads/my-feature.
```

> 💡 Only want to change the **most recent** commit's message? You don't need a rebase: `git commit --amend` ([Section 005](../005-Commits_In_Detail/README.md#8-fixing-mistakes-with-amend)).

#### `edit`: fixing an older commit

Forgot a file in a commit that's **three** commits back? Mark it with `edit`:

```text
$ git rebase -i HEAD~3                       (change "pick 2b23f4d" to "edit 2b23f4d")
Stopped at 2b23f4d...  add top navbar
You can amend the commit now, with

  git commit --amend

Once you are satisfied with your changes, run

  git rebase --continue

$ git add navbar.css                         ← the forgotten file
$ git commit --amend --no-edit               ← add it to THAT commit
$ git rebase --continue                      ← replay the remaining commits
Successfully rebased and updated refs/heads/my-feature.
```

#### Reordering

Just **move the lines** in the todo file. Commits are replayed from top to bottom. (If two commits touch the same lines, reordering can cause conflicts, which you resolve like any rebase conflict: [Section 015](../015-Rebasing/README.md#4-handling-conflicts--rebasing).)

### 🖼️ Screenshots

![Rewriting history with git rebase](001-Introducing_Interactive_Rebase/Resources/000_interactive_rebase.png)
![A muddied feature branch history](001-Introducing_Interactive_Rebase/Resources/001_interactive_rebase.png)
![Interactive rebase: git rebase -i HEAD~4](001-Introducing_Interactive_Rebase/Resources/002_interactive_rebase.png)
![What now? pick / reword / edit / fixup / drop](001-Introducing_Interactive_Rebase/Resources/003_interactive_rebase.png)
![git-rebase-todo: reword the first commit](001-Introducing_Interactive_Rebase/Resources/004_interactive_rebase.png)

---

## 2. Fixing Up & Squashing Commits With Interactive Rebase

> 📁 Folder: [002-Fixing_Up_And_Squashing_Commits_With_Interactive_Rebase](002-Fixing_Up_And_Squashing_Commits_With_Interactive_Rebase/)

### 📝 Notes

- **Squashing / fixing up:** merge small "oops" commits into the commit they belong to.

```bash
git rebase -i HEAD~9
```

```text
pick  21acd17 add bootstrap
fixup 4c6cb28 whoops forgot to add bootstrap js script   # Melded into "add bootstrap", its message discarded
pick  71b0efb add top navbar
fixup 4f6d68d fix navbar typos
fixup 35a6c49 fix another navbar typo
```

- **`fixup`** keeps the previous commit's message and throws away the current one.
- **`squash`** also combines the commits, but opens an editor so you can **combine or rewrite** both messages.
- **Dropping commits:** change `pick` to **`drop`** (or delete the line) to remove a commit entirely, e.g. `drop 923b820 my cat made this commit`.

#### What fixup does to the history

```text
 BEFORE                                         AFTER
 21acd17 add bootstrap              ─┐
 4c6cb28 whoops forgot ... js script ┘──fixup──▶ 1a2b3c4 add bootstrap       (one commit, both changes)
 71b0efb add top navbar             ─┐
 4f6d68d fix navbar typos            ├─fixup──▶ 8e7f6d5 add top navbar       (one commit, all 3 changes)
 35a6c49 fix another navbar typo    ─┘
```

A fixup/squash line always melds into the commit **directly above it** in the todo list, so the "oops" commit must be placed right **below** the commit it fixes.

#### `squash`: combining the messages

With `squash` instead of `fixup`, Git opens an editor with **both** messages so you can write the final one:

```text
# This is a combination of 2 commits.
# This is the 1st commit message:

add top navbar

# This is the commit message #2:

fix navbar typos
```

Edit it down to, for example, `Add top navbar`, then save and close.

| | `squash` | `fixup` |
|---|---|---|
| Combines the commit's **changes** into the previous one | ✅ | ✅ |
| Keeps this commit's **message** | ✅ (you edit the combined text) | ❌ (discarded) |
| Opens an editor | ✅ | ❌ |
| Best for | Two meaningful commits that belong together | "typo", "oops", "forgot a file" commits |

#### ⚠️ Common mistakes

- Putting `squash`/`fixup` on the **first** line: there's no previous commit to meld into, so Git refuses.
- Deleting **all** lines in the todo: the rebase is aborted (nothing changes).
- Forgetting the order: the todo list is **oldest first**, the opposite of `git log`.
- Rewriting commits you've **already pushed** → see [the golden rule](../015-Rebasing/README.md#3-the-golden-rule-when-not-to-rebase).

#### 💡 Pro tip: let Git mark the fixups for you

```bash
git commit --fixup 71b0efb          # creates a commit named "fixup! add top navbar"
git rebase -i --autosquash HEAD~5   # Git moves it under 71b0efb and marks it "fixup" automatically
```

#### Made a mess? Undo it

| When | Command |
|---|---|
| **During** the rebase | `git rebase --abort` (back to exactly how it was) |
| **Right after** it finished | `git reset --hard ORIG_HEAD` |
| Later | `git reflog`, find the pre-rebase commit, then `git reset --hard HEAD@{n}` ([Section 019](../019-Reflog_Retrieving_Lost_Work/README.md)) |

### 🖼️ Screenshots

![fixup: meld "whoops" commit into "add bootstrap"](002-Fixing_Up_And_Squashing_Commits_With_Interactive_Rebase/Resources/001_squash.png)
![drop: remove "my cat made this commit"](002-Fixing_Up_And_Squashing_Commits_With_Interactive_Rebase/Resources/001_drop.png)

---

## 🧪 Full Hands-On Walkthrough

Create a messy history on purpose, then clean it up:

```bash
mkdir cleanup-lab && cd cleanup-lab && git init
echo "base" > base.txt && git add . && git commit -m "Initial commit"

echo "bootstrap.css" > bootstrap.css && git add . && git commit -m "add bootstrap"
echo "bootstrap.js" > bootstrap.js  && git add . && git commit -m "whoops forgot to add bootstrap js script"
echo "<nav>Hoem</nav>" > nav.html    && git add . && git commit -m "add top navbar"
echo "<nav>Home</nav>" > nav.html    && git commit -am "fix navbar typos"
echo "meow" > cat.txt                && git add . && git commit -m "my cat made this commit"
git log --oneline                    # 6 commits, quite messy

git rebase -i HEAD~5
```

In the editor, change the todo list to:

```text
pick   <hash> add bootstrap
fixup  <hash> whoops forgot to add bootstrap js script
reword <hash> add top navbar
fixup  <hash> fix navbar typos
drop   <hash> my cat made this commit
```

Save & close. When the reword editor opens, change the message to `Add top navbar`, then save & close.

```text
$ git log --oneline
8e7f6d5 (HEAD -> master) Add top navbar
1a2b3c4 add bootstrap
0f1e2d3 Initial commit
```

The changes are all still there (`ls` shows `bootstrap.css`, `bootstrap.js`, `nav.html`), except for `cat.txt`, which was dropped.

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git rebase -i HEAD~n` | Interactively edit the last `n` commits |
| `git rebase -i <hash>` | Edit every commit **after** `<hash>` |
| `pick` / `reword` / `edit` | Keep / change the message / stop to amend |
| `squash` / `fixup` | Combine with the previous commit (keep both messages / keep only the previous one) |
| `drop` | Delete the commit |
| *(move lines)* | Reorder commits |
| `git commit --amend` + `git rebase --continue` | Fix a commit you stopped on with `edit` |
| `git commit --fixup <hash>` + `git rebase -i --autosquash ...` | Automatic fixup marking |
| `git rebase --abort` | Bail out and restore the original history |
| `git reset --hard ORIG_HEAD` | Undo a rebase that just finished |

---

## ✅ Key Takeaways

1. `git rebase -i HEAD~n` lets you **rewrite your last n commits**: reword, edit, squash, fixup, drop, reorder.
2. The todo list is **oldest first**. Change the word in front of each line, then save & close.
3. `fixup` = merge into the commit above and **discard** the message; `squash` = merge and **edit both** messages.
4. `edit` stops at a commit so you can amend it, then `git rebase --continue`.
5. Every rewritten commit gets a **new hash**, so only clean up commits you **haven't pushed** yet.
6. Mistakes are recoverable: `--abort` during, `ORIG_HEAD` or the reflog after.

---

[⬅️ Previous Section](../015-Rebasing/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../017-Git_Tags/README.md)
