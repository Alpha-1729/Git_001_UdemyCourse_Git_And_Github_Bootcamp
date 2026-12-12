# 📚 000 - Resources

[⬅️ Back to Course Home](../README.md)

This folder holds general reference material for the whole course: the slide decks as PDFs, a few useful links, a glossary of Git terms, and a guide to using these notes.

> 🎯 **Use this page to:** find the slides for any section, look up any Git word you don't understand, pick a study path, and find trusted extra learning resources.

---

## 📑 Topics

1. [Resources](#1-resources)

Extras: [🗺️ How To Use These Notes](#️-how-to-use-these-notes) · [📖 Git Glossary](#-git-glossary) · [🔐 Multiple GitHub Accounts With SSH](#-multiple-github-accounts-with-ssh-explained) · [🌐 More Learning Resources](#-more-learning-resources)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

### 🔗 Useful Links

| Resource | Link | What it's for |
|---|---|---|
| ASCII art images | <https://www.asciiart.eu/> | Fun text pictures for READMEs and terminal banners |
| Using multiple GitHub accounts with SSH keys | <https://gist.github.com/oanhnn/80a89405ab9023894df7> | Using a personal and a work GitHub account on the same computer (explained [below](#-multiple-github-accounts-with-ssh-explained)) |

### 📄 Course Slide Decks (PDF)

Each section of the course has a slide deck. All of them are stored in [001-Resources/Resources](001-Resources/Resources/).

| # | Slide Deck | Related Section |
|---|---|---|
| 01 | [Git And GitHub Intro](001-Resources/Resources/001-Git_And_Github_Intro.pdf) | [002 - Introducing Git](../002-Introducing_Git/README.md) |
| 02 | [Git And GitHub Installation](001-Resources/Resources/002-Git_And_GIthub_Installation.pdf) | [003 - Installation And Setup](../003-Installation_And_Setup/README.md) |
| 03 | [Git Basics](001-Resources/Resources/003_Git_And_Github_Basic.pdf) | [004 - Adding And Committing](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md) |
| 04 | [Committing In Detail](001-Resources/Resources/004_Git_And_Github_Basic_Committing_In_Detail.pdf) | [005 - Commits In Detail](../005-Commits_In_Detail/README.md) |
| 05 | [Branching](001-Resources/Resources/005_Git_And_Github_Branching.pdf) | [006 - Working With Branches](../006-Working_With_Branches/README.md) |
| 06 | [Merging](001-Resources/Resources/006_Git_And_Github_Merging.pdf) | [007 - Merging Branches](../007-Merging_Branches/README.md) |
| 07 | [Diff](001-Resources/Resources/007_Git_And_Github_Diff.pdf) | [008 - Git Diff](../008-Comparing_Changes_With_Git_Diff/README.md) |
| 08 | [Stashing](001-Resources/Resources/008_Git_And_Github_Stashing.pdf) | [009 - Stashing](../009-Ins_And_Outs_Of_Stashing/README.md) |
| 09 | [Undoing Stuff](001-Resources/Resources/009_Git_And_Github_UndoingStuff.pdf) | [010 - Undoing Changes](../010-Undoing_Changes_And_Time_Traveling/README.md) |
| 10 | [GitHub Basics](001-Resources/Resources/010_Git_And_Github_GithubBasics.pdf) | [011 - GitHub The Basics](../011-Github_The_Basics/README.md) |
| 11 | [Fetch And Pull](001-Resources/Resources/011_Git_And_Github_FetchAndPull.pdf) | [012 - Fetching And Pulling](../012-Fetching_And_Pulling/README.md) |
| 12 | [More GitHub](001-Resources/Resources/012_Git_And_Github_MoreGithub.pdf) | [013 - GitHub Odds And Ends](../013-Github_Grab_Bag_Odds_And_Ends/README.md) |
| 13 | [Git Workflows](001-Resources/Resources/013_Git_And_Github_GitWorkflows.pdf) | [014 - Collaboration Workflow](../014-Git_Collaboration_Workflow/README.md) |
| 14 | [Rebasing](001-Resources/Resources/014_Git_And_Github_Rebasing.pdf) | [015 - Rebasing](../015-Rebasing/README.md) & [016 - Interactive Rebase](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md) |
| 15 | [Tags](001-Resources/Resources/015_Git_And_Github_Tags.pdf) | [017 - Git Tags](../017-Git_Tags/README.md) |
| 16 | [Behind The Scenes](001-Resources/Resources/016_Git_And_Github_BehindTheScenes.pdf) | [018 - Behind The Scenes](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) |
| 17 | [Reflogs](001-Resources/Resources/017_Git_And_Github_Reflogs.pdf) | [019 - Reflog](../019-Reflog_Retrieving_Lost_Work/README.md) |
| 18 | [Aliases](001-Resources/Resources/018_Git_And_Github_Aliases.pdf) | [020 - Custom Aliases](../020-Writing_Custom_Git_Aliases/README.md) |

> 💡 The PDFs are offline copies of the course slides. Open them next to the section notes and use them as visual revision cards.

---

## 🗺️ How To Use These Notes

### How every section note is organized

Every section folder (`001`–`020`) has a `README.md` with the same layout, so you always know where to look:

```text
┌──────────────────────────────────────────────────────────┐
│ 🎯 Learning goals: what you'll be able to do             │
│ 📑 Topics: clickable list of every lecture               │
├──────────────────────────────────────────────────────────┤
│ For each topic:                                          │
│   📁 Folder link     (the lecture's raw files)           │
│   📝 Notes           (explanations, examples, diagrams)  │
│   ⚠️ Common mistakes / 💡 Tips                            │
│   🔗 References      (official docs)                     │
│   🖼️ Screenshots     (the lecture slides)                │
├──────────────────────────────────────────────────────────┤
│ 🧪 Hands-on walkthrough: commands to try yourself        │
│ 🧾 Quick reference: command cheat sheet for the section  │
│ ✅ Key takeaways: the must-remember points               │
└──────────────────────────────────────────────────────────┘
```

### Suggested study path

The sections build on each other. Follow the arrows if you're learning from scratch:

```text
 START
   │
   ▼
 002 What is Git ──▶ 003 Install & setup ──▶ 004 add / commit ──▶ 005 Commits in detail
                                                                         │
   ┌─────────────────────────────────────────────────────────────────────┘
   ▼
 006 Branches ──▶ 007 Merging ──▶ 008 Diff ──▶ 009 Stash ──▶ 010 Undoing changes
                                                                         │
   ┌─────────────────────────────────────────────────────────────────────┘
   ▼
 011 GitHub basics ──▶ 012 Fetch & pull ──▶ 013 GitHub extras ──▶ 014 Team workflows
                                                                         │
   ┌─────────────────────────────────────────────────────────────────────┘
   ▼
 015 Rebase ──▶ 016 Interactive rebase ──▶ 017 Tags ──▶ 018 Git internals ──▶ 019 Reflog ──▶ 020 Aliases
```

| If you want to... | Read |
|---|---|
| Start using Git on your own projects today | 002 → 003 → 004 → 005 |
| Work on features without breaking your main code | 006 → 007 |
| Fix a mistake | 010 (undoing), 019 (reflog: "I lost my commits!") |
| Put your code on GitHub and work with a team | 011 → 012 → 013 → 014 |
| Keep a clean, professional history | 015 → 016 |
| Mark releases like `v1.0.0` | 017 |
| Understand how Git really works inside | 018 |
| Type less | 020 |

### Tips for learning Git

1. **Type the commands yourself.** Reading isn't enough. Make a throwaway practice folder (e.g. `git-practice`) and try every example.
2. **Run `git status` constantly.** It's free, safe, and always tells you what's going on.
3. **Draw the commit graph.** Most confusion disappears once you sketch the commits, branches and HEAD on paper.
4. **Break things on purpose** in your practice repo, then use the "undo" sections to repair them.
5. **Don't memorize everything.** Use the 🧾 Quick Reference tables and the root [cheat sheet](../README.md#-complete-git-command-cheat-sheet).

---

## 📖 Git Glossary

Every important word in the course, in plain language, with the section that teaches it.

| Term | Plain-language meaning | Section |
|---|---|---|
| **Version control** | A system that records changes to files over time so you can go back to any earlier version | [002](../002-Introducing_Git/README.md) |
| **Git** | The most popular version control system. Runs locally on your computer | [002](../002-Introducing_Git/README.md) |
| **GitHub** | A website that hosts Git repositories online and adds collaboration tools | [002](../002-Introducing_Git/README.md), [011](../011-Github_The_Basics/README.md) |
| **Repository (repo)** | A project folder that Git is tracking, including its full history (stored in `.git`) | [004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md) |
| **Working directory** | The actual files you see and edit in the project folder | [004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md) |
| **Staging area (index)** | A "waiting room" where you place changes you want in the next commit | [004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md) |
| **Commit** | A saved snapshot of the staged changes, with a message, author and date | [004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md), [005](../005-Commits_In_Detail/README.md) |
| **Hash (SHA-1)** | The unique 40-character ID of a commit, e.g. `c1e1cb2...` | [005](../005-Commits_In_Detail/README.md), [018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) |
| **`.gitignore`** | A file listing files and folders Git should never track | [005](../005-Commits_In_Detail/README.md) |
| **Branch** | A movable pointer to a commit: an independent line of work | [006](../006-Working_With_Branches/README.md) |
| **`master` / `main`** | The usual name of the default branch. Just a normal branch | [006](../006-Working_With_Branches/README.md) |
| **HEAD** | A pointer to "where you are now", usually the current branch | [006](../006-Working_With_Branches/README.md) |
| **Detached HEAD** | HEAD points directly at a commit instead of a branch | [010](../010-Undoing_Changes_And_Time_Traveling/README.md) |
| **Merge** | Combining the work of one branch into another | [007](../007-Merging_Branches/README.md) |
| **Fast-forward merge** | A merge where Git just moves the branch pointer forward. No new commit | [007](../007-Merging_Branches/README.md) |
| **Merge commit** | A commit with two parents, created when both branches have new work | [007](../007-Merging_Branches/README.md) |
| **Merge conflict** | Both branches changed the same lines, so Git needs you to choose | [007](../007-Merging_Branches/README.md) |
| **Diff** | A display of exactly what changed between two versions | [008](../008-Comparing_Changes_With_Git_Diff/README.md) |
| **Stash** | A shelf for temporarily saving uncommitted work | [009](../009-Ins_And_Outs_Of_Stashing/README.md) |
| **Restore / Reset / Revert** | Ways to undo: discard file changes / move a branch back / add a commit that undoes another | [010](../010-Undoing_Changes_And_Time_Traveling/README.md) |
| **Remote** | A named link to another copy of the repo, usually on GitHub | [011](../011-Github_The_Basics/README.md) |
| **`origin`** | The default name for the remote you cloned from or first pushed to | [011](../011-Github_The_Basics/README.md) |
| **Clone** | Download a full copy of a remote repo, including history | [011](../011-Github_The_Basics/README.md) |
| **Push** | Upload your local commits to a remote | [011](../011-Github_The_Basics/README.md) |
| **SSH key** | A key pair that lets your computer prove its identity to GitHub without a password | [011](../011-Github_The_Basics/README.md) |
| **Remote tracking branch** | Your local bookmark of where a remote branch was, e.g. `origin/main` | [012](../012-Fetching_And_Pulling/README.md) |
| **Fetch** | Download new commits from a remote **without** changing your branches | [012](../012-Fetching_And_Pulling/README.md) |
| **Pull** | Fetch **and** merge into your current branch | [012](../012-Fetching_And_Pulling/README.md) |
| **Gist** | A small, shareable snippet of code on GitHub | [013](../013-Github_Grab_Bag_Odds_And_Ends/README.md) |
| **GitHub Pages** | Free static website hosting from a GitHub repo | [013](../013-Github_Grab_Bag_Odds_And_Ends/README.md) |
| **Pull request (PR)** | A GitHub request to review and merge a branch | [014](../014-Git_Collaboration_Workflow/README.md) |
| **Fork** | Your own GitHub copy of someone else's repo | [014](../014-Git_Collaboration_Workflow/README.md) |
| **`upstream`** | The usual remote name for the original repo you forked from | [014](../014-Git_Collaboration_Workflow/README.md) |
| **Rebase** | Replaying commits on top of another base for a straight, linear history | [015](../015-Rebasing/README.md) |
| **Interactive rebase** | `rebase -i`: edit, reorder, squash or drop commits | [016](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md) |
| **Squash / fixup** | Combining several commits into one | [016](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md) |
| **Tag** | A permanent label on a commit, usually a version like `v1.2.0` | [017](../017-Git_Tags/README.md) |
| **Semantic versioning** | The `MAJOR.MINOR.PATCH` version numbering scheme | [017](../017-Git_Tags/README.md) |
| **Blob / Tree** | Git objects storing file contents / folder listings | [018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) |
| **Reflog** | Your local diary of everywhere HEAD and branches have been | [019](../019-Reflog_Retrieving_Lost_Work/README.md) |
| **Alias** | A custom shortcut for a Git command, e.g. `git s` = `git status` | [020](../020-Writing_Custom_Git_Aliases/README.md) |

---

## 🔐 Multiple GitHub Accounts With SSH (Explained)

The gist linked above solves a common problem: **you have two GitHub accounts (e.g. personal and work) on one computer.** GitHub identifies you by your SSH key, and one key can only belong to one account, so you need **one key per account** plus a small config file that tells SSH which key to use.

```text
                     ┌──────────────────────┐
  git clone ... ───▶ │ ~/.ssh/config        │
                     │ picks the key based  │
                     │ on the "Host" alias  │
                     └─────────┬────────────┘
             github.com-personal│        │github.com-work
                               ▼        ▼
                  id_ed25519_personal   id_ed25519_work
                               │        │
                               ▼        ▼
                    GitHub (personal)  GitHub (work)
```

**Step 1: create one key per account**

```bash
ssh-keygen -t ed25519 -C "personal@example.com" -f ~/.ssh/id_ed25519_personal
ssh-keygen -t ed25519 -C "work@example.com"     -f ~/.ssh/id_ed25519_work
```

**Step 2: add each public key (`.pub` file) to the matching GitHub account:** *GitHub → Settings → SSH and GPG keys → New SSH key*.

**Step 3: create or edit `~/.ssh/config`**

```ssh-config
# Personal account
Host github.com-personal
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_personal

# Work account
Host github.com-work
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_work
```

**Step 4: test both connections**

```text
$ ssh -T git@github.com-personal
Hi my-personal-username! You've successfully authenticated, but GitHub does not provide shell access.

$ ssh -T git@github.com-work
Hi my-work-username! You've successfully authenticated, but GitHub does not provide shell access.
```

**Step 5: use the alias instead of `github.com` in repo URLs**

```bash
# Clone a work repo
git clone git@github.com-work:my-company/project.git

# Or point an existing repo at the right account
git remote set-url origin git@github.com-personal:my-personal-username/my-repo.git

# Make commits in this repo show the right identity
git config user.email "work@example.com"
```

> 💡 The SSH key decides **which account can push**. `user.name` and `user.email` decide **whose name appears on commits**. Set both correctly for each repo.

---

## 🌐 More Learning Resources

Trusted, free resources to go further. These are extras, not part of the course.

| Resource | Link | Best for |
|---|---|---|
| **Pro Git** (the official free book) | <https://git-scm.com/book/en/v2> | The deepest explanation of everything in Git |
| **Git reference docs** | <https://git-scm.com/docs> | Every command and option |
| **GitHub Docs** | <https://docs.github.com/> | Everything GitHub: PRs, Pages, SSH, Actions |
| **GitHub Git cheat sheet** (PDF) | <https://education.github.com/git-cheat-sheet-education.pdf> | A printable one-page summary |
| **Learn Git Branching** (interactive) | <https://learngitbranching.js.org/> | Visual, game-like practice for branching, merging and rebasing |
| **Visualizing Git** | <https://git-school.github.io/visualizing-git/> | Type commands and watch the commit graph change |
| **Oh Shit, Git!?!** | <https://ohshitgit.com/> | Quick fixes for common mistakes |
| **Git downloads** | <https://git-scm.com/downloads> | Installing or updating Git |

---

## ✅ Key Takeaways

1. All 18 slide decks are in [001-Resources/Resources](001-Resources/Resources/). Each one matches one or two sections.
2. Every section note follows the same layout: goals → topics → walkthrough → quick reference → takeaways.
3. Follow the [study path](#suggested-study-path) from 002 onward if you're new. Jump straight to a section if you need one skill.
4. Use the [glossary](#-git-glossary) whenever a word is unfamiliar.
5. For several GitHub accounts on one computer: **one SSH key per account + `~/.ssh/config` host aliases**.

---

[⬅️ Back to Course Home](../README.md) | [Next Section ➡️](../001-Course_Orientation/README.md)
