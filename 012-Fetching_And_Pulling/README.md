# 🔄 012 - Fetching & Pulling

[⬅️ Back to Course Home](../README.md)

Remote tracking branches, working with remote branches locally, and getting changes from GitHub with `git fetch` and `git pull`.

> 📄 Offline slides PDF: [011_Git_And_Github_FetchAndPull.pdf](../000-Resources/001-Resources/Resources/011_Git_And_Github_FetchAndPull.pdf)
>
> 🎯 **By the end of this section you'll be able to:** explain what `origin/master` really is, read "ahead / behind / diverged" in `git status`, work locally on branches that exist on GitHub, download changes safely with `git fetch`, integrate them with `git pull`, and handle pull conflicts and the "divergent branches" message.

---

## 📑 Topics

1. [Remote Tracking Branches: WTF Are They?](#1-remote-tracking-branches-wtf-are-they)
2. [Checking Out Remote Tracking Branches](#2-checking-out-remote-tracking-branches)
3. [Working With Remote Branches](#3-working-with-remote-branches)
4. [Git Fetch: The Basics](#4-git-fetch-the-basics)
5. [Git Pull: The Basics](#5-git-pull-the-basics)
6. [Git Pull & Merge Conflicts / An Even Easier Syntax](#6-git-pull--merge-conflicts--an-even-easier-syntax)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Remote Tracking Branches: WTF Are They?

> 📁 Folder: [001-Remote_Tracking_Branches](001-Remote_Tracking_Branches/)

### 📝 Notes

- After cloning, your machine has a local `master` **and** a **remote tracking branch** `origin/master`.
- **`origin/master`** is a reference to the state of the `master` branch **on the remote**. You can't move it yourself. It's like a bookmark pointing to the **last known commit** on `master` on `origin`.
- 💬 *"At the time you last communicated with this remote repository, here is where branch x was pointing."*
- They follow the pattern **`<remote>/<branch>`**:
  - `origin/master` → the `master` branch on the remote named `origin`.
  - `upstream/logoRedesign` → the `logoRedesign` branch on the remote named `upstream` (another common remote name).

```bash
git branch -r     # List remote tracking branches the local repo knows about, e.g. origin/master
git branch -a     # List local AND remote branches
```

#### Three "masters" to keep apart

```text
      GITHUB (origin)                             YOUR COMPUTER
  ┌───────────────────────┐        ┌─────────────────────────────────────────────────┐
  │ master  → C           │        │ origin/master → C    bookmark: "the last time I │
  │ (the real one, on     │        │                      checked, GitHub's master   │
  │  GitHub's server)     │        │                      was at C" (read-only)      │
  │                       │        │                                                 │
  │                       │        │ master        → C    YOUR branch: moves when    │
  │                       │        │                      YOU commit                 │
  └───────────────────────┘        └─────────────────────────────────────────────────┘
```

| | `master` (local) | `origin/master` (remote tracking) |
|---|---|---|
| What it is | Your own branch | A read-only bookmark of GitHub's `master` |
| Moves when... | **You** commit, merge, reset | Git **talks to GitHub**: `fetch`, `pull`, `push` |
| Can you commit on it? | ✅ Yes | ❌ No (checking it out gives a detached HEAD) |

#### What you'll see

```text
$ git branch -r
  origin/HEAD -> origin/master     ← GitHub's default branch
  origin/master
  origin/puppies

$ git branch -a
* master
  remotes/origin/HEAD -> origin/master
  remotes/origin/master
  remotes/origin/puppies

$ git log --oneline
3c4d5e6 (HEAD -> master) Add footer                    ← only on your machine (not pushed)
a1b2c3d (origin/master, origin/HEAD) Add navbar        ← where GitHub was the last time we talked
```

### 🖼️ Screenshots

![origin/master is a remote tracking branch](001-Remote_Tracking_Branches/Resources/001_remote_tracking_branch.png)
![Remote tracking branches: <remote>/<branch>](001-Remote_Tracking_Branches/Resources/002_remote_tracking_branch.png)
![git branch -r](001-Remote_Tracking_Branches/Resources/003_remote_tracking_branch.png)

---

## 2. Checking Out Remote Tracking Branches

> 📁 Folder: [002-Checking_Out_Remote_Tracking_Branch](002-Checking_Out_Remote_Tracking_Branch/)

### 📝 Notes

- If you commit locally without pushing, `git status` tells you how far ahead of the remote you are:

```text
$ git status
On branch master
Your branch is ahead of 'origin/master' by 2 commits.
  (use "git push" to publish your local commits)
```

- You can check out the remote tracking branch to see the repo as it was when you last talked to the remote. This puts you in **detached HEAD**:

```bash
git checkout origin/master     # Look around (detached HEAD)
git switch master              # Go back
```

#### Ahead, behind, diverged

```text
 UP TO DATE                AHEAD by 2                  BEHIND by 2                 DIVERGED
 ──────────                ──────────                  ───────────                 ────────
 A ── B                    A ── B ── C ── D            A ── B ── C ── D            A ── B ── C   ← master
      ▲                         ▲         ▲                 ▲         ▲                  \
   master                  origin/master master          master  origin/master            X ── Y ← origin/master
   origin/master

 nothing to do             git push                    git pull                    git pull (merge),
                                                                                   then git push
```

| `git status` says | Meaning | What to do |
|---|---|---|
| `Your branch is up to date with 'origin/master'.` | Same commit as the bookmark | Nothing |
| `Your branch is ahead of 'origin/master' by 2 commits.` | You have commits GitHub doesn't | `git push` |
| `Your branch is behind 'origin/master' by 2 commits, and can be fast-forwarded.` | GitHub has commits you don't | `git pull` |
| `Your branch and 'origin/master' have diverged, ...` | Both sides have new commits | `git pull`, then `git push` |

> ⚠️ `git status` compares against the **last known** state of GitHub. It doesn't go online. "Up to date" can be out of date! Run `git fetch` first to get a true answer.

### 🖼️ Screenshots

![git status: ahead of origin/master by 2 commits](002-Checking_Out_Remote_Tracking_Branch/Resources/001_checking_out_to_remote_branch.png)

---

## 3. Working With Remote Branches

> 📁 Folder: [003-Working_With_Remote_Branches](003-Working_With_Remote_Branches/)

### 📝 Notes

- After cloning, you have all the data and history for the project at that moment, **but not every branch is in your workspace**.
- e.g. the GitHub repo has a `puppies` branch, but `git branch` only shows `* master`.
- **Workspace vs Remote:** by default your local `master` already **tracks** `origin/master` (you didn't connect them yourself). `origin/puppies` exists as a remote tracking branch only.
- **I want to work on `puppies` locally!**
  - `git checkout origin/puppies` puts you in detached HEAD. ❌
  - You want your own local `puppies` branch **connected to** `origin/puppies`, just like `master` ↔ `origin/master`.
- **It's super easy:** `git switch <remote-branch-name>` creates a **new local branch** from the remote branch of the same name **and sets up tracking**.

```bash
git switch puppies                      # Creates local "puppies" tracking origin/puppies
git checkout --track origin/puppies     # Older way of doing the same thing
```

```text
Workspace          Remote
master   ───────▶  origin/master
puppies  ───────▶  origin/puppies
```

#### Before and after `git switch puppies`

```text
$ git branch
* master                                   ← only master is local

$ git switch puppies
branch 'puppies' set up to track 'origin/puppies'.
Switched to a new branch 'puppies'

$ git branch -vv
  master  a1b2c3d [origin/master] Add navbar
* puppies 7e8f9a0 [origin/puppies] Add puppy photos     ← now local AND tracking
```

#### Variations and gotchas

| Situation | Command |
|---|---|
| Normal case: one remote has a branch with that name | `git switch puppies` |
| You want a **different local name** | `git switch -c my-puppies origin/puppies` |
| Several remotes have a `puppies` branch | `git switch --track origin/puppies` (say which one) |
| The branch was created on GitHub **after** your clone | `git fetch` first, then `git switch puppies` |

> 💡 `fatal: invalid reference: puppies`? Your repo doesn't know about that branch yet. Run `git fetch`, then check `git branch -r`.

### 🖼️ Screenshots

![Remote branches: only master shows locally](003-Working_With_Remote_Branches/Resources/001_remote_branch.png)
![Workspace master tracks origin/master](003-Working_With_Remote_Branches/Resources/002_remote_branch.png)
![I want to work on the puppies branch locally](003-Working_With_Remote_Branches/Resources/003_remote_branch.png)
![It's super easy: git switch puppies](003-Working_With_Remote_Branches/Resources/004_remote_branch.png)
![master and puppies tracking their remotes](003-Working_With_Remote_Branches/Resources/005_remote_branch.png)
![Note: git checkout --track origin/puppies](003-Working_With_Remote_Branches/Resources/006_remote_branch.png)

---

## 4. Git Fetch: The Basics

> 📁 Folder: [004-Git_Fetch_Basics](004-Git_Fetch_Basics/)

### 📝 Notes

- **Problem:** a teammate pushed new commits to `master` on GitHub, but your local repo doesn't know. How do you get those changes?

```text
 Workspace ──git add──▶ Staging ──git commit──▶ Local Repo ──git push──▶ Remote Repo
                                               Local Repo ◀──git fetch── Remote Repo
 Workspace ◀───────────────────git pull─────────────────────────────── Remote Repo
```

- **Fetching** downloads changes from a remote repository, **but doesn't integrate them** into your working files.
  - You see what others have been working on **without merging** those changes into your local branches.
  - 💬 *"Go and get the latest information from GitHub, but don't mess up my working directory."*
- **`git fetch <remote>`** fetches branches and history from a remote and **only updates remote tracking branches**. If `<remote>` is omitted it defaults to `origin`.
- **`git fetch <remote> <branch>`** fetches one branch, e.g. `git fetch origin master`.
- After fetching, `origin/master` moves forward to the new commits, but **your `master` is untouched**. To see the changes, check out `origin/master` (or merge it).

```bash
git fetch                  # Same as: git fetch origin
git fetch origin
git fetch origin master    # Fetch only the master branch
git checkout origin/master # Inspect the fetched commits
```

#### Before and after a fetch

```text
 BEFORE (GitHub already has C and D,          AFTER git fetch
 but your machine doesn't know yet)

 A ── B         ← master                      A ── B             ← master  (untouched!)
      ▲                                             \
 origin/master                                       C ── D      ← origin/master (moved forward)
```

#### What you'll see

```text
$ git fetch
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 3 (delta 1), reused 3 (delta 1), pack-reused 0
Unpacking objects: 100% (3/3), 290 bytes | 36.00 KiB/s, done.
From github.com:you/repo
   a1b2c3d..f6e5d4c  master     -> origin/master     ← master moved on GitHub
 * [new branch]      cats       -> origin/cats       ← a branch someone created

$ git status
On branch master
Your branch is behind 'origin/master' by 2 commits, and can be fast-forwarded.
  (use "git pull" to update your local branch)
```

#### Look before you merge

```bash
git log --oneline master..origin/master    # the commits that are new on GitHub
git diff master origin/master              # what those commits change (Section 008)
git merge origin/master                    # happy? integrate them (this is what pull does)
```

| Extra option | Does |
|---|---|
| `git fetch --all` | Fetch from **every** remote (e.g. `origin` and `upstream`) |
| `git fetch --prune` | Also remove remote tracking branches that were **deleted** on GitHub |

> 💡 `git fetch` is **always safe**: it never touches your branches, your staging area or your files. When in doubt, fetch.

### 🖼️ Screenshots

![The remote repo has changed](004-Git_Fetch_Basics/Resources/001_git_fetch.png)
![add / commit / push / fetch / pull diagram](004-Git_Fetch_Basics/Resources/002_git_fetch.png)
![Fetching](004-Git_Fetch_Basics/Resources/003_git_fetch.png)
![git fetch <remote>](004-Git_Fetch_Basics/Resources/004_git_fetch.png)
![git fetch <remote> <branch>](004-Git_Fetch_Basics/Resources/005_git_fetch.png)
![git fetch origin master updates origin/master](004-Git_Fetch_Basics/Resources/006_git_fetch.png)
![My master branch is untouched](004-Git_Fetch_Basics/Resources/007_git_fetch.png)

---

## 5. Git Pull: The Basics

> 📁 Folder: [005-Git_Pull_Basics](005-Git_Pull_Basics/)

### 📝 Notes

- **`git pull`** also retrieves changes from a remote, but **unlike fetch, it updates your HEAD branch** with them.
  - 💬 *"Go and download data from GitHub AND immediately update my local repo with those changes."*
- 🔑 **`git pull` = `git fetch` + `git merge`**
  - **fetch:** update the remote tracking branch with the latest changes from the remote.
  - **merge:** update your current branch with whatever is on the remote tracking branch.
- **`git pull <remote> <branch>`**: as with `git merge`, **where you run it matters**. The changes are merged **into the branch you're on**.
  - `git pull origin master` fetches the latest from origin's `master` and merges it into your current branch.

```bash
git pull origin master
```

#### Pull = two steps in one

```text
  git pull origin master
      │
      ├── 1. git fetch origin master     → origin/master moves to GitHub's latest commit
      │
      └── 2. git merge origin/master     → merged INTO the branch you're on right now
```

#### Case 1: you have no new local commits → fast-forward

```text
$ git pull origin master
From github.com:you/repo
 * branch            master     -> FETCH_HEAD
Updating a1b2c3d..f6e5d4c
Fast-forward
 index.html | 4 ++++
 1 file changed, 4 insertions(+)
```

```text
 A ── B ── C ── D     ← master, origin/master   (your master just moved forward)
```

#### Case 2: both sides have new commits → merge commit

```text
 before:   A ── B ── X            ← master (your local commit X)
                 \
                  C ── D          ← origin/master (your teammate's commits)

 after:    A ── B ── X ──── M     ← master (M = "Merge branch 'master' of github.com:you/repo")
                 \         /
                  C ── D ─┘       ← origin/master

 then:     git push               ← GitHub gets X and M
```

#### ⚠️ "You have divergent branches" (newer Git versions)

In case 2, newer Git versions may refuse to pull until you choose **how** to combine the two histories:

```text
hint: You have divergent branches and need to specify how to reconcile them.
hint: You can do so by running one of the following commands sometime before
hint: your next pull:
hint:
hint:   git config pull.rebase false  # merge
hint:   git config pull.rebase true   # rebase
hint:   git config pull.ff only       # fast-forward only
...
fatal: Need to specify how to reconcile divergent branches.
```

Pick one once, globally:

| Setting | Behavior | Notes |
|---|---|---|
| `git config --global pull.rebase false` | **Merge** (creates a merge commit) | What this course uses |
| `git config --global pull.rebase true` | **Rebase** your commits on top of GitHub's | Cleaner history ([Section 015](../015-Rebasing/README.md)) |
| `git config --global pull.ff only` | Only fast-forward; refuse otherwise | The strictest option |

You can also decide per pull: `git pull --no-rebase` (merge) or `git pull --rebase`.

#### ⚠️ Where you run it matters

```text
  (on branch feature)  $ git pull origin master
  → GitHub's master is merged INTO feature (not into your local master!)
```

### 🖼️ Screenshots

![Pulling](005-Git_Pull_Basics/Resources/001_git_pull.png)
![git pull = git fetch + git merge](005-Git_Pull_Basics/Resources/002_git_pull.png)
![git pull <remote> <branch>](005-Git_Pull_Basics/Resources/003_git_pull.png)

---

## 6. Git Pull & Merge Conflicts / An Even Easier Syntax

> 📁 Folder: [006-Git_Pull_Shorter_Syntax](006-Git_Pull_Shorter_Syntax/)

### 📝 Notes

- Because pull includes a **merge**, it **can cause merge conflicts**. Resolve them like any merge conflict, then `git add` + `git commit`.
- **An even easier syntax:** plain `git pull` with no remote or branch:
  - remote defaults to **`origin`**
  - branch defaults to whatever **tracking connection** is configured for the current branch.
- This behavior is configurable and tracking connections can be changed manually, but most people leave them alone.

```bash
git pull           # Pull the upstream of the current branch from origin
```

| `git fetch` | `git pull` |
|---|---|
| Gets changes from remote branch(es) | Gets changes from remote branch(es) |
| Updates the **remote-tracking branches** | Updates the **current branch**, merging the changes in |
| Does **not** merge into your HEAD branch | **Can result in merge conflicts** |
| ✅ Safe to do at any time | ⚠️ Not recommended with uncommitted changes |

#### A pull conflict, start to finish

```text
$ git pull
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
Automatic merge failed; fix conflicts and then commit the result.
```

```bash
# 1. open index.html, choose what to keep, delete the <<<<<<< ======= >>>>>>> markers
git add index.html
git commit                 # 2. finishes the merge
git push                   # 3. share the result
# (or: git merge --abort   to cancel the whole pull)
```

See [Section 007](../007-Merging_Branches/README.md#7-resolving-merge-conflicts) for the details of resolving conflicts.

#### Pulling with uncommitted changes

```text
$ git pull
error: Your local changes to the following files would be overwritten by merge:
        index.html
Please commit your changes or stash them before you merge.
Aborting
```

```bash
git stash          # park your edits (Section 009)
git pull
git stash pop      # put them back on top of the new code
```

#### No upstream set?

```text
$ git pull
There is no tracking information for the current branch.
Please specify which branch you want to merge with.
See git-pull(1) for details.

    git pull <remote> <branch>

If you wish to set tracking information for this branch you can do so with:

    git branch --set-upstream-to=origin/<branch> feature
```

Set it once (`git branch --set-upstream-to=origin/feature`, or push with `git push -u`), and from then on plain `git pull` / `git push` just work.

#### 💡 A healthy daily rhythm

```text
  start of the day ──▶ git pull                    (get your teammates' work)
  while working    ──▶ git add / git commit        (small, atomic commits)
  before pushing   ──▶ git pull                    (integrate the latest changes, fix conflicts locally)
  then             ──▶ git push                    (share your work)
```

### 🖼️ Screenshots

![An even easier syntax: git pull](006-Git_Pull_Shorter_Syntax/Resources/001_git_pull.png)
![git fetch vs git pull](006-Git_Pull_Shorter_Syntax/Resources/002_git_pull_vs_fetch.png)

---

## 🧪 Full Hands-On Walkthrough

You don't need a second person or even GitHub to practice this. A **bare repo** on your disk can play the role of GitHub, and two clones play two teammates:

```bash
mkdir pull-lab && cd pull-lab
git init --bare -b main github.git          # 🐙 the pretend "GitHub"

# 👩 Alice creates the project and pushes
git clone github.git alice                  # "You appear to have cloned an empty repository" is fine
cd alice
echo "v1" > app.txt
git add app.txt && git commit -m "Alice: v1"
git branch -M main
git push -u origin main
cd ..

# 👨 Bob clones it
git clone github.git bob

# 👩 Alice pushes more work
cd alice
echo "v2" >> app.txt
git commit -am "Alice: v2"
git push
cd ../bob

# 👨 Bob: status is stale until he fetches
git status                                  # "up to date"... but it isn't!
git fetch
git status                                  # behind 'origin/main' by 1 commit
git log --oneline main..origin/main         # Alice: v2
git pull                                    # Fast-forward

# ⚔️ Both edit line 1 → conflict
echo "bob was here" > app.txt
git commit -am "Bob: rewrite app"
cd ../alice
echo "alice was here" > app.txt
git commit -am "Alice: rewrite app"
git push
cd ../bob
git push                                    # ! [rejected] (fetch first)
git pull --no-rebase                        # CONFLICT (content): Merge conflict in app.txt
# edit app.txt, keep what you want, remove the markers, then:
git add app.txt
git commit --no-edit
git push                                    # ✅ GitHub now has both histories
git log --oneline --graph --all
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git branch -r` | List remote tracking branches |
| `git branch -a` | List local + remote tracking branches |
| `git branch -vv` | Local branches with their upstream and ahead/behind counts |
| `git checkout origin/master` | Inspect a remote tracking branch (detached HEAD) |
| `git switch <remote-branch>` | Create a local branch that tracks the remote branch |
| `git switch -c <name> origin/<branch>` | Same, with a different local name |
| `git fetch` / `git fetch origin` | Download new commits, update `origin/*` only |
| `git fetch origin master` | Fetch just one branch |
| `git fetch --prune` | Also drop branches deleted on the remote |
| `git log main..origin/main` | Commits on GitHub that you don't have yet |
| `git pull` | Fetch + merge the current branch's upstream |
| `git pull origin master` | Fetch + merge origin's `master` into the current branch |
| `git pull --no-rebase` / `--rebase` | Choose merge or rebase for this pull |
| `git config --global pull.rebase false` | Make pull always merge (silences the "divergent branches" error) |
| `git branch --set-upstream-to=origin/<b>` | Link the current branch to a remote branch |

---

## ✅ Key Takeaways

1. `origin/master` is a **read-only bookmark** of where GitHub's `master` was the **last time you talked to GitHub**.
2. `git status` "ahead / behind" is based on that bookmark, so **fetch first** for an up-to-date answer.
3. `git switch <name>` turns a remote branch into a local branch that **tracks** it.
4. **`git fetch`** downloads but **never changes your work**. It's always safe.
5. **`git pull` = fetch + merge** into the **current** branch. It can fast-forward, create a merge commit, or conflict.
6. Newer Git asks you to choose merge vs rebase for divergent pulls. Set `pull.rebase` once.
7. Rhythm: **pull → work → commit → pull → push**.

---

[⬅️ Previous Section](../011-Github_The_Basics/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../013-Github_Grab_Bag_Odds_And_Ends/README.md)
