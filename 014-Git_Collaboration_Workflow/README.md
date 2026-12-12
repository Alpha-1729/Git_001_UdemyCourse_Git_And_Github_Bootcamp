# 🤝 014 - Git Collaboration Workflows

[⬅️ Back to Course Home](../README.md)

How teams work together with Git and GitHub: the centralized workflow and its problems, feature branches, pull requests (with and without conflicts), branch protection rules, forking, and the fork & clone workflow.

> 📄 Offline slides PDF: [013_Git_And_Github_GitWorkflows.pdf](../000-Resources/001-Resources/Resources/013_Git_And_Github_GitWorkflows.pdf)
>
> 🎯 **By the end of this section you'll be able to:** explain why "everyone on main" breaks down, work on feature branches, open, review and merge pull requests, fix a PR that has conflicts, protect `main` with branch protection rules, and contribute to any open-source project with the fork & clone workflow.

---

## 📑 Topics

1. [The Pitfalls Of A Centralized Workflow](#1-the-pitfalls-of-a-centralized-workflow)
2. [Feature Branch Workflow](#2-feature-branch-workflow)
3. [Merging Feature Branches](#3-merging-feature-branches)
4. [Introducing Pull Requests](#4-introducing-pull-requests)
5. [Merging Pull Requests With Conflicts](#5-merging-pull-requests-with-conflicts)
6. [Configuring Branch Protection Rules](#6-configuring-branch-protection-rules)
7. [Introducing Forking](#7-introducing-forking)
8. [The Fork & Clone Workflow](#8-the-fork--clone-workflow)

Extras: [🧭 Which Workflow When?](#-which-workflow-when) · [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. The Pitfalls Of A Centralized Workflow

> 📁 Folder: [001-The_Pitfalls_Of_A_Centralized_Workflow](001-The_Pitfalls_Of_A_Centralized_Workflow/)

### 📝 Notes

- **Centralized workflow**, also called *"everyone works on master/main"* or *"the most basic workflow possible"*.
- The simplest collaborative workflow: **everyone works on the master branch** (or main, or any other **single** branch).
- It's straightforward and can work for **tiny teams**, but it has quite a few shortcomings.
- **The problem:**
  - **Lots of time spent resolving conflicts and merging code**, especially as the team grows.
  - **No one can work on anything without disturbing the main codebase.** How do you try something radically different? How do you experiment?
  - The only way to collaborate on a feature with a teammate is to **push incomplete code to master**, so everyone else now has broken code.

#### What it looks like

```text
  Alice ──push──┐
  Bob   ──push──┼──▶  main (on GitHub)      ← everyone pushes to the SAME branch
  Cara  ──push──┘

  Alice: git push   →  ! [rejected] main -> main (fetch first)    ← Bob pushed first
  Alice: git pull   →  CONFLICT (content): Merge conflict ...     ← and again tomorrow...
  Bob:   git pull   →  gets Alice's half-finished login page      ← now HIS app is broken too
```

#### A day in the life

| Situation | What happens on a centralized workflow |
|---|---|
| Alice starts a big redesign | It takes 2 weeks, so she either never pushes (risky!) or pushes broken work to `main` |
| Bob needs to ship an urgent fix | `main` contains Alice's half-done redesign, so the fix can't be released |
| Cara wants to try an experiment | There's nowhere to experiment without affecting everyone |
| The team grows to 10 people | Every push is preceded by a pull + conflict resolution |

> 💡 The centralized workflow is fine for **solo projects** or a **tiny team** making small changes. Beyond that, use feature branches.

### 🖼️ Screenshots

![Centralized workflow: everyone works on master/main](001-The_Pitfalls_Of_A_Centralized_Workflow/Resources/001_centralized_workflow.png)
![The problem with working only on master](001-The_Pitfalls_Of_A_Centralized_Workflow/Resources/002_centralized_workflow.png)

---

## 2. Feature Branch Workflow

> 📁 Folder: [002-Feature_Branch_Workflow](002-Feature_Branch_Workflow/)

### 📝 Notes

- Instead of working directly on master/main, **all new development happens on separate branches**.
  - Treat the master/main branch as the **official project history**.
  - Several teammates can collaborate on one feature and share code back and forth **without polluting master/main**.
  - Master/main **won't contain broken code** (or at least, it won't unless someone messes up).

```bash
git switch -c my-new-feature        # Create a feature branch
# ...work and commit...
git push -u origin my-new-feature   # Share the feature branch on GitHub
```

- Teammates can fetch the branch and work on it too:

```bash
git fetch origin
git switch my-new-feature           # Creates a local branch tracking origin/my-new-feature
```

#### Feature branches, visualized

```text
  main      ●─────────●───────────────────●────────●──────   always working = the official history
             \         \                 /        /
  navbar      ●───●─────┼───●───────────┘        /           Alice's feature (merged when ready)
                        \                       /
  dark-mode              ●───●───●───●─────────┘             Bob's feature (merged when ready)
```

#### Two people on one feature branch

```text
  Alice                                    GitHub                         Bob
  git switch -c checkout-page
  ...commit...
  git push -u origin checkout-page  ──▶  origin/checkout-page  ──▶  git fetch
                                                                    git switch checkout-page
                                                                    ...commit...
  git pull                          ◀──  origin/checkout-page  ◀──  git push
```

`main` stays untouched the whole time, until the feature is finished and reviewed.

#### Naming branches

| Prefix | Example | For |
|---|---|---|
| `feature/` | `feature/user-login` | New functionality |
| `fix/` or `bugfix/` | `fix/cart-total-rounding` | Bug fixes |
| `docs/` | `docs/install-guide` | Documentation only |
| `chore/` | `chore/update-dependencies` | Maintenance |
| with a ticket number | `feature/PROJ-123-user-login` | Teams that use an issue tracker |

> 💡 Short, lowercase, words separated by hyphens. The name should tell a teammate what the branch is for without opening it.

### 🖼️ Screenshots

![Feature branches](002-Feature_Branch_Workflow/Resources/001_feature_branch.png)

---

## 3. Merging Feature Branches

> 📁 Folder: [003-Merging_Feature_Branches](003-Merging_Feature_Branches/)

### 📝 Notes

- At some point the work on feature branches has to be **merged into the master branch**. Options:
  1. **Merge at will**, with no discussion with teammates. Just do it whenever you want.
  2. **Send an email or chat message** to the team to discuss whether the changes should be merged.
  3. **Pull requests!** ✅
- Merging by hand: the owner of the main branch merges the feature branch into `main` and pushes to `origin`:

```bash
git switch main
git pull origin main          # Make sure main is up to date
git merge my-new-feature
git push origin main
```

#### Comparing the three options

| Option | Pros | Cons |
|---|---|---|
| 1. Merge at will | Fast | Nobody checks the code; bugs and surprises land on `main` |
| 2. Email / chat first | Some discussion | Feedback is scattered, not linked to the code, easy to lose |
| 3. **Pull request** ✅ | Discussion, line-by-line review, approvals and automatic checks, all next to the code | Takes a little longer (worth it) |

#### Cleaning up after a merge

```bash
git branch -d my-new-feature                 # delete the local branch
git push origin --delete my-new-feature      # delete it on GitHub
git fetch --prune                            # drop stale origin/* references
```

### 🖼️ Screenshots

![Merging in feature branches: 3 options](003-Merging_Feature_Branches/Resources/001_merge_feature.png)

---

## 4. Introducing Pull Requests

> 📁 Folder: [004-Introducing_Pull_Requests](004-Introducing_Pull_Requests/)

### 📝 Notes

- **Pull requests (PRs)** are a feature of products like **GitHub and Bitbucket**. **They are not native to Git.**
- They let developers **alert teammates to new work that needs review**. They provide a way to **approve or reject** the work on a branch, and they help **facilitate discussion and feedback** on the commits.
  - 💬 *"I have this new stuff I want to merge into the master branch... what do you all think about it?"*
- **The workflow:**
  1. Do some work locally on a **feature branch**.
  2. **Push** the feature branch to GitHub.
  3. **Open a pull request** for the feature branch you just pushed.
  4. Wait for the PR to be **approved and merged**. Start a discussion on the PR. (This part depends on the team structure.)
- On GitHub, click **Compare & pull request** (shown right after a push) or the **Pull request** button on the branch page. Choose the **base** branch (e.g. `main`) and the **compare** branch (your feature branch), add a title and description, then **Create pull request**.

#### The life of a pull request

```text
  1. git switch -c new-heading            ← work and commit on a feature branch
  2. git push -u origin new-heading       ← put the branch on GitHub
  3. GitHub: "Compare & pull request"
        base: main  ◀──  compare: new-heading       ("merge new-heading INTO main")
  4. Review:  comments ─▶ "Request changes" ─▶ you push more commits ─▶ the PR updates itself
  5. ✅ Approve  ─▶  [ Merge pull request ]
  6. Clean up:  delete the branch on GitHub; locally:  git switch main && git pull
```

#### A PR page (simplified)

```text
 ┌─ Add new heading #12 ────────────────────────────────────────── [ Open ] ─┐
 │ alice wants to merge 2 commits into main from new-heading                 │
 │                                                                           │
 │ [ Conversation ]  [ Commits 2 ]  [ Checks ]  [ Files changed 1 ]          │
 │                                                                           │
 │  Description, comments, line-by-line review discussions...                │
 │                                                                           │
 │  ✔ This branch has no conflicts with the base branch                      │
 │  [ Merge pull request  v ]                                                │
 │      ├─ Create a merge commit                                             │
 │      ├─ Squash and merge                                                  │
 │      └─ Rebase and merge                                                  │
 └───────────────────────────────────────────────────────────────────────────┘
```

#### The three merge buttons

| Button | Result on `main` |
|---|---|
| **Create a merge commit** | All the PR's commits + a merge commit (like `git merge --no-ff`) |
| **Squash and merge** | All the PR's commits combined into **one** new commit |
| **Rebase and merge** | The PR's commits replayed on top of `main`, with no merge commit ([Section 015](../015-Rebasing/README.md)) |

#### A good PR description

```markdown
## What
Adds a new heading to the homepage.

## Why
Closes #8. Users couldn't tell what the site was about.

## How to test
1. Open index.html
2. The heading "Welcome to Pet Shop" should appear at the top

## Screenshots
(before / after)
```

> 💡 Writing `Closes #8` (or `Fixes #8`) in the description **automatically closes issue #8** when the PR is merged.
>
> 💡 Need feedback early? Open a **Draft pull request**. It can't be merged until you mark it "Ready for review".

### 🖼️ Screenshots

![Pull requests](004-Introducing_Pull_Requests/Resources/001_pull_request.png)
![The PR workflow](004-Introducing_Pull_Requests/Resources/002_pull_request.png)
![Compare & pull request button on GitHub](004-Introducing_Pull_Requests/Resources/003_pull_request.png)

---

## 5. Merging Pull Requests With Conflicts

> 📁 Folder: [005-Merging_Pull_Requests_With_Conflicts](005-Merging_Pull_Requests_With_Conflicts/)

### 📝 Notes

- If the PR branch conflicts with the base branch, GitHub shows *"This branch has conflicts that must be resolved"*. There are two ways to fix it:
  1. **In the GitHub UI:** click **Resolve conflicts**, edit the file in the web editor, mark as resolved, and commit.
  2. **On the command line:** click **command line instructions** on the PR page:

```bash
# Step 1: bring in the changes and test
git fetch origin
git checkout -b new-heading origin/new-heading
git merge main                 # Fix the conflicts, then git add + git commit

# Step 2: merge the changes and update GitHub
git checkout main
git merge --no-ff new-heading
git push origin main
```

- **`--no-ff`** (no fast-forward) always creates a **merge commit**, even when Git could fast-forward, so history records that a feature branch was merged.
- The slides show the same thing with `switch`:

```bash
git fetch origin
git switch my-new-feature
git merge master              # Fix conflicts!
git switch master
git merge my-new-feature
git push origin master
```

#### Why a PR gets conflicts

```text
  main          ●───●───X                ← someone merged X, which changed line 5 of index.html
                     \
  new-heading         ●───Y              ← your PR ALSO changed line 5 of index.html

  GitHub: "This branch has conflicts that must be resolved"   [ Resolve conflicts ]
```

#### The most common fix: update the PR branch, let GitHub merge

Instead of merging into `main` yourself, bring `main` **into your branch**, resolve the conflict there and push. The PR updates itself and can then be reviewed and merged on GitHub as usual:

```bash
git switch new-heading
git fetch origin
git merge origin/main          # CONFLICT → fix the file, remove the markers
git add index.html
git commit                     # completes the merge on YOUR branch
git push                       # the PR now says: "This branch has no conflicts"
```

```text
  main          ●───●───X
                     \   \
  new-heading         ●───Y───M          ← M = merge of main into your branch (conflict fixed)
                                           then [ Merge pull request ] on GitHub
```

| Fix method | Good for |
|---|---|
| GitHub's **Resolve conflicts** web editor | Small, simple conflicts |
| Merge `main` into the branch locally, then push | Anything non-trivial: you can run and test the code |
| The "command line instructions" (merge into `main` locally) | When you're the maintainer and merging it yourself |

### 🖼️ Screenshots

![Checkout via command line instructions on a conflicting PR](005-Merging_Pull_Requests_With_Conflicts/Resources/001_mr_with_conflicts.png)
![Merge and resolve conflicts locally, then push](005-Merging_Pull_Requests_With_Conflicts/Resources/002_mr_with_conflicts.png)

---

## 6. Configuring Branch Protection Rules

> 📁 Folder: [006-Configuring_Branch_Protection_Rules](006-Configuring_Branch_Protection_Rules/)

### 📝 Notes

- **Branch protection rules** can disable force pushing, prevent branches from being deleted, and require pull requests, approvals or status checks before merging.
- Set them up at **Settings → Branches → Branch protection rules → Add rule**:
  1. **Branch name pattern:** e.g. `main`.
  2. Tick **Require a pull request before merging**: all commits must go to a non-protected branch and come in through a PR.
  3. Tick **Require approvals** and choose the number of approvals required (e.g. 1).
  4. Save the rule.
- Patterns use **fnmatch syntax**:
  - `releases/v?.?` protects `releases/v1.0`, `releases/v2.0`, `releases/v2.1`...
  - `[1-9]-[0-9]-stable` protects `1-0-stable`, `2-0-stable`, `2-1-stable`...

#### What a protected branch does to a direct push

```text
$ git push origin main
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: error: Changes must be made through a pull request.
To github.com:you/repo.git
 ! [remote rejected] main -> main (protected branch hook declined)
error: failed to push some refs to 'github.com:you/repo.git'
```

That's the point: the only way into `main` is now a reviewed pull request.

#### Popular rules

| Rule | Effect |
|---|---|
| Require a pull request before merging | No direct pushes; everything goes through a PR |
| Require approvals (e.g. 1 or 2) | Someone else must approve the PR |
| Dismiss stale approvals when new commits are pushed | Re-review after changes |
| Require status checks to pass | Tests (e.g. from GitHub Actions) must be green before merging |
| Require conversation resolution | All review comments must be resolved |
| Require linear history | No merge commits on that branch (squash or rebase only) |
| Do not allow force pushes / deletions | Nobody can rewrite or delete the branch |

#### Pattern examples (fnmatch)

| Pattern | Protects |
|---|---|
| `main` | Only `main` |
| `release/*` | `release/v1`, `release/2024-05` (`*` doesn't cross a `/`) |
| `releases/v?.?` | `releases/v1.0`, `releases/v2.1` (`?` = one character) |
| `[1-9]-[0-9]-stable` | `1-0-stable`, `2-1-stable` (`[ ]` = one character from the set) |
| `*` | Every branch without a `/` in its name |

> 💡 Newer GitHub repos also offer **Rulesets** (Settings → Rules → Rulesets), a more flexible version of the same idea.
>
> ℹ️ On the **free** plan, branch protection is available for **public** repos. Private repos need a paid plan.

### 🔗 References

- About protected branches: <https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches>

### 🖼️ Screenshots

![Settings → Branches → Branch protection rules](006-Configuring_Branch_Protection_Rules/Resources/001_branch_protection_rule.png)
![Require a pull request and approvals before merging](006-Configuring_Branch_Protection_Rules/Resources/002_branch_protection_rule.png)
![Branch name patterns use fnmatch syntax](006-Configuring_Branch_Protection_Rules/Resources/001_branch_name_pattern.png)

---

## 7. Introducing Forking

> 📁 Folder: [007-Introducing_Forking](007-Introducing_Forking/)

### 📝 Notes

- **Fork & clone: another workflow.** Instead of one centralized GitHub repository, **every developer has their own GitHub repository** as well as the "main" repo. Developers push changes to **their own forks** before opening pull requests.
- It's very common on **large open-source projects** with thousands of contributors and only a couple of maintainers.
- **Forking:** GitHub (and similar tools) let you create **personal copies of other people's repositories**. Each copy is a **fork** of the original.
  - 💬 *"Make me my own copy of this repo please."*
  - Like pull requests, **forking is not a Git feature**. GitHub implements it.
- Click **Fork** at the top right of any repo page to fork it.

#### Fork vs clone

```text
                         (Fork button: a copy made ON GITHUB)
  github.com/facebook/react  ─────────────────────────────▶  github.com/you/react
  (the original: you can't push here)                        "forked from facebook/react"
                                                             (yours: you CAN push here)
                                                                       │
                                                                       │ git clone
                                                                       │ (a copy DOWNLOADED to your computer)
                                                                       ▼
                                                             ~/projects/react
```

| | Fork | Clone |
|---|---|---|
| Where the copy lives | On **GitHub**, under your account | On **your computer** |
| Made with | The **Fork** button (a GitHub feature) | `git clone` (a Git command) |
| Purpose | Get a repo **you can push to** | Get the files and history **to work locally** |
| Remembers the original? | Yes ("forked from...") | Its `origin` is whatever URL you cloned |

> 💡 Your fork does **not** update itself when the original changes. Use the **Sync fork** button on GitHub, or pull from `upstream` locally ([Topic 8](#8-the-fork--clone-workflow)).

### 🖼️ Screenshots

![Fork & clone: another workflow](007-Introducing_Forking/Resources/001_forking.png)
![Forking](007-Introducing_Forking/Resources/002_forking.png)
![Forking is implemented by GitHub, not Git](007-Introducing_Forking/Resources/003_forking.png)

---

## 8. The Fork & Clone Workflow

> 📁 Folder: [008-The_Fork_And_Clone_Workflow](008-The_Fork_And_Clone_Workflow/)

### 📝 Notes

```text
                 GitHub
   My Fork (origin) ──Pull Request──▶ Official Project Repo (upstream)
        ▲                                       │
       push                                    pull
        │                                       ▼
   ─────┴──────────── My Local Machine ─────────┴─────
```

- **An even briefer summary:**
  1. **Fork** the project.
  2. **Clone** the fork.
  3. **Add an upstream remote** pointing to the original repo.
  4. **Do some work.**
  5. **Push to origin** (your fork).
  6. **Open a PR** to the original repo.

```bash
git clone <your-fork-url>                       # origin = your fork
git remote add upstream <original-repo-url>     # upstream = the official repo
git remote -v

# Keep your main up to date with the original repo
git checkout main
git pull upstream main

# Work and share
git switch -c my-feature
git push origin my-feature                      # Then open a PR on GitHub
```

- Why bother? It lets a project maintainer **accept contributions from developers all over the world** without adding them as owners of the main repository or giving everyone push permission (which could be disastrous!).

#### Your two remotes

```text
$ git remote -v
origin    git@github.com:you/project.git (fetch)                 ← YOUR fork: you push here
origin    git@github.com:you/project.git (push)
upstream  https://github.com/original-owner/project.git (fetch)  ← the official repo: you pull from here
upstream  https://github.com/original-owner/project.git (push)
```

#### Keeping your fork in sync

```text
  upstream/main ──(git pull upstream main)──▶ your local main ──(git push origin main)──▶ your fork's main
```

```bash
git switch main
git pull upstream main       # get the latest official changes
git push origin main         # update your fork on GitHub too
git switch my-feature
git merge main               # (optional) bring the latest changes into your feature branch
```

#### Opening the PR from your fork

```text
  base repository: original-owner/project   base: main
              ◀──
  head repository: you/project              compare: my-feature
```

GitHub shows a **Compare & pull request** button on your fork right after you push.

#### 💡 Open-source etiquette

- Read the project's **README** and **CONTRIBUTING.md** first.
- Look for issues labeled **good first issue** or **help wanted**.
- For big changes, **open an issue to discuss first** before writing the code.
- **One PR = one change.** Keep it small and focused.
- Follow the project's code style, and run its tests before pushing.
- Be patient and polite. Maintainers are often volunteers.

### 🖼️ Screenshots

![Fork & clone diagram: push to fork, PR to official repo, pull from upstream](008-The_Fork_And_Clone_Workflow/Resources/001_fork_workflow.png)
![An even briefer summary](008-The_Fork_And_Clone_Workflow/Resources/002_fork_workflow.png)
![Why fork & clone is so common](008-The_Fork_And_Clone_Workflow/Resources/003_fork_workflow.png)

---

## 🧭 Which Workflow When?

| Situation | Recommended workflow |
|---|---|
| Solo project, small changes | Centralized (straight to `main`) is OK; feature branches are a good habit anyway |
| A team where everyone has push access | **Feature branches + pull requests** (+ branch protection on `main`) |
| Open source / you don't have push access | **Fork & clone** + pull requests |
| Big company project | Feature branches + PRs + required reviews + required status checks |

---

## 🧪 Full Hands-On Walkthrough

### Feature branch + pull request (a repo you can push to)

```bash
git switch main && git pull                 # start from the latest main
git switch -c feature/new-heading
echo "<h1>Welcome to Pet Shop</h1>" >> index.html
git commit -am "Add welcome heading"
git push -u origin feature/new-heading

# GitHub: "Compare & pull request" → base: main ← compare: feature/new-heading
#         write the description → Create pull request
# Reviewer asks for a change:
echo "<p>Best pets in town</p>" >> index.html
git commit -am "Add tagline under heading"
git push                                    # the PR updates automatically

# After approval: GitHub → "Merge pull request" → "Delete branch"
git switch main
git pull                                    # main now contains the merged work
git branch -d feature/new-heading
git fetch --prune
```

### Fork & clone (a repo you can't push to)

```bash
# GitHub: open the original repo → Fork
git clone git@github.com:you/project.git
cd project
git remote add upstream https://github.com/original-owner/project.git

git switch -c fix-typo
# ...fix the typo...
git commit -am "Fix typo in installation guide"
git push -u origin fix-typo
# GitHub (your fork): "Compare & pull request" → base: original-owner/project main

# Later, sync your fork with the original:
git switch main
git pull upstream main
git push origin main
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git switch -c feature` | Start a feature branch |
| `git push -u origin feature` | Push the feature branch and set its upstream |
| `git fetch origin` + `git switch feature` | Start working on a teammate's branch |
| `git merge origin/main` (on your branch) | Bring the latest main into your branch (fixes PR conflicts) |
| `git merge --no-ff feature` | Merge and always create a merge commit |
| `git branch -d feature` | Delete a merged local branch |
| `git push origin --delete feature` | Delete the branch on GitHub |
| `git fetch --prune` | Remove references to deleted remote branches |
| `git remote add upstream <url>` | Add the original repo as `upstream` |
| `git pull upstream main` | Update local main from the original repo |
| `git push origin main` | Update your fork's main |

---

## ✅ Key Takeaways

1. **Everyone on `main`** works only for tiny teams. It leads to constant conflicts and broken code.
2. **Feature branches** keep `main` stable. Every change happens on its own branch.
3. **Pull requests** (a GitHub feature, not Git) add discussion, code review and approvals before merging. Push more commits to update a PR.
4. A conflicting PR is usually fixed by **merging `main` into your branch**, resolving locally and pushing.
5. **Branch protection rules** enforce the process: no direct pushes, required approvals, passing checks.
6. **Fork & clone** lets anyone contribute without push access: push to your fork (`origin`), pull from the original (`upstream`), and open a PR.

---

[⬅️ Previous Section](../013-Github_Grab_Bag_Odds_And_Ends/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../015-Rebasing/README.md)
