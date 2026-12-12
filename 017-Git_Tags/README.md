# 🏷️ 017 - Git Tags: Marking Important Moments In History

[⬅️ Back to Course Home](../README.md)

What tags are, semantic versioning, and how to view, search, compare, create (lightweight and annotated), move, delete and push tags.

> 📄 Offline slides PDF: [015_Git_And_Github_Tags.pdf](../000-Resources/001-Resources/Resources/015_Git_And_Github_Tags.pdf)
>
> 🎯 **By the end of this section you'll be able to:** explain how tags differ from branches, version releases with semantic versioning, list, search and compare tags, create lightweight and annotated tags (on HEAD or on older commits), move and delete tags, and, most importantly, **push** them to GitHub.

---

## 📑 Topics

1. [The Idea Behind Git Tags](#1-the-idea-behind-git-tags)
2. [A Side Note On Semantic Versioning](#2-a-side-note-on-semantic-versioning)
3. [Viewing & Searching Tags](#3-viewing--searching-tags)
4. [Comparing Tags With Git Diff](#4-comparing-tags-with-git-diff)
5. [Creating Lightweight Tags](#5-creating-lightweight-tags)
6. [Creating Annotated Tags](#6-creating-annotated-tags)
7. [Tagging Previous Commits](#7-tagging-previous-commits)
8. [Replacing Tags With Force](#8-replacing-tags-with-force)
9. [Deleting Tags](#9-deleting-tags)
10. [IMPORTANT: Pushing Tags](#10-important-pushing-tags)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. The Idea Behind Git Tags

> 📁 Folder: [001-Idea_Behind_Git_Tags](001-Idea_Behind_Git_Tags/)

### 📝 Notes

- **Tags are pointers to particular points in Git history.** You can mark a moment in time with a tag. They're most often used to **mark version releases** (`v4.1.0`, `v4.1.1`, ...).
- Think of tags as **branch references that do NOT change**. Once created, a tag **always refers to the same commit**. It's just a **label for a commit**.
- **The two types:**
  - **Lightweight tags** are just a name/label pointing to a particular commit.
  - **Annotated tags** store **extra metadata**: the author's name and email, the date, and a tagging message (like a commit message).

#### Tags stay put, branches move

```text
              tag: v1.0.0                       tag: v1.1.0
              (never moves)                     (never moves)
                   │                                 │
                   ▼                                 ▼
 A ──── B ──── C ──── D ──── E ──── F ──── G ──── H ──── I
                                                         ▲
                                                        main   (moves forward with every new commit)
```

| | Branch | Tag |
|---|---|---|
| Points to | A commit | A commit |
| Moves when you commit? | ✅ Yes, it follows your work | ❌ No, fixed forever (unless forced) |
| Typical use | Ongoing work | Marking releases / milestones |
| Can you commit "on" it? | ✅ Yes | ❌ Checking it out gives a detached HEAD |
| Stored in | `.git/refs/heads/` | `.git/refs/tags/` |

#### Lightweight vs annotated

| | Lightweight | Annotated |
|---|---|---|
| Create with | `git tag v1.0.0` | `git tag -a v1.0.0 -m "..."` |
| What Git stores | Just a name pointing to a commit | A full **tag object**: tagger, date, message (can also be GPG-signed) |
| `git show` displays | Only the commit | Tagger + date + message, then the commit |
| Best for | Private / temporary bookmarks | **Public releases** (recommended) |

> 💡 You'll see how an annotated tag is stored as its own object in [Section 018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md).

### 🖼️ Screenshots

![Git tags: labels for commits](001-Idea_Behind_Git_Tags/Resources/001_tags.png)
![A v3.1.0 tag on master among other branches](001-Idea_Behind_Git_Tags/Resources/002_tags.png)
![The two types: lightweight and annotated](001-Idea_Behind_Git_Tags/Resources/003_tags.png)

---

## 2. A Side Note On Semantic Versioning

> 📁 Folder: [002-Note_On_Semantic_Versioning](002-Note_On_Semantic_Versioning/)

### 📝 Notes

- The **semantic versioning** spec defines a standard versioning system for software releases. It gives developers a consistent way to say **how big a change a release is**.
- A version is **three numbers separated by periods**: **`MAJOR.MINOR.PATCH`**, e.g. `2.4.1`.

| Release | Example | Meaning |
|---|---|---|
| **Initial** | `1.0.0` | Typically the first release |
| **Patch** | `1.0.1` | Bug fixes and other changes that **don't affect how the code is used**. No new features |
| **Minor** | `1.1.0` | **New features**, still **backwards compatible**. No breaking changes. Users don't need to rewrite their code |
| **Major** | `2.0.0` | **Significant changes that are no longer backwards compatible**. Features may be removed or changed substantially |

- Real projects use lots of tags. For example, the Bootstrap repo on GitHub shows **87 tags** next to its branches.

#### Which number do I bump?

```text
 Did the change BREAK backwards compatibility? ── yes ──▶ MAJOR   1.4.2 → 2.0.0
                 │ no
 Did it ADD a new feature? ────────────────────── yes ──▶ MINOR   1.4.2 → 1.5.0
                 │ no
 Is it only a BUG FIX? ────────────────────────── yes ──▶ PATCH   1.4.2 → 1.4.3
```

> ⚠️ When a number goes up, the numbers to its **right reset to 0**: `1.4.2` → minor bump → `1.5.0` (not `1.5.2`).

#### A release story

| Version | What happened |
|---|---|
| `1.0.0` | First public release of a "date-formatter" library |
| `1.0.1` | Fixed a bug with leap years |
| `1.1.0` | Added a new `formatRelative()` function |
| `1.1.1` | Fixed a typo in an error message |
| `2.0.0` | Renamed `format()` to `formatDate()`, so old code breaks |

#### Extras you'll see in the wild

| Form | Meaning |
|---|---|
| `0.y.z` | Initial development: anything may change at any time |
| `2.0.0-beta.1`, `2.0.0-rc.1` | Pre-releases (beta, release candidate) that come **before** `2.0.0` |
| `^1.4.2` (npm) | Accept any `1.x.y` from `1.4.2` up (new minors and patches, no new major) |
| `~1.4.2` (npm) | Accept only new patches: `1.4.x` |

### 🔗 References

- Semantic Versioning: <https://semver.org/>
- `git tag` docs: <https://git-scm.com/docs/git-tag>

### 🖼️ Screenshots

![Semantic versioning: 2.4.1](002-Note_On_Semantic_Versioning/Resources/001_semantic_versioning.png)
![Major . Minor . Patch](002-Note_On_Semantic_Versioning/Resources/002_semantic_versioning.png)
![Initial release 1.0.0](002-Note_On_Semantic_Versioning/Resources/003_semantic_versioning.png)
![Patch release 1.0.1](002-Note_On_Semantic_Versioning/Resources/004_semantic_versioning.png)
![Minor release 1.1.0](002-Note_On_Semantic_Versioning/Resources/005_semantic_versioning.png)
![Major release 2.0.0](002-Note_On_Semantic_Versioning/Resources/006_semantic_versioning.png)
![Tags on a GitHub repo (Bootstrap: 87 tags)](002-Note_On_Semantic_Versioning/Resources/007_semantic_versioning.png)

---

## 3. Viewing & Searching Tags

> 📁 Folder: [003-Viewing_And_Searching_Tags](003-Viewing_And_Searching_Tags/)

### 📝 Notes

```bash
git tag                  # List all tags in the repo
git tag -l "*beta*"      # Search: tags whose name includes "beta"
git tag -l "v17*"        # Tags starting with v17
```

- `git log --oneline` also shows tags next to commits, e.g. `(tag: v17.0.2)`.

#### What you'll see

```text
$ git tag -l "v17*"
v17.0.0
v17.0.0-rc.0
v17.0.1
v17.0.2

$ git log --oneline -3
07934ef (HEAD -> main, tag: v17.0.2) Fix typo in README
c1d2e3f Update changelog
696e736 (tag: v17.0.1) Fix event handler bug
```

#### More ways to look at tags

| Command | Shows |
|---|---|
| `git tag` | All tags, sorted **alphabetically** (so `v10.0.0` comes before `v9.0.0`!) |
| `git tag --sort=-v:refname` | Sorted by **version**, newest first |
| `git tag -n` | Tags with the first line of their annotation message |
| `git show v17.0.1` | The tag's details and its commit |
| `git describe` | The nearest tag to HEAD, e.g. `v17.0.2-3-g1a2b3c4` = "3 commits after v17.0.2" |

### 🖼️ Screenshots

![git tag lists all tags](003-Viewing_And_Searching_Tags/Resources/001_view_tags.png)
![git tag -l "*beta*" searches with a wildcard](003-Viewing_And_Searching_Tags/Resources/002_view_tags.png)

---

## 4. Comparing Tags With Git Diff

> 📁 Folder: [004-Comparing_Tags_With_Git_Diff](004-Comparing_Tags_With_Git_Diff/)

### 📝 Notes

- **Checking out tags:** `git checkout <tag>` shows the repo as it was at that tag. This puts you in **detached HEAD**.
- Tags work anywhere a commit reference does, including `git diff`:

```bash
git checkout 15.3.1                 # View the repo at tag 15.3.1 (detached HEAD)
git diff v17.0.0 v17.0.1            # Changes between two releases
git diff v17.0.0 v17.0.1 --stat     # Just a summary of changed files
```

#### "What changed in this release?"

```text
$ git diff v17.0.0 v17.0.1 --stat
 packages/react-dom/src/events/DOMPluginEventSystem.js | 12 +++++++-----
 packages/shared/ReactVersion.js                       |  2 +-
 2 files changed, 8 insertions(+), 6 deletions(-)

$ git log --oneline v17.0.0..v17.0.1      ← the list of commits between two releases
```

#### Fixing an old release: a branch from a tag

```text
                    v1.0.0
                      │
 main   A ── B ── C ── D ── E ── F                  ← main has moved on (unreleased work)
                       \
 hotfix-1.0.1           X                           ← fix the bug on top of the release
                        │
                      v1.0.1
```

```bash
git switch -c hotfix-1.0.1 v1.0.0     # a new branch that starts at the tag (no detached HEAD)
# ...fix the bug, commit...
git tag -a v1.0.1 -m "Fix leap-year bug"
```

> 💡 Tags work in almost every command that accepts a commit: `git show v1.0.0`, `git log v1.0.0..main`, `git restore --source v1.0.0 file.js`, `git checkout v1.0.0 -- file.js`...

### 🖼️ Screenshots

![Checking out tags: git checkout <tag>](004-Comparing_Tags_With_Git_Diff/Resources/001_tag_checkout.png)

---

## 5. Creating Lightweight Tags

> 📁 Folder: [005-Creating_Light_Weight_Tags](005-Creating_Light_Weight_Tags/)

### 📝 Notes

- `git tag <tagname>` creates a **lightweight tag**. By default it points to the commit **HEAD is referencing**.
- **One commit can carry several tags.**

```bash
git tag v17.0.2
git log --oneline       # 07934efc0 (tag: v17.0.2) fix typo in README
```

#### Under the hood

```text
$ git tag v17.0.2                         ← no output on success
$ cat .git/refs/tags/v17.0.2
07934efc0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a  ← a lightweight tag is literally just a commit hash in a file

$ git show v17.0.2                        ← shows only the commit (no tag info)
commit 07934efc0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a (HEAD -> main, tag: v17.0.2)
Author: Your Name <you@example.com>
...
```

### 🖼️ Screenshots

![Creating lightweight tags: git tag <tagname>](005-Creating_Light_Weight_Tags/Resources/001_light_weight_tags.png)
![git log shows (tag: v17.0.2)](005-Creating_Light_Weight_Tags/Resources/002_light_weight_tags.png)

---

## 6. Creating Annotated Tags

> 📁 Folder: [006-Creating_Annotated_Tags](006-Creating_Annotated_Tags/)

### 📝 Notes

- `git tag -a <tagname>` creates an **annotated tag**. Git opens your default editor and asks for a message.
- As with `git commit`, `-m` passes the message directly without opening the editor.
- `git show <tag>` shows the extra information: **tagger** (who created the tag), date and message, followed by the commit.

```bash
git tag -a v17.1.0                       # Opens the editor for a message
git tag -a v17.1.0 -m "Release 17.1.0"   # Message inline
git show v17.0.1                         # Tagger, date, message + the commit
```

#### What `git show` displays for an annotated tag

```text
$ git show v17.1.0
tag v17.1.0                                   ← the tag object
Tagger: Your Name <you@example.com>           ← who tagged it
Date:   Tue Mar 2 09:30:11 2021 +0530         ← when

Release 17.1.0: adds the new events API       ← the tag message

commit 07934efc0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a (HEAD -> main, tag: v17.1.0)   ← then the commit
Author: Your Name <you@example.com>
Date:   Mon Mar 1 18:02:45 2021 +0530

    Fix typo in README
...
```

> 💡 Use **annotated** tags for anything you publish. They record *who* released *what* and *when*, and commands like `git describe` and `git push --follow-tags` only consider annotated tags by default.

### 🖼️ Screenshots

![Annotated tags: git tag -a <tagname>](006-Creating_Annotated_Tags/Resources/001_annotated_tags.png)

---

## 7. Tagging Previous Commits

> 📁 Folder: [007-Tagging_Previous_Commits](007-Tagging_Previous_Commits/)

### 📝 Notes

- So far we've tagged the commit HEAD references. To tag an **older commit**, give its hash:

```bash
git tag <tagname> <commit-hash>              # Lightweight
git tag -a <tagname> <commit-hash>           # Annotated
git tag v17.0.0 696e736be
```

#### Example: you forgot to tag a release

```text
$ git log --oneline
07934ef (HEAD -> main) Fix typo in README
c1d2e3f Add dark mode
696e736 Prepare 1.0 release           ← this was the 1.0.0 release, but it was never tagged!
4b5a6c7 Initial commit

$ git tag -a v1.0.0 696e736 -m "Version 1.0.0"

$ git log --oneline
07934ef (HEAD -> main) Fix typo in README
c1d2e3f Add dark mode
696e736 (tag: v1.0.0) Prepare 1.0 release
4b5a6c7 Initial commit
```

> 💡 Relative references work too: `git tag v0.9.0 HEAD~3`.

### 🖼️ Screenshots

![Tagging previous commits: git tag <tagname> <commit>](007-Tagging_Previous_Commits/Resources/001_previous_commit_tag.png)

---

## 8. Replacing Tags With Force

> 📁 Folder: [008-Replacing_Tags_With_Force](008-Replacing_Tags_With_Force/)

### 📝 Notes

- Git refuses to reuse a tag that already points to a commit: `fatal: tag 'v17.0.3' already exists`.
- `-f` **forces** the tag through, moving it to a different commit:

```bash
git tag v17.0.3 696e736be -f      # Updated tag 'v17.0.3' (was 07027f93e)
```

#### Moving a tag

```text
 Before:                               After: git tag v17.0.3 696e736be -f

          v17.0.3                              v17.0.3
             │                                   │
             ▼                                   ▼
 ... ── 696e736 ── 07027f9 ── ...      ... ── 696e736 ── 07027f9 ── ...
```

```text
$ git tag v17.0.3 696e736be
fatal: tag 'v17.0.3' already exists

$ git tag v17.0.3 696e736be -f
Updated tag 'v17.0.3' (was 07027f93e)
```

> ⚠️ Only move tags that **you haven't pushed**. Other people's `git fetch` **won't** overwrite a tag they already have (`! [rejected] v17.0.3 -> v17.0.3 (would clobber existing tag)`), so different people end up with different "v17.0.3" releases. For a published release, make a **new version** (e.g. `v17.0.4`) instead.

### 🖼️ Screenshots

![Forcing tags: git tag -f <tagname>](008-Replacing_Tags_With_Force/Resources/001_force_tags.png)
![Moving v17.0.3 to another commit with -f](008-Replacing_Tags_With_Force/Resources/002_force_tags.png)

---

## 9. Deleting Tags

> 📁 Folder: [009-Deleting_Tags](009-Deleting_Tags/)

### 📝 Notes

```bash
git tag -d <tagname>                    # Delete a local tag
git push origin --delete <tagname>      # (Extra) delete it from the remote too
```

#### What you'll see

```text
$ git tag -d v17.0.3
Deleted tag 'v17.0.3' (was 696e736)

$ git push origin --delete v17.0.3
To github.com:you/repo.git
 - [deleted]         v17.0.3
```

- Deleting a tag **never deletes commits**. Only the label goes away.
- `git tag -d` only affects **your** repo. Teammates who already fetched the tag keep it until they delete it themselves.

### 🖼️ Screenshots

![Deleting tags: git tag -d <tagname>](009-Deleting_Tags/Resources/001_delete_tags.png)

---

## 10. IMPORTANT: Pushing Tags

> 📁 Folder: [010-Pushing_Tags](010-Pushing_Tags/)

### 📝 Notes

- ⚠️ **By default `git push` doesn't send tags** to remote servers.
- To push many tags at once, use `--tags`. This sends every tag the remote doesn't have yet.

```bash
git push --tags                 # Push all tags
git push origin <tag-name>      # Push a single tag
```

#### The classic "where is my tag?" moment

```text
$ git tag -a v1.0.0 -m "Version 1.0.0"
$ git push                       ← pushes commits... but NOT the tag
Everything up-to-date            ← and GitHub still shows "0 tags" 😕

$ git push origin v1.0.0         ← push it explicitly
To github.com:you/repo.git
 * [new tag]         v1.0.0 -> v1.0.0
```

| Command | Pushes |
|---|---|
| `git push origin v1.0.0` | One specific tag |
| `git push --tags` | **All** your tags, including old experiments you forgot about |
| `git push --follow-tags` | Your commits **plus** the annotated tags that point at them |

> 💡 Make `--follow-tags` the default: `git config --global push.followTags true`. Every normal `git push` then also sends the annotated release tags for the commits you push.

#### Tags on GitHub: Releases

- Pushed tags appear on GitHub under **Tags** (next to the branch selector).
- From a tag you can create a **GitHub Release**: a page with release notes and downloadable files (zip, binaries), e.g. `github.com/you/repo/releases/tag/v1.0.0`.

### 🖼️ Screenshots

![Pushing tags: git push --tags](010-Pushing_Tags/Resources/001_push_tags.png)

---

## 🧪 Full Hands-On Walkthrough

```bash
mkdir tag-lab && cd tag-lab && git init
echo "v1 code" > app.txt && git add . && git commit -m "First release"
git tag -a v1.0.0 -m "Version 1.0.0"                  # annotated release tag

echo "bug fix" >> app.txt && git commit -am "Fix crash on start"
git tag -a v1.0.1 -m "Version 1.0.1: crash fix"

echo "new feature" >> app.txt && git commit -am "Add export feature"
git tag v1.1.0-wip                                    # a lightweight, private bookmark

git tag                                               # v1.0.0  v1.0.1  v1.1.0-wip
git tag -n                                            # tags with their messages
git log --oneline                                     # (tag: ...) labels on the commits
git show v1.0.1                                       # tagger, date, message + commit
git diff v1.0.0 v1.0.1                                # what changed between the releases

git tag -d v1.1.0-wip                                 # remove the temporary tag
git tag -a v1.1.0 -m "Version 1.1.0: export feature"  # the real release tag

git checkout v1.0.0                                   # detached HEAD at the old release
git switch -                                          # back to the branch

# With a GitHub remote set up:
git push --follow-tags                                # commits + annotated tags
git push origin --delete v1.0.1                       # (only if you really must remove it remotely)
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git tag` | List tags (alphabetically) |
| `git tag -l "*beta*"` | Search tags with a wildcard |
| `git tag --sort=-v:refname` | List tags by version, newest first |
| `git tag -n` | List tags with their messages |
| `git checkout <tag>` | View the repo at a tag (detached HEAD) |
| `git switch -c <branch> <tag>` | Start a new branch from a tag |
| `git diff <tag1> <tag2>` | Compare two tags |
| `git log --oneline <tag1>..<tag2>` | Commits between two tags |
| `git tag <name>` | Lightweight tag on HEAD |
| `git tag -a <name> -m "msg"` | Annotated tag on HEAD |
| `git tag <name> <commit>` | Tag an older commit |
| `git tag -f <name> <commit>` | Move an existing tag |
| `git tag -d <name>` | Delete a tag |
| `git show <tag>` | Show tag details |
| `git describe` | Nearest annotated tag to HEAD |
| `git push --tags` / `git push origin <tag>` | Push all tags / one tag |
| `git push --follow-tags` | Push commits + their annotated tags |
| `git push origin --delete <tag>` | Delete a tag on the remote |

---

## ✅ Key Takeaways

1. A **tag** is a permanent label on a commit. Unlike a branch, it **doesn't move**.
2. **Lightweight** = just a name; **annotated** (`-a`) = a name + tagger, date and message. Use annotated tags for releases.
3. **Semantic versioning** `MAJOR.MINOR.PATCH`: breaking change → major, new feature → minor, bug fix → patch.
4. Tags work wherever a commit does: `checkout`, `diff`, `log`, `switch -c`.
5. Don't move or delete tags that others already have. Release a new version instead.
6. **`git push` does not push tags.** Use `git push origin <tag>`, `--tags` or `--follow-tags`.

---

[⬅️ Previous Section](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md)
