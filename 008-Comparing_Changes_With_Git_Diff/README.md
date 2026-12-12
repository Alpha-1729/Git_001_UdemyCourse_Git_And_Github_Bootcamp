# 🔍 008 - Comparing Changes With Git Diff

[⬅️ Back to Course Home](../README.md)

Using `git diff` to compare the working directory, the staging area, commits, branches and individual files, and learning to read diff output line by line.

> 🎯 **By the end of this section you'll be able to:** read any diff (file headers, chunk headers, `+`/`-` lines), choose the right `git diff` variant for the question you're asking (unstaged? staged? everything since the last commit?), and compare files, branches and commits, both in the terminal and in a GUI.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [Introducing The Git Diff Command](#2-introducing-the-git-diff-command)
3. [A Guide To Reading Diffs](#3-a-guide-to-reading-diffs)
4. [Viewing Unstaged Changes](#4-viewing-unstaged-changes)
5. [Viewing Working Directory Changes](#5-viewing-working-directory-changes)
6. [Viewing Staged Changes](#6-viewing-staged-changes)
7. [Diffing Specific Files](#7-diffing-specific-files)
8. [Comparing Changes Across Branches](#8-comparing-changes-across-branches)
9. [Comparing Changes Across Commits](#9-comparing-changes-across-commits)
10. [Visualizing Diffs With GUIs](#10-visualizing-diffs-with-guis)
11. [Diff Exercise](#11-diff-exercise)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Git Diff](https://www.canva.com/design/DAEVUT6HslA/tbdbyITzamUidWfk-HcSug/view) *(link may no longer work)*
- 📄 Offline PDF: [007_Git_And_Github_Diff.pdf](../000-Resources/001-Resources/Resources/007_Git_And_Github_Diff.pdf)

---

## 2. Introducing The Git Diff Command

> 📁 Folder: [002-Introducing_The_Git_Diff_Command](002-Introducing_The_Git_Diff_Command/)

### 📝 Notes

- **`git diff`** shows **changes between commits, branches, files, the working directory and more**.
- It is informational only: it changes nothing. It's often used together with `git status` and `git log` to see what changed.
- Plain `git diff` (no options) lists every change in the working directory that is **NOT staged** for the next commit. It **compares the staging area and the working directory**.

#### The big picture: which diff compares what?

```text
 ┌───────────────────┐         ┌───────────────────┐         ┌───────────────────┐
 │ WORKING DIRECTORY │         │   STAGING AREA    │         │    LAST COMMIT    │
 │ (your files now)  │         │     (index)       │         │      (HEAD)       │
 └─────────┬─────────┘         └────┬─────────┬────┘         └─────────┬─────────┘
           │                        │         │                        │
           └─────── git diff ───────┘         └─── git diff --staged ──┘
           │                                                           │
           └───────────────────────── git diff HEAD ───────────────────┘
```

| Command | Compares | Answers the question... |
|---|---|---|
| `git diff` | Working directory ↔ staging area | "What have I changed but **not staged** yet?" |
| `git diff --staged` | Staging area ↔ last commit | "What **will go into** my next commit?" |
| `git diff HEAD` | Working directory ↔ last commit | "What have I changed **in total** since my last commit?" |
| `git diff A..B` | Branch/commit `A` ↔ branch/commit `B` | "How do these two versions differ?" |

> 💡 **No output = no differences** for that comparison. Long diffs open in the pager: scroll with `Space` / arrow keys, quit with `q`. In the terminal, removed lines are **red** and added lines are **green**.

### 🔗 References

- `git diff` docs: <https://git-scm.com/docs/git-diff>

### 🖼️ Screenshots

![Git Diff](002-Introducing_The_Git_Diff_Command/Resources/001_git_diff.png)
![git diff compares staging area and working directory](002-Introducing_The_Git_Diff_Command/Resources/002_git_diff.png)

---

## 3. A Guide To Reading Diffs

> 📁 Folder: [003-A_Guide_To_Reading_Diffs](003-A_Guide_To_Reading_Diffs/)

### 📝 Notes

**Example:** `rainbow.txt` in the last commit contains `red, orange, yellow, green, blue, purple`. The new version replaces `purple` with `indigo` and `violet`.

```diff
diff --git a/rainbow.txt b/rainbow.txt
index 72d1d5a..f2c8117 100644
--- a/rainbow.txt
+++ b/rainbow.txt
@@ -3,4 +3,5 @@ orange
 yellow
 green
 blue
-purple
+indigo
+violet
```

| Part | Example | Meaning |
|---|---|---|
| **Compared files** | `diff --git a/rainbow.txt b/rainbow.txt` | The two versions being compared. Git calls one **file A** and the other **file B** (they're usually the same file at two points in time). |
| **File metadata** | `index 72d1d5a..f2c8117 100644` | You can usually ignore it. The first two values are the **hashes** of the two file versions; the last is the internal **file mode**. |
| **Markers** | `--- a/rainbow.txt`<br>`+++ b/rainbow.txt` | File A is shown with `-`, file B with `+`. |
| **Chunk header** | `@@ -3,4 +3,5 @@` | Each chunk starts with a header between `@@` and `@@`. From file a, **4 lines** are shown **starting at line 3**. From file b, **5 lines** are shown **starting at line 3**. |
| **Changes** | `-purple`<br>`+indigo` | Every changed line is marked with `+` or `-`. Lines beginning with `-` come from **file A**; lines beginning with `+` come from **file B**. |

- **Chunks:** a diff does **not** show the whole file, only the portions ("chunks") that changed. Each chunk also includes a few **unchanged lines before and after** the change for context.
- One file can have **several chunks** (e.g. `@@ -22,6 +22,10 @@` and `@@ -63,8 +67,12 @@` in `style/main.css`).
- A **new file** shows `--- /dev/null` (file A doesn't exist) and a header like `@@ -0,0 +1 @@`.

#### The same diff, annotated

```text
diff --git a/rainbow.txt b/rainbow.txt    ← 1. the two versions: a = before, b = after
index 72d1d5a..f2c8117 100644             ← 2. metadata (hashes + file mode): ignore it
--- a/rainbow.txt                         ← 3. lines from file a will be marked with -
+++ b/rainbow.txt                         ←    lines from file b will be marked with +
@@ -3,4 +3,5 @@ orange                    ← 4. chunk header (decoded below)
 yellow                                   ← 5. context lines: unchanged, start with a SPACE
 green
 blue
-purple                                   ← 6. removed: only in file a
+indigo                                   ←    added: only in file b
+violet
```

#### Decoding the chunk header

```text
   @@ -3,4 +3,5 @@ orange
       │ │  │ │     └── a hint: the nearest line ABOVE this chunk (not a change)
       │ │  │ └──────── 5 lines shown from file b ...
       │ │  └────────── ... starting at line 3 of file b
       │ └───────────── 4 lines shown from file a ...
       └─────────────── ... starting at line 3 of file a

   file a (before)            file b (after)
   1 red                      1 red
   2 orange                   2 orange
   3 yellow   ┐               3 yellow   ┐
   4 green    │ 4 lines       4 green    │
   5 blue     │ shown         5 blue     │ 5 lines shown
   6 purple   ┘               6 indigo   │
                              7 violet   ┘
```

#### Line prefixes at a glance

| Line starts with | Meaning |
|---|---|
| `-` | The line exists only in file **a** (removed) |
| `+` | The line exists only in file **b** (added) |
| ` ` (a space) | Context: unchanged, shown to help you find your place |
| `\ No newline at end of file` | The last line has no line break at the end (harmless) |

> 💡 A **modified** line appears as a `-` line (the old version) followed by a `+` line (the new version). For prose, `git diff --word-diff` highlights only the changed **words**: `My favorite color is [-blue-]{+green+}.`

### 🖼️ Screenshots

![Reading diffs: the example](003-A_Guide_To_Reading_Diffs/Resources/001_reading_diffs.png)
![Compared files](003-A_Guide_To_Reading_Diffs/Resources/002_reading_diffs.png)
![File metadata](003-A_Guide_To_Reading_Diffs/Resources/003_reading_diffs.png)
![Markers](003-A_Guide_To_Reading_Diffs/Resources/004_reading_diffs.png)
![Markers detail](003-A_Guide_To_Reading_Diffs/Resources/005_reading_diffs.png)
![Chunks](003-A_Guide_To_Reading_Diffs/Resources/006_reading_diffs.png)
![Multiple chunks](003-A_Guide_To_Reading_Diffs/Resources/007_reading_diffs.png)
![Chunk header](003-A_Guide_To_Reading_Diffs/Resources/008_reading_diffs.png)
![Chunk header: file a vs file b](003-A_Guide_To_Reading_Diffs/Resources/009_reading_diffs.png)
![Changes marked with + and -](003-A_Guide_To_Reading_Diffs/Resources/010_reading_diffs.png)

---

## 4. Viewing Unstaged Changes

> 📁 Folder: [004-View_Unstaged_Changes](004-View_Unstaged_Changes/)

### 📝 Notes

- With no options, `git diff` lists all changes in the working directory that are **not staged** for the next commit.
- Once you `git add` a file, its changes **disappear** from plain `git diff`.

```bash
git diff      # Unstaged changes (staging area vs working directory)
```

#### Watch the changes "move"

```text
$ echo "violet" >> rainbow.txt
$ git diff
diff --git a/rainbow.txt b/rainbow.txt
index 72d1d5a..e3f1c27 100644
--- a/rainbow.txt
+++ b/rainbow.txt
@@ -4,3 +4,4 @@ yellow
 green
 blue
 purple
+violet

$ git add rainbow.txt
$ git diff
$                        ← empty: nothing is unstaged any more
$ git diff --staged      ← the change now shows up HERE (Topic 6)
```

> ⚠️ `git diff` **never shows brand-new untracked files**, because they aren't in the staging area yet. Check `git status` for those, or `git add` them and use `git diff --staged`.

### 🖼️ Screenshots

![git diff: unstaged changes](004-View_Unstaged_Changes/Resources/001_git_diff.png)

---

## 5. Viewing Working Directory Changes

> 📁 Folder: [005-Viewing_Working_Directory_Changes](005-Viewing_Working_Directory_Changes/)

### 📝 Notes

- **`git diff HEAD`** lists **all changes in the working tree since your last commit**, both **staged and unstaged**.

```bash
git diff HEAD
```

- For a **newly added file**, the output shows `new file mode 100644` and `--- /dev/null`. There was no "file A" before.

#### One staged change + one unstaged change

```bash
git add colors.txt            # change 1: staged
echo "todo" >> notes.txt      # change 2: NOT staged

git diff                      # → shows only notes.txt    (unstaged)
git diff --staged             # → shows only colors.txt   (staged)
git diff HEAD                 # → shows BOTH files        (everything since the last commit)
```

#### What a new file looks like

```text
$ echo "hello" > greeting.txt
$ git add greeting.txt
$ git diff HEAD
diff --git a/greeting.txt b/greeting.txt
new file mode 100644                 ← the file is brand new
index 0000000..ce01362               ← 0000000 = "nothing" before
--- /dev/null                        ← there was no file a
+++ b/greeting.txt
@@ -0,0 +1 @@                        ← 0 lines before; 1 line now
+hello
```

### 🖼️ Screenshots

![git diff HEAD](005-Viewing_Working_Directory_Changes/Resources/001_git_diff.png)
![New file shown as /dev/null](005-Viewing_Working_Directory_Changes/Resources/002_git_diff.png)

---

## 6. Viewing Staged Changes

> 📁 Folder: [006-View_Staged_Changes](006-View_Staged_Changes/)

### 📝 Notes

- **`git diff --staged`** (or **`--cached`**, an alias) lists the changes **between the staging area and your last commit**.
- 💬 *"Show me what will be included in my commit if I run `git commit` right now."*

```bash
git diff --staged
git diff --cached     # same thing
```

#### A good habit: review before you commit

```text
 edit files ──▶ git add ──▶ git diff --staged ──▶ looks right? ──▶ git commit
                                    │
                                    └── something wrong? ──▶ git restore --staged <file>
                                                             (unstage it, Section 010)
```

- This catches leftover debug code, `console.log`s, passwords and unrelated changes **before** they end up in history.
- `git commit -v` (verbose) shows the same staged diff at the bottom of the commit message editor, so you can review while you write the message. Those lines are not part of the message.

### 🖼️ Screenshots

![git diff --staged / --cached](006-View_Staged_Changes/Resources/001_git_diff.png)

---

## 7. Diffing Specific Files

> 📁 Folder: [007-Diffing_Specific_Files](007-Diffing_Specific_Files/)

### 📝 Notes

- Give `git diff` one or more filenames to limit the output to those files.

```bash
git diff HEAD [filename]
git diff --staged [filename]

# Example: several files at once
git diff HEAD style/main.css index.html
```

#### Getting a summary instead of the full diff

```text
$ git diff HEAD --stat
 index.html     |  4 +++-
 style/main.css | 12 ++++++++----
 2 files changed, 11 insertions(+), 5 deletions(-)

$ git diff HEAD --name-only
index.html
style/main.css
```

| Option | Shows |
|---|---|
| `git diff <file>` | Unstaged changes in one file |
| `git diff -- <file>` | Same; the `--` makes it clear that `<file>` is a file name, not a branch |
| `git diff --stat` | One summary line per file (`+`/`-` counts) |
| `git diff --name-only` | Only the names of the changed files |
| `git diff -- '*.css'` | Only files that match a pattern |

> 💡 If a file and a branch have the same name (e.g. both called `main`), Git can't tell which one you mean. `git diff -- main` makes it clear: the part after `--` is always a file.

### 🖼️ Screenshots

![Diff-ing specific files](007-Diffing_Specific_Files/Resources/001_git_diff.png)

---

## 8. Comparing Changes Across Branches

> 📁 Folder: [008-Comparing_Changes_Across_Branches](008-Comparing_Changes_Across_Branches/)

### 📝 Notes

- **`git diff branch1..branch2`** lists the changes **between the tips** of `branch1` and `branch2`.
- A space works too. Order matters: swapping the branches swaps `+` and `-`.

```bash
git diff master..branch2
git diff master branch2      # same result
```

#### Order matters

```text
 git diff master..feature   →  "what would I have to do to turn master INTO feature?"
                                lines only on feature  = +   lines only on master = -

 git diff feature..master   →  the exact same changes, with + and - swapped
```

#### Two dots vs three dots (bonus)

```text
                C ─── D           ← feature
               /
  A ─── B ─── E ─── F             ← master

  git diff master..feature    compares F with D  (tip vs tip; master's new work E, F
                                                  shows up as "removed")
  git diff master...feature   compares B with D  (ONLY what feature changed since it
                                                  branched off: what a pull request shows)
```

#### Handy combinations

```bash
git diff master..feature --stat          # which files differ between the branches
git diff master..feature -- index.html   # one file only
git diff master...feature                # just the work done on feature
```

### 🖼️ Screenshots

![Comparing branches](008-Comparing_Changes_Across_Branches/Resources/001_git_diff.png)

---

## 9. Comparing Changes Across Commits

> 📁 Folder: [009-Comparing_Changes_Across_Commits](009-Comparing_Changes_Across_Commits/)

### 📝 Notes

- To compare two commits, give `git diff` their **commit hashes** (find them with `git log --oneline`).

```bash
git diff commit1..commit2
git diff 4a9da7b..2912870

git diff HEAD HEAD~1         # Last commit vs the one before it
```

#### Naming commits relative to HEAD

```text
   HEAD~3 ──── HEAD~2 ──── HEAD~1 ──── HEAD
  (a1b2c3d)   (d4e5f6a)   (4a9da7b)   (2912870)   ← master
                                       newest
```

| Command | Shows |
|---|---|
| `git diff HEAD~1 HEAD` | What the **last commit** changed (additions shown as `+`) |
| `git diff HEAD HEAD~1` | The same changes **reversed** (additions shown as `-`) |
| `git diff HEAD~3 HEAD` | Everything that changed in the last 3 commits combined |
| `git show HEAD` | The last commit's message **plus** its diff |
| `git show 4a9da7b` | Any commit's message plus its diff |

> 💡 Put the **older** commit first and the **newer** one second, and `+` lines mean "added since then", which is usually what you want.

### 🖼️ Screenshots

![Comparing commits](009-Comparing_Changes_Across_Commits/Resources/001_git_diff.png)

---

## 10. Visualizing Diffs With GUIs

> 📁 Folder: [010-Visualizing_Diffs_With_Guis](010-Visualizing_Diffs_With_Guis/)

### 📝 Notes

- In **GitKraken**, click a changed file to see its diff. Removed lines are shown in red, added lines in green.
- **Shift-click two commits** in the graph to see the diff between them.
- **Hunk view** shows each chunk ("hunk") separately with **Discard Hunk** / **Stage Hunk** buttons, so you can stage part of a file. You can also switch between *File View* and *Diff View*.

#### GitKraken's hunk view (simplified)

```text
 ┌─ style/main.css ───────────────────────────── [File View] [Diff View] ─┐
 │ @@ -22,6 +22,10 @@                        [Discard Hunk] [Stage Hunk]  │
 │   22    .navbar {                                                      │
 │ - 23      color: red;                        (red background)          │
 │ + 23      color: blue;                       (green background)        │
 │ + 24      padding: 1rem;                     (green background)        │
 │   25    }                                                              │
 └────────────────────────────────────────────────────────────────────────┘
   Stage Hunk   = git add -p, answering "y" for this hunk
   Discard Hunk = throw away just this change (careful: it can't be undone)
```

#### VS Code works too

- **Source Control** panel (`Ctrl+Shift+G`) → click a changed file → a **side-by-side** diff opens (old on the left, new on the right).
- Use VS Code as Git's diff tool for `git difftool`:

```bash
git config --global diff.tool vscode
git config --global difftool.vscode.cmd 'code --wait --diff $LOCAL $REMOTE'
git difftool            # opens each changed file in VS Code's diff view
```

### 🖼️ Screenshots

![Diff between multiple commits in GitKraken](010-Visualizing_Diffs_With_Guis/Resources/001_git_diff_multiple_commits.gif)
![GitKraken hunk view](010-Visualizing_Diffs_With_Guis/Resources/002_hunk_view.png)

---

## 11. Diff Exercise

> 📁 Folder: [011-Diff_Exercise](011-Diff_Exercise/)

### 📝 Notes

Practice `git diff`, `git diff HEAD`, `git diff --staged`, and comparing branches and commits.

#### Exercise checklist

- [ ] Modify a tracked file and read the output of `git diff`. Point out the chunk header and the `+`/`-` lines.
- [ ] Stage the change: `git diff` is now empty, and `git diff --staged` shows it.
- [ ] Make a second, unstaged change and compare `git diff`, `git diff --staged` and `git diff HEAD`.
- [ ] Create a branch, commit something different on it, and compare it with `git diff master..<branch>`.
- [ ] Compare two commits from `git log --oneline` with `git diff <old>..<new>`.

### 🔗 References

- 🏋️ Exercise instructions: [Git Diff Exercise (Notion)](https://plum-poppy-0ea.notion.site/Git-Diff-Exercise-f7829bd2783940cea14239022a6c37a9)

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir rainbow && cd rainbow && git init
printf "red\norange\nyellow\ngreen\nblue\npurple\n" > rainbow.txt
git add rainbow.txt && git commit -m "Add rainbow colors"

# 1. Unstaged change
sed -i.bak 's/purple/indigo/' rainbow.txt && rm rainbow.txt.bak
echo "violet" >> rainbow.txt
git diff                         # -purple  +indigo  +violet

# 2. Stage it: the change moves from `git diff` to `git diff --staged`
git add rainbow.txt
git diff                         # (empty)
git diff --staged                # the same -/+ lines

# 3. Add an unstaged change on top
echo "Colors of the rainbow" > README.md
git add README.md
echo "(ROYGBIV)" >> README.md    # this line is NOT staged
git diff HEAD --stat             # both files, everything since the last commit
git commit -m "Update rainbow colors and add README"

# 4. Compare branches
git switch -c pastel
echo "pastel pink" >> rainbow.txt
git commit -am "Add pastel pink"
git diff master..pastel          # +pastel pink
git diff pastel..master          # -pastel pink (reversed)

# 5. Compare commits
git log --oneline
git diff HEAD~2 HEAD --stat      # everything from the first commit to now
git show HEAD                    # the last commit's message + diff
```

---

## 🧾 Quick Reference

| Command | Compares |
|---|---|
| `git diff` | Working directory ↔ staging area (unstaged changes) |
| `git diff HEAD` | Working directory ↔ last commit (staged + unstaged) |
| `git diff --staged` / `--cached` | Staging area ↔ last commit |
| `git diff HEAD <file>` | One file only |
| `git diff branch1..branch2` | Tips of two branches |
| `git diff branch1...branch2` | What `branch2` changed since it split from `branch1` |
| `git diff commit1..commit2` | Two commits |
| `git diff HEAD~1 HEAD` | What the last commit changed |
| `git show <commit>` | One commit's message + diff |
| `git diff --stat` / `--name-only` | Summary / file names only |
| `git diff --word-diff` | Word-level changes (good for prose) |
| `git difftool` | Open the diff in a visual tool |

---

## ✅ Key Takeaways

1. `git diff` is **read-only**: it never changes anything, so use it freely.
2. Three everyday views: `git diff` (**unstaged**), `git diff --staged` (**about to be committed**), `git diff HEAD` (**everything** since the last commit).
3. Read a diff by its parts: **file a/b**, **chunk header** `@@ -start,count +start,count @@`, then `-` (removed), `+` (added) and context lines.
4. Compare **any two versions**: branches (`a..b`), commits (`hash1..hash2`, `HEAD~1 HEAD`), and limit to files with `-- <file>`.
5. **Order matters**: put the older version first, so `+` means "added".
6. Make `git diff --staged` part of your routine **before every commit**.

---

[⬅️ Previous Section](../007-Merging_Branches/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../009-Ins_And_Outs_Of_Stashing/README.md)
