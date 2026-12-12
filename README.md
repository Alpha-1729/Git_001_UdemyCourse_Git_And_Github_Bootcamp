# 🔰 Git And Github Bootcamp (Udemy Course)

- Course Link : <https://www.udemy.com/course/git-and-github-bootcamp/>

My complete notes from the course, from "what is Git?" through branching, merging, undoing changes, GitHub collaboration, rebasing, tags, Git internals, reflogs and aliases.

Every section folder has its own **`README.md`** with detailed notes, commands, references and the lecture screenshots for each topic. This page links them all together and ends with a full command cheat sheet.

---

## 📑 Table Of Contents

- [🗺️ Course Map](#️-course-map)
- [🧠 Core Concepts At A Glance](#-core-concepts-at-a-glance)
- [📚 Detailed Topic Index](#-detailed-topic-index)
- [🧾 Complete Git Command Cheat Sheet](#-complete-git-command-cheat-sheet)
- [📄 Offline Slide PDFs](#-offline-slide-pdfs)
- [📂 Repository Structure](#-repository-structure)

---

## 🗺️ Course Map

| # | Section | What You'll Learn |
|---|---|---|
| 000 | [📚 Resources](000-Resources/README.md) | Course slides and offline PDFs |
| 001 | [🧭 Course Orientation](001-Course_Orientation/README.md) | Welcome, community, course roadmap |
| 002 | [🌱 Introducing Git](002-Introducing_Git/README.md) | What Git is, version control, history, Git vs GitHub |
| 003 | [⚙️ Installation And Setup](003-Installation_And_Setup/README.md) | Installing Git, name/email config, GitKraken, terminal crash course |
| 004 | [🧱 The Very Basics Of Git](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md) | Repos, `init`, `status`, `add`, `commit`, `log` |
| 005 | [📝 Commits In Detail](005-Commits_In_Detail/README.md) | Atomic commits, messages, editor, `log` options, `--amend`, `.gitignore` |
| 006 | [🌿 Working With Branches](006-Working_With_Branches/README.md) | Branches, HEAD, `switch`/`checkout`, deleting and renaming |
| 007 | [🔀 Merging Branches](007-Merging_Branches/README.md) | Fast-forward merges, merge commits, resolving conflicts |
| 008 | [🔍 Comparing Changes With Git Diff](008-Comparing_Changes_With_Git_Diff/README.md) | Reading diffs; staged, unstaged, branch and commit diffs |
| 009 | [🫙 Stashing](009-Ins_And_Outs_Of_Stashing/README.md) | `stash`, `pop`, `apply`, `list`, `drop`, `clear` |
| 010 | [⏪ Undoing Changes & Time Traveling](010-Undoing_Changes_And_Time_Traveling/README.md) | Detached HEAD, `HEAD~n`, `restore`, `reset`, `revert` |
| 011 | [🐙 GitHub: The Basics](011-Github_The_Basics/README.md) | Cloning, SSH keys, remotes, `push`, default branches |
| 012 | [🔄 Fetching & Pulling](012-Fetching_And_Pulling/README.md) | Remote tracking branches, `fetch` vs `pull` |
| 013 | [🎒 GitHub Grab Bag](013-Github_Grab_Bag_Odds_And_Ends/README.md) | Visibility, collaborators, READMEs, Markdown, Gists, Pages |
| 014 | [🤝 Git Collaboration Workflows](014-Git_Collaboration_Workflow/README.md) | Feature branches, pull requests, branch protection, fork & clone |
| 015 | [🪜 The Dreaded Git Rebase](015-Rebasing/README.md) | Rebase vs merge, the golden rule, rebase conflicts |
| 016 | [🧹 Interactive Rebase](016-Cleaning_Up_History_With_Interactive_Rebase/README.md) | `rebase -i`: reword, squash, fixup, drop |
| 017 | [🏷️ Git Tags](017-Git_Tags/README.md) | Semantic versioning, lightweight and annotated tags, pushing tags |
| 018 | [🔬 Git Behind The Scenes](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) | `.git` internals, SHA-1, blobs, trees, commits |
| 019 | [🛟 Reflog: Retrieving Lost Work](019-Reflog_Retrieving_Lost_Work/README.md) | `reflog`, `@{n}` and time references, rescuing commits |
| 020 | [⚡ Writing Custom Git Aliases](020-Writing_Custom_Git_Aliases/README.md) | Global config, writing aliases, aliases with arguments |

---

## 🧠 Core Concepts At A Glance

### Git vs GitHub

| Git | GitHub |
|---|---|
| A **version control system** that runs **locally** on your machine | A **hosting service** for Git repositories in the cloud |
| Works fully offline | Adds collaboration: pull requests, issues, forks, Pages, Gists |
| Created by Linus Torvalds (2005) | Owned by Microsoft (since 2018) |

### The Three Areas & The Basic Workflow

```text
 Working Directory ──git add──▶ Staging Area ──git commit──▶ Local Repository ──git push──▶ Remote (GitHub)
        ▲                                                         ▲    │                       │
        │                                                         │    └──── git fetch ◀───────┤
        └──────────────────────────── git pull (fetch + merge) ◀──┴────────────────────────────┘
```

1. **Work** on files in the working directory.
2. **Stage** the changes you want with `git add`.
3. **Commit** them as a snapshot with `git commit -m "message"`.
4. **Share** with `git push`, and **get others' work** with `git fetch` / `git pull`.

### Key Ideas

- **Commit**: a snapshot of the project, identified by a 40-character **SHA-1 hash**. Each commit points to its parent(s).
- **Branch**: a lightweight, movable **pointer to a commit**. New work goes on branches; `main`/`master` is the official history.
- **HEAD**: a pointer to **where you are now**, usually a branch. If HEAD points directly at a commit, you're in **detached HEAD**.
- **Merge**: combines branches. Either a **fast-forward** or a new **merge commit**. Conflicts are resolved by hand.
- **Rebase**: replays commits on a new base for a **linear history**. ⚠️ **Never rebase commits others already have.**
- **Remote**: a named URL for another copy of the repo (`origin`, `upstream`). `origin/main` is a **remote tracking branch**.
- **Tag**: a **fixed label** for a commit, usually a release version (`v1.2.3`, semantic versioning).
- **Git objects**: Git is a **key-value store** of **blobs** (file contents), **trees** (directories), **commits** and **annotated tags**.
- **Reflog**: a **local** history of where HEAD and branch tips have been. It's your safety net for recovering "lost" commits.

### Undoing Things: Which Command?

| Situation | Command |
|---|---|
| Discard changes in a file (not staged) | `git restore <file>` |
| Unstage a file (keep the changes) | `git restore --staged <file>` |
| Fix the last commit (message or forgotten file) | `git commit --amend` |
| Look at an old commit | `git checkout <hash>` (detached HEAD) |
| Undo local commits, keep the changes | `git reset <hash>` |
| Undo local commits **and** the changes | `git reset --hard <hash>` |
| Undo a commit that's **already shared** | `git revert <hash>` |
| Get back "lost" commits after reset or rebase | `git reflog` → `git reset --hard <ref>@{n}` |

### Collaboration Workflows

| Workflow | How It Works |
|---|---|
| **Centralized** | Everyone commits to `main`. Simple, but leads to conflicts and broken code |
| **Feature branch** | All work happens on branches, merged into `main` (usually via **pull requests**) |
| **Fork & clone** | Fork the repo on GitHub → clone your fork → add `upstream` → push to your fork → open a PR |

---

## 📚 Detailed Topic Index

Every topic in the course, linked straight to its notes.

### [📚 000 - Resources](000-Resources/README.md)

1. [Resources](000-Resources/README.md#1-resources)

### [🧭 001 - Course Orientation](001-Course_Orientation/README.md)

1. [Welcome To The Course](001-Course_Orientation/README.md#1-welcome-to-the-course)
2. [Join Our Community](001-Course_Orientation/README.md#2-join-our-community)
3. [What The Course Covers](001-Course_Orientation/README.md#3-what-the-course-covers)

### [🌱 002 - Introducing Git](002-Introducing_Git/README.md)

1. [Resources](002-Introducing_Git/README.md#1-resources)
2. [What Exactly Is Git?](002-Introducing_Git/README.md#2-what-exactly-is-git)
3. [Visualizing Git](002-Introducing_Git/README.md#3-visualizing-git)
4. [A Quick History Of Git](002-Introducing_Git/README.md#4-a-quick-history-of-git)
5. [Who Uses Git?](002-Introducing_Git/README.md#5-who-uses-git)
6. [Git Vs GitHub: What's The Difference?](002-Introducing_Git/README.md#6-git-vs-github-whats-the-difference)

### [⚙️ 003 - Installation And Setup](003-Installation_And_Setup/README.md)

1. [Resources](003-Installation_And_Setup/README.md#1-resources)
2. [Installing Git: Terminal Vs GUIs](003-Installation_And_Setup/README.md#2-installing-git-terminal-vs-guis)
3. [Windows Git Installation](003-Installation_And_Setup/README.md#3-windows-git-installation)
4. [Mac Git Installation](003-Installation_And_Setup/README.md#4-mac-git-installation)
5. [Configuring Your Git Name And Email](003-Installation_And_Setup/README.md#5-configuring-your-git-name-and-email)
6. [Installing GitKraken (Our GUI)](003-Installation_And_Setup/README.md#6-installing-gitkraken-our-gui)
7. [Terminal Crash Course: Navigation](003-Installation_And_Setup/README.md#7-terminal-crash-course-navigation)
8. [Terminal Crash Course: Creating Files And Folders](003-Installation_And_Setup/README.md#8-terminal-crash-course-creating-files-and-folders)
9. [Terminal Crash Course: Deleting Files And Folders](003-Installation_And_Setup/README.md#9-terminal-crash-course-deleting-files-and-folders)

### [🧱 004 - The Very Basics Of Git: Adding & Committing](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md)

1. [Resources](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#1-resources)
2. [What Is A Git Repo?](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#2-what-is-a-git-repo)
3. [Git Init And Git Status](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#3-git-init-and-git-status)
4. [The Mysterious .git Folder](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#4-the-mysterious-git-folder)
5. [A Common Early Git Mistake](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#5-a-common-early-git-mistake)
6. [The Committing Workflow Overview](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#6-the-committing-workflow-overview)
7. [Staging Changes With Git Add](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#7-staging-changes-with-git-add)
8. [The Git Commit Command](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#8-the-git-commit-command)
9. [The Git Log Command](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#9-the-git-log-command)
10. [Committing Exercise](004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md#10-committing-exercise)

### [📝 005 - Commits In Detail](005-Commits_In_Detail/README.md)

1. [Resources](005-Commits_In_Detail/README.md#1-resources)
2. [Navigating The Git Documentation](005-Commits_In_Detail/README.md#2-navigating-the-git-documentation)
3. [Keeping Your Commits Atomic](005-Commits_In_Detail/README.md#3-keeping-your-commits-atomic)
4. [Commit Messages: Present Or Past Tense?](005-Commits_In_Detail/README.md#4-commit-messages-present-or-past-tense)
5. [Escaping Vim & Configuring Git's Default Editor](005-Commits_In_Detail/README.md#5-escaping-vim--configuring-gits-default-editor)
6. [A Closer Look At The Git Log Command](005-Commits_In_Detail/README.md#6-a-closer-look-at-the-git-log-command)
7. [Committing With A GUI](005-Commits_In_Detail/README.md#7-committing-with-a-gui)
8. [Fixing Mistakes With Amend](005-Commits_In_Detail/README.md#8-fixing-mistakes-with-amend)
9. [Ignoring Files With .gitignore](005-Commits_In_Detail/README.md#9-ignoring-files-with-gitignore)

### [🌿 006 - Working With Branches](006-Working_With_Branches/README.md)

1. [Resources](006-Working_With_Branches/README.md#1-resources)
2. [Introducing Branches](006-Working_With_Branches/README.md#2-introducing-branches)
3. [The Master Branch (Or Is It Main?)](006-Working_With_Branches/README.md#3-the-master-branch-or-is-it-main)
4. [What On Earth Is HEAD?](006-Working_With_Branches/README.md#4-what-on-earth-is-head)
5. [Viewing All Branches With Git Branch](006-Working_With_Branches/README.md#5-viewing-all-branches-with-git-branch)
6. [Creating & Switching Branches](006-Working_With_Branches/README.md#6-creating--switching-branches)
7. [More Practice With Branching](006-Working_With_Branches/README.md#7-more-practice-with-branching)
8. [Another Option: Git Checkout Vs Git Switch](006-Working_With_Branches/README.md#8-another-option-git-checkout-vs-git-switch)
9. [Switching Branches With Unstaged Changes](006-Working_With_Branches/README.md#9-switching-branches-with-unstaged-changes)
10. [Deleting & Renaming Branches](006-Working_With_Branches/README.md#10-deleting--renaming-branches)
11. [How Git Stores HEAD & Branches](006-Working_With_Branches/README.md#11-how-git-stores-head--branches)
12. [Branching Exercise](006-Working_With_Branches/README.md#12-branching-exercise)

### [🔀 007 - Merging Branches](007-Merging_Branches/README.md)

1. [Resources](007-Merging_Branches/README.md#1-resources)
2. [An Introduction To Merging](007-Merging_Branches/README.md#2-an-introduction-to-merging)
3. [Performing A Fast Forward Merge](007-Merging_Branches/README.md#3-performing-a-fast-forward-merge)
4. [Visualizing Merges](007-Merging_Branches/README.md#4-visualizing-merges)
5. [Generating Merge Commits](007-Merging_Branches/README.md#5-generating-merge-commits)
6. [Oh No! Merge Conflicts!](007-Merging_Branches/README.md#6-oh-no-merge-conflicts)
7. [Resolving Merge Conflicts](007-Merging_Branches/README.md#7-resolving-merge-conflicts)
8. [Merging Exercises](007-Merging_Branches/README.md#8-merging-exercises)

### [🔍 008 - Comparing Changes With Git Diff](008-Comparing_Changes_With_Git_Diff/README.md)

1. [Resources](008-Comparing_Changes_With_Git_Diff/README.md#1-resources)
2. [Introducing The Git Diff Command](008-Comparing_Changes_With_Git_Diff/README.md#2-introducing-the-git-diff-command)
3. [A Guide To Reading Diffs](008-Comparing_Changes_With_Git_Diff/README.md#3-a-guide-to-reading-diffs)
4. [Viewing Unstaged Changes](008-Comparing_Changes_With_Git_Diff/README.md#4-viewing-unstaged-changes)
5. [Viewing Working Directory Changes](008-Comparing_Changes_With_Git_Diff/README.md#5-viewing-working-directory-changes)
6. [Viewing Staged Changes](008-Comparing_Changes_With_Git_Diff/README.md#6-viewing-staged-changes)
7. [Diffing Specific Files](008-Comparing_Changes_With_Git_Diff/README.md#7-diffing-specific-files)
8. [Comparing Changes Across Branches](008-Comparing_Changes_With_Git_Diff/README.md#8-comparing-changes-across-branches)
9. [Comparing Changes Across Commits](008-Comparing_Changes_With_Git_Diff/README.md#9-comparing-changes-across-commits)
10. [Visualizing Diffs With GUIs](008-Comparing_Changes_With_Git_Diff/README.md#10-visualizing-diffs-with-guis)
11. [Diff Exercise](008-Comparing_Changes_With_Git_Diff/README.md#11-diff-exercise)

### [🫙 009 - The Ins And Outs Of Stashing](009-Ins_And_Outs_Of_Stashing/README.md)

1. [Resources](009-Ins_And_Outs_Of_Stashing/README.md#1-resources)
2. [Why We Need Git Stash](009-Ins_And_Outs_Of_Stashing/README.md#2-why-we-need-git-stash)
3. [Stashing Basics: Git Stash Save & Pop](009-Ins_And_Outs_Of_Stashing/README.md#3-stashing-basics-git-stash-save--pop)
4. [Practicing With Git Stash Apply](009-Ins_And_Outs_Of_Stashing/README.md#4-practicing-with-git-stash-apply)
5. [Working With Multiple Stashes](009-Ins_And_Outs_Of_Stashing/README.md#5-working-with-multiple-stashes)
6. [Dropping & Clearing The Stash](009-Ins_And_Outs_Of_Stashing/README.md#6-dropping--clearing-the-stash)
7. [Stashing Exercise](009-Ins_And_Outs_Of_Stashing/README.md#7-stashing-exercise)

### [⏪ 010 - Undoing Changes & Time Traveling](010-Undoing_Changes_And_Time_Traveling/README.md)

1. [Resources](010-Undoing_Changes_And_Time_Traveling/README.md#1-resources)
2. [Checking Out Old Commits](010-Undoing_Changes_And_Time_Traveling/README.md#2-checking-out-old-commits)
3. [Re-Attaching Our Detached HEAD!](010-Undoing_Changes_And_Time_Traveling/README.md#3-re-attaching-our-detached-head)
4. [Referencing Commits Relative To HEAD](010-Undoing_Changes_And_Time_Traveling/README.md#4-referencing-commits-relative-to-head)
5. [Discarding Changes With Git Checkout](010-Undoing_Changes_And_Time_Traveling/README.md#5-discarding-changes-with-git-checkout)
6. [Un-Modifying With Git Restore](010-Undoing_Changes_And_Time_Traveling/README.md#6-un-modifying-with-git-restore)
7. [Un-Staging Changes With Git Restore](010-Undoing_Changes_And_Time_Traveling/README.md#7-un-staging-changes-with-git-restore)
8. [Undoing Commits With Git Reset](010-Undoing_Changes_And_Time_Traveling/README.md#8-undoing-commits-with-git-reset)
9. [Reverting Commits With Git Revert](010-Undoing_Changes_And_Time_Traveling/README.md#9-reverting-commits-with-git-revert)
10. [Undoing Changes Exercise](010-Undoing_Changes_And_Time_Traveling/README.md#10-undoing-changes-exercise)

### [🐙 011 - GitHub: The Basics](011-Github_The_Basics/README.md)

1. [Resources](011-Github_The_Basics/README.md#1-resources)
2. [What Does GitHub Do For Us?](011-Github_The_Basics/README.md#2-what-does-github-do-for-us)
3. [Why You Should Use GitHub!](011-Github_The_Basics/README.md#3-why-you-should-use-github)
4. [Cloning GitHub Repos With Git Clone](011-Github_The_Basics/README.md#4-cloning-github-repos-with-git-clone)
5. [Cloning Non-GitHub Repos](011-Github_The_Basics/README.md#5-cloning-non-github-repos)
6. [GitHub Setup: SSH Config](011-Github_The_Basics/README.md#6-github-setup-ssh-config)
7. [Creating Our First GitHub Repo!](011-Github_The_Basics/README.md#7-creating-our-first-github-repo)
8. [A Crash Course On Git Remotes](011-Github_The_Basics/README.md#8-a-crash-course-on-git-remotes)
9. [Introducing Git Push](011-Github_The_Basics/README.md#9-introducing-git-push)
10. [A Closer Look At Git Push](011-Github_The_Basics/README.md#10-a-closer-look-at-git-push)
11. [Another GitHub Workflow: Cloning First](011-Github_The_Basics/README.md#11-another-github-workflow-cloning-first)
12. [Main & Master: GitHub Default Branches](011-Github_The_Basics/README.md#12-main--master-github-default-branches)

### [🔄 012 - Fetching & Pulling](012-Fetching_And_Pulling/README.md)

1. [Remote Tracking Branches: WTF Are They?](012-Fetching_And_Pulling/README.md#1-remote-tracking-branches-wtf-are-they)
2. [Checking Out Remote Tracking Branches](012-Fetching_And_Pulling/README.md#2-checking-out-remote-tracking-branches)
3. [Working With Remote Branches](012-Fetching_And_Pulling/README.md#3-working-with-remote-branches)
4. [Git Fetch: The Basics](012-Fetching_And_Pulling/README.md#4-git-fetch-the-basics)
5. [Git Pull: The Basics](012-Fetching_And_Pulling/README.md#5-git-pull-the-basics)
6. [Git Pull & Merge Conflicts / An Even Easier Syntax](012-Fetching_And_Pulling/README.md#6-git-pull--merge-conflicts--an-even-easier-syntax)

### [🎒 013 - GitHub Grab Bag: Odds & Ends](013-Github_Grab_Bag_Odds_And_Ends/README.md)

1. [GitHub Repo Visibility: Public Vs. Private](013-Github_Grab_Bag_Odds_And_Ends/README.md#1-github-repo-visibility-public-vs-private)
2. [Adding GitHub Collaborators](013-Github_Grab_Bag_Odds_And_Ends/README.md#2-adding-github-collaborators)
3. [What Are READMEs?](013-Github_Grab_Bag_Odds_And_Ends/README.md#3-what-are-readmes)
4. [A Markdown Crash Course](013-Github_Grab_Bag_Odds_And_Ends/README.md#4-a-markdown-crash-course)
5. [Creating GitHub Gists](013-Github_Grab_Bag_Odds_And_Ends/README.md#5-creating-github-gists)
6. [Introducing GitHub Pages](013-Github_Grab_Bag_Odds_And_Ends/README.md#6-introducing-github-pages)
7. [GitHub Pages Demo](013-Github_Grab_Bag_Odds_And_Ends/README.md#7-github-pages-demo)

### [🤝 014 - Git Collaboration Workflows](014-Git_Collaboration_Workflow/README.md)

1. [The Pitfalls Of A Centralized Workflow](014-Git_Collaboration_Workflow/README.md#1-the-pitfalls-of-a-centralized-workflow)
2. [Feature Branch Workflow](014-Git_Collaboration_Workflow/README.md#2-feature-branch-workflow)
3. [Merging Feature Branches](014-Git_Collaboration_Workflow/README.md#3-merging-feature-branches)
4. [Introducing Pull Requests](014-Git_Collaboration_Workflow/README.md#4-introducing-pull-requests)
5. [Merging Pull Requests With Conflicts](014-Git_Collaboration_Workflow/README.md#5-merging-pull-requests-with-conflicts)
6. [Configuring Branch Protection Rules](014-Git_Collaboration_Workflow/README.md#6-configuring-branch-protection-rules)
7. [Introducing Forking](014-Git_Collaboration_Workflow/README.md#7-introducing-forking)
8. [The Fork & Clone Workflow](014-Git_Collaboration_Workflow/README.md#8-the-fork--clone-workflow)

### [🪜 015 - The Dreaded Git Rebase](015-Rebasing/README.md)

1. [Why Is Rebasing Scary? Is It?](015-Rebasing/README.md#1-why-is-rebasing-scary-is-it)
2. [Comparing Merging & Rebasing](015-Rebasing/README.md#2-comparing-merging--rebasing)
3. [The Golden Rule: When NOT To Rebase](015-Rebasing/README.md#3-the-golden-rule-when-not-to-rebase)
4. [Handling Conflicts & Rebasing](015-Rebasing/README.md#4-handling-conflicts--rebasing)

### [🧹 016 - Cleaning Up History With Interactive Rebase](016-Cleaning_Up_History_With_Interactive_Rebase/README.md)

1. [Introducing Interactive Rebase](016-Cleaning_Up_History_With_Interactive_Rebase/README.md#1-introducing-interactive-rebase)
2. [Fixing Up & Squashing Commits With Interactive Rebase](016-Cleaning_Up_History_With_Interactive_Rebase/README.md#2-fixing-up--squashing-commits-with-interactive-rebase)

### [🏷️ 017 - Git Tags: Marking Important Moments In History](017-Git_Tags/README.md)

1. [The Idea Behind Git Tags](017-Git_Tags/README.md#1-the-idea-behind-git-tags)
2. [A Side Note On Semantic Versioning](017-Git_Tags/README.md#2-a-side-note-on-semantic-versioning)
3. [Viewing & Searching Tags](017-Git_Tags/README.md#3-viewing--searching-tags)
4. [Comparing Tags With Git Diff](017-Git_Tags/README.md#4-comparing-tags-with-git-diff)
5. [Creating Lightweight Tags](017-Git_Tags/README.md#5-creating-lightweight-tags)
6. [Creating Annotated Tags](017-Git_Tags/README.md#6-creating-annotated-tags)
7. [Tagging Previous Commits](017-Git_Tags/README.md#7-tagging-previous-commits)
8. [Replacing Tags With Force](017-Git_Tags/README.md#8-replacing-tags-with-force)
9. [Deleting Tags](017-Git_Tags/README.md#9-deleting-tags)
10. [IMPORTANT: Pushing Tags](017-Git_Tags/README.md#10-important-pushing-tags)

### [🔬 018 - Git Behind The Scenes: Hashing & Objects](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md)

1. [Working With The Local Config File](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#1-working-with-the-local-config-file)
2. [Inside Git: The Refs Directory](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#2-inside-git-the-refs-directory)
3. [Inside Git: The HEAD File](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#3-inside-git-the-head-file)
4. [Inside Git: The Objects Folder](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#4-inside-git-the-objects-folder)
5. [A Crash Course On Hashing Functions](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#5-a-crash-course-on-hashing-functions)
6. [Git As A Key-Value Datastore](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#6-git-as-a-key-value-datastore)
7. [Hashing With Git Hash-Object](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#7-hashing-with-git-hash-object)
8. [Retrieving Data With Git Cat-File](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#8-retrieving-data-with-git-cat-file)
9. [Deep Dive Into Git Objects: Blobs](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#9-deep-dive-into-git-objects-blobs)
10. [Deep Dive Into Git Objects: Trees](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#10-deep-dive-into-git-objects-trees)
11. [Deep Dive Into Git Objects: Commits](018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md#11-deep-dive-into-git-objects-commits)

### [🛟 019 - The Power Of Reflog: Retrieving "Lost" Work](019-Reflog_Retrieving_Lost_Work/README.md)

1. [Introducing Reflogs](019-Reflog_Retrieving_Lost_Work/README.md#1-introducing-reflogs)
2. [The Limitations Of Reflogs](019-Reflog_Retrieving_Lost_Work/README.md#2-the-limitations-of-reflogs)
3. [The Git Reflog Show Command](019-Reflog_Retrieving_Lost_Work/README.md#3-the-git-reflog-show-command)
4. [Passing Reflog References Around](019-Reflog_Retrieving_Lost_Work/README.md#4-passing-reflog-references-around)
5. [Time-Based Reflog Qualifiers](019-Reflog_Retrieving_Lost_Work/README.md#5-time-based-reflog-qualifiers)
6. [Rescuing Lost Commits With Reflog](019-Reflog_Retrieving_Lost_Work/README.md#6-rescuing-lost-commits-with-reflog)
7. [Undoing A Rebase With Reflog: It's A Miracle!](019-Reflog_Retrieving_Lost_Work/README.md#7-undoing-a-rebase-with-reflog-its-a-miracle)

### [⚡ 020 - Writing Custom Git Aliases](020-Writing_Custom_Git_Aliases/README.md)

1. [The Global Git Config File](020-Writing_Custom_Git_Aliases/README.md#1-the-global-git-config-file)
2. [Writing Our First Git Alias](020-Writing_Custom_Git_Aliases/README.md#2-writing-our-first-git-alias)
3. [Setting Aliases From The Command Line](020-Writing_Custom_Git_Aliases/README.md#3-setting-aliases-from-the-command-line)
4. [Aliases With Arguments](020-Writing_Custom_Git_Aliases/README.md#4-aliases-with-arguments)
5. [Exploring Existing Useful Aliases Online](020-Writing_Custom_Git_Aliases/README.md#5-exploring-existing-useful-aliases-online)


---

## 🧾 Complete Git Command Cheat Sheet

### ⚙️ Setup & Configuration

| Command | Description |
|---|---|
| `git --version` | Check the installed Git version |
| `git config --global user.name "Your Name"` | Set your name for all repos |
| `git config --global user.email "you@example.com"` | Set your email for all repos |
| `git config --local user.name "Name"` | Set a value for the current repo only |
| `git config --global core.editor "code --wait"` | Use VS Code as Git's editor |
| `git config --global init.defaultBranch main` | Default branch name for new repos |
| `git config --global --edit` / `--list` | Edit / list global settings (`~/.gitconfig`) |
| `git config --global alias.s status` | Create an alias (`git s`) |

### 🖥️ Terminal Basics

| Command | Description |
|---|---|
| `pwd` / `ls` / `ls -a` | Print the current folder / list files / include hidden files |
| `cd <dir>` / `cd ..` | Change directory / go up one level |
| `mkdir <dir>` / `touch <file>` | Create a folder / create a file |
| `rm <file>` / `rm -rf <dir>` | Delete a file / delete a folder and its contents (careful!) |

### 🧱 Creating Repos & Committing

| Command | Description |
|---|---|
| `git init` | Turn the current folder into a Git repo |
| `git status` | Show changed, staged and untracked files |
| `git add <file>` / `git add .` | Stage a file / stage everything |
| `git commit -m "message"` | Commit staged changes |
| `git commit -am "message"` | Stage tracked files and commit in one step |
| `git commit --amend` | Change the last commit (message or content) |
| `git log` | Show commit history |
| `git log --oneline` | One line per commit |
| `git log --oneline --graph --all` | Visual branch graph |
| `git help <command>` / `git <command> --help` | Open the docs |
| `.gitignore` | List files and patterns Git should ignore |

### 🌿 Branching & Merging

| Command | Description |
|---|---|
| `git branch` / `git branch -a` / `git branch -r` | List local / all / remote branches |
| `git branch <name>` | Create a branch (without switching) |
| `git switch <name>` / `git checkout <name>` | Switch branches |
| `git switch -c <name>` / `git checkout -b <name>` | Create and switch |
| `git branch -d <name>` / `git branch -D <name>` | Delete a merged branch / force delete |
| `git branch -m <new-name>` | Rename the current branch |
| `git merge <branch>` | Merge `<branch>` into the current branch |
| `git merge --no-ff <branch>` | Merge and always create a merge commit |
| `git merge --abort` | Cancel a merge with conflicts |

### 🔍 Diffing

| Command | Description |
|---|---|
| `git diff` | Unstaged changes (working directory vs staging area) |
| `git diff HEAD` | All changes since the last commit (staged + unstaged) |
| `git diff --staged` / `--cached` | Staged changes vs the last commit |
| `git diff <file>` | Limit any diff to one file |
| `git diff branch1..branch2` | Compare two branches |
| `git diff <commit1>..<commit2>` | Compare two commits |
| `git diff <tag1> <tag2>` | Compare two tags |

### 🫙 Stashing

| Command | Description |
|---|---|
| `git stash` / `git stash -u` | Stash changes / include untracked files |
| `git stash push -m "msg"` | Stash with a message |
| `git stash list` | List stashes |
| `git stash pop` | Apply the latest stash and remove it |
| `git stash apply [stash@{n}]` | Apply a stash and keep it |
| `git stash drop stash@{n}` / `git stash clear` | Delete one stash / delete all stashes |

### ⏪ Undoing Changes & Time Travel

| Command | Description |
|---|---|
| `git checkout <hash>` | Look at an old commit (detached HEAD) |
| `git checkout HEAD~1` | Go to the parent of HEAD |
| `git switch -` | Go back to the previous branch |
| `git restore <file>` | Discard unstaged changes to a file |
| `git restore --source HEAD~1 <file>` | Restore a file from an older commit |
| `git restore --staged <file>` | Unstage a file |
| `git reset <hash>` | Move the branch back, keep changes in the working directory |
| `git reset --hard <hash>` | Move the branch back and **discard** the changes |
| `git revert <hash>` | Make a new commit that undoes `<hash>` (safe for shared history) |

### 🐙 Remotes & GitHub

| Command | Description |
|---|---|
| `git clone <url>` | Copy a remote repo to your machine |
| `ssh-keygen -t ed25519 -C "you@example.com"` | Generate an SSH key for GitHub |
| `git remote -v` | List remotes |
| `git remote add <name> <url>` | Add a remote (e.g. `origin`, `upstream`) |
| `git remote rename <old> <new>` / `git remote remove <name>` | Rename / remove a remote |
| `git push <remote> <branch>` | Push a branch |
| `git push -u origin <branch>` | Push and set the upstream (after that, plain `git push`) |
| `git push <remote> <local>:<remote-branch>` | Push a local branch to a differently named remote branch |
| `git switch <remote-branch-name>` | Create a local branch tracking `origin/<name>` |
| `git fetch [<remote> [<branch>]]` | Download changes, update remote tracking branches only |
| `git pull [<remote> <branch>]` | `fetch` + `merge` into the current branch |

### 🤝 Collaboration (Fork & Clone)

| Command | Description |
|---|---|
| `git clone <your-fork-url>` | Clone your fork (`origin`) |
| `git remote add upstream <original-url>` | Track the original repo |
| `git pull upstream main` | Keep your `main` up to date with the original |
| `git push origin <feature>` | Push to your fork, then open a pull request on GitHub |

### 🪜 Rebasing

| Command | Description |
|---|---|
| `git rebase main` | Replay the current branch on top of `main` |
| `git rebase --continue` / `--abort` / `--skip` | Continue / cancel / skip during a rebase |
| `git rebase -i HEAD~n` | Interactively edit the last `n` commits |
| `pick` / `reword` / `edit` / `squash` / `fixup` / `drop` | Interactive rebase commands |

### 🏷️ Tags

| Command | Description |
|---|---|
| `git tag` / `git tag -l "*beta*"` | List tags / search tags |
| `git tag <name>` | Create a lightweight tag on HEAD |
| `git tag -a <name> -m "msg"` | Create an annotated tag |
| `git tag <name> <hash>` | Tag an older commit |
| `git tag -f <name> <hash>` | Move an existing tag |
| `git tag -d <name>` | Delete a tag |
| `git show <tag>` | Show tag details |
| `git push --tags` / `git push origin <tag>` | Push all tags / one tag |

### 🔬 Git Internals

| Command | Description |
|---|---|
| `cat .git/HEAD` | See where HEAD points |
| `cat .git/refs/heads/<branch>` | See a branch's tip commit |
| `git hash-object <file>` / `-w` | Hash content / hash and store it |
| `echo 'hello' \| git hash-object --stdin -w` | Hash and store stdin content |
| `git cat-file -p <hash>` | Pretty-print an object |
| `git cat-file -t <hash>` | Show an object's type (blob/tree/commit/tag) |
| `git cat-file -p main^{tree}` | Show the root tree of `main` |

### 🛟 Reflog

| Command | Description |
|---|---|
| `git reflog` / `git reflog show HEAD` | Show HEAD's movement history |
| `git reflog show <branch>` | Show a branch tip's history |
| `git checkout HEAD@{2}` | Go to where HEAD was 2 moves ago |
| `git diff HEAD@{0} HEAD@{5}` | Compare reflog positions |
| `git diff main@{0} main@{yesterday}` | Time-based references |
| `git reset --hard <branch>@{1}` | Undo a bad reset or rebase |

---

## 📄 Offline Slide PDFs

All the course slides are stored in [000-Resources/001-Resources/Resources](000-Resources/001-Resources/Resources/):

| # | Slides | Section(s) |
|---|---|---|
| 1 | [Intro](000-Resources/001-Resources/Resources/001-Git_And_Github_Intro.pdf) | 002 |
| 2 | [Installation](000-Resources/001-Resources/Resources/002-Git_And_GIthub_Installation.pdf) | 003 |
| 3 | [Basics](000-Resources/001-Resources/Resources/003_Git_And_Github_Basic.pdf) | 004 |
| 4 | [Committing In Detail](000-Resources/001-Resources/Resources/004_Git_And_Github_Basic_Committing_In_Detail.pdf) | 005 |
| 5 | [Branching](000-Resources/001-Resources/Resources/005_Git_And_Github_Branching.pdf) | 006 |
| 6 | [Merging](000-Resources/001-Resources/Resources/006_Git_And_Github_Merging.pdf) | 007 |
| 7 | [Diff](000-Resources/001-Resources/Resources/007_Git_And_Github_Diff.pdf) | 008 |
| 8 | [Stashing](000-Resources/001-Resources/Resources/008_Git_And_Github_Stashing.pdf) | 009 |
| 9 | [Undoing Stuff](000-Resources/001-Resources/Resources/009_Git_And_Github_UndoingStuff.pdf) | 010 |
| 10 | [GitHub Basics](000-Resources/001-Resources/Resources/010_Git_And_Github_GithubBasics.pdf) | 011 |
| 11 | [Fetch And Pull](000-Resources/001-Resources/Resources/011_Git_And_Github_FetchAndPull.pdf) | 012 |
| 12 | [More GitHub](000-Resources/001-Resources/Resources/012_Git_And_Github_MoreGithub.pdf) | 013 |
| 13 | [Git Workflows](000-Resources/001-Resources/Resources/013_Git_And_Github_GitWorkflows.pdf) | 014 |
| 14 | [Rebasing](000-Resources/001-Resources/Resources/014_Git_And_Github_Rebasing.pdf) | 015, 016 |
| 15 | [Tags](000-Resources/001-Resources/Resources/015_Git_And_Github_Tags.pdf) | 017 |
| 16 | [Behind The Scenes](000-Resources/001-Resources/Resources/016_Git_And_Github_BehindTheScenes.pdf) | 018 |
| 17 | [Reflogs](000-Resources/001-Resources/Resources/017_Git_And_Github_Reflogs.pdf) | 019 |
| 18 | [Aliases](000-Resources/001-Resources/Resources/018_Git_And_Github_Aliases.pdf) | 020 |

---

## 📂 Repository Structure

```text
.
├── README.md                         ← You are here (complete course note)
├── 000-Resources/
│   ├── README.md                     ← Section note
│   └── 001-Resources/Resources/*.pdf ← Offline slides
├── 001-Course_Orientation/
│   ├── README.md                     ← Section note (all topics + screenshots)
│   └── 001-Welcome_To_The_Course/
│       ├── Notes.sh                  ← Raw lecture notes
│       └── Resources/*.png           ← Lecture screenshots
├── ...
└── 020-Writing_Custom_Git_Aliases/
    └── README.md
```

---

⭐ **Happy Gitting!** Start at [001 - Course Orientation](001-Course_Orientation/README.md), or jump to any section in the [Course Map](#️-course-map).
