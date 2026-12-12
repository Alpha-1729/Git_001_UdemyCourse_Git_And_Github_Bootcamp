# 🌱 002 - Introducing Git

[⬅️ Back to Course Home](../README.md)

What Git is, why it exists, who uses it, and how it differs from GitHub.

> 🎯 **By the end of this section you'll be able to:** explain what version control is, describe what makes Git special (distributed, fast, free), picture Git as a series of checkpoints and branches, tell Git's origin story, and clearly explain the difference between **Git** and **GitHub**.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [What Exactly Is Git?](#2-what-exactly-is-git)
3. [Visualizing Git](#3-visualizing-git)
4. [A Quick History Of Git](#4-a-quick-history-of-git)
5. [Who Uses Git?](#5-who-uses-git)
6. [Git Vs GitHub: What's The Difference?](#6-git-vs-github-whats-the-difference)

Extras: [🧪 Hands-On Preview](#-hands-on-preview) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Intro to Git](https://www.canva.com/design/DAEQbZDcRTs/eoJbTLVE8BolmKIyFjGByQ/view?utm_content=DAEQbZDcRTs&utm_campaign=designshare&utm_medium=link&utm_source=editor) *(link may no longer work)*
- 📄 Offline PDF: [001-Git_And_Github_Intro.pdf](../000-Resources/001-Resources/Resources/001-Git_And_Github_Intro.pdf)

---

## 2. What Exactly Is Git?

> 📁 Folder: [002-What_Exactly_Is_Git](002-What_Exactly_Is_Git/)

### 📝 Notes

- **Git** is the world's most popular **version control system (VCS)**.
- **Version control** is software that **tracks and manages changes to files over time**.
- A VCS lets you:
  - **revisit** earlier versions of files,
  - **compare** changes between versions,
  - **undo** changes,
  - and a whole lot more (branching, merging, collaboration...).
- **Git is just one VCS.** Others include **Subversion (SVN), CVS, Mercurial, Perforce and ClearCase**. They share similar goals but differ a lot in how they reach them.
- From the official site: *"Git is a **free and open source distributed version control system** designed to handle everything from small to very large projects with speed and efficiency."*
- Git highlights: easy to learn, tiny footprint, lightning-fast performance, **cheap local branching**, a convenient **staging area**, and support for **multiple workflows**.

#### What does that definition actually mean?

| Word | Meaning |
|---|---|
| **Free** | Costs nothing to use, for any purpose |
| **Open source** | Anyone can read and improve Git's source code |
| **Distributed** | Every copy of a repository contains the **full history**. There's no single required central server |
| **Version control** | It records versions of your files over time |
| **Speed & efficiency** | Most operations run locally, so they're nearly instant, even for huge projects like the Linux kernel |

#### Centralized vs distributed version control

Older systems like SVN and CVS are **centralized**: the history lives only on one server, and you need a connection to it for most actions. Git is **distributed**: everyone has the complete history on their own machine.

```text
  CENTRALIZED (SVN, CVS)                    DISTRIBUTED (Git)

        ┌──────────────┐                      ┌──────────────┐
        │ Central      │                      │ GitHub       │  ← optional shared copy
        │ server       │                      │ (full repo)  │
        │ (ALL history)│                      └──┬────────┬──┘
        └──┬───┬───┬───┘                   push/ │        │ \pull
           │   │   │                             ▼        ▼
     ┌─────┘   │   └─────┐               ┌──────────┐  ┌──────────┐
     ▼         ▼         ▼               │ Your PC  │  │ Team PC  │
  [files]   [files]   [files]            │ (FULL    │  │ (FULL    │
  no history on your machine             │ history) │  │ history) │
                                         └──────────┘  └──────────┘
  ❌ Server down = no commits, no history   ✅ Work offline: commit, branch, view history
```

| Centralized VCS | Distributed VCS (Git) |
|---|---|
| History stored only on the server | Full history in every copy |
| Most commands need a network connection | Almost everything works offline |
| Server failure can lose history | Every clone is a complete backup |
| Branching is often slow and "heavy" | Branching is instant and cheap |

#### What version control gives you in practice

A small example of the history Git keeps (you'll learn these commands in [Section 004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md)):

```text
$ git log --oneline
f3a9c21 Fix typo in contact form
8b12e07 Add contact page
41d6e9a Add navigation bar
0c7f3b2 Initial commit

$ git diff 41d6e9a f3a9c21     ← compare any two versions
$ git checkout 41d6e9a         ← look at the project as it was back then
```

### 🔗 References

- Git Homepage: <https://git-scm.com/>
- About version control (Pro Git book): <https://git-scm.com/book/en/v2/Getting-Started-About-Version-Control>

### 🖼️ Screenshots

![Git - most popular VCS](002-What_Exactly_Is_Git/Resources/001_git.png)
![Version Control definition](002-What_Exactly_Is_Git/Resources/002_git.png)
![Version Control features](002-What_Exactly_Is_Git/Resources/003_git.png)
![Git is just one VCS](002-What_Exactly_Is_Git/Resources/004_git.png)
![git-scm.com description](002-What_Exactly_Is_Git/Resources/005_git.png)

---

## 3. Visualizing Git

> 📁 Folder: [003-Visualizing_Git](003-Visualizing_Git/)

### 📝 Notes

- **Simplest explanation:** Git is like a **save point / checkpoint in a video game**. Whatever happens to the current state, you can always go back to a previously saved state.
- **Git helps us:**
  - ✅ Track changes across multiple files
  - ✅ Compare versions of a project
  - ✅ "Time travel" back to old versions
  - ✅ Revert to a previous version
  - ✅ Collaborate and share changes
  - ✅ Combine changes
- **Without Git**, people end up with messy files like `essay.doc`, `essay_v1.doc`, `essay_v2.doc`, `essay_v2_new_intro.doc`, `essay_final.doc`, `essay_FINAL_FINAL_FOR_REAL.doc` 😅
- **With Git**, each save is a checkpoint (commit). You can even work on separate lines of checkpoints (branches) and **combine them** later (merge).

#### The video-game analogy, mapped to Git words

| Video game | Git | Command (learned later) |
|---|---|---|
| Save point / checkpoint | **Commit** | `git commit` |
| List of all your save points | **History / log** | `git log` |
| Loading an old save | **Checking out** an old commit | `git checkout <commit>` |
| A separate save slot for a risky strategy | **Branch** | `git switch -c <name>` |
| Combining progress from two save slots | **Merge** | `git merge <branch>` |
| Undoing a bad move | **Revert / reset** | `git revert`, `git reset` |

#### Checkpoints that branch and combine

Building a website, one checkpoint at a time:

```text
 Initialize ── Add Top ── Add First ── Finish ─┬─ Add Dark ── Update ──────┐
 Project       Navbar     Row          Bottom  │  Theme       Navbar       │
                                       Row     │                           ▼
                                               └─ Add Third ── Add ──── Combination
                                                  Row          Footer   (merge both ideas)
```

- The top line tries a **dark theme**; the bottom line adds **more content**. They're developed **independently**.
- Neither line can break the other. When both are ready, they're **combined** into one version that has everything.

#### Same idea as a commit graph

This is how you'll see it drawn for the rest of the course: circles are commits, labels are branches.

```text
                    ●──────●              dark-theme
                   /        \
 ●──────●──────●──●          ●            main (after merging both)
                   \        /
                    ●──────●              more-rows
```

### 🖼️ Screenshots

![What Git helps us do](003-Visualizing_Git/Resources/001_what_git_do.png)
![Multiple file versions without Git](003-Visualizing_Git/Resources/002_multiple_file_version.png)
![Combining checkpoints](003-Visualizing_Git/Resources/003_git_check_point.png)

---

## 4. A Quick History Of Git

> 📁 Folder: [004-A_Quick_History_Of_Git](004-A_Quick_History_Of_Git/)

### 📝 Notes

- Before Git, the Linux kernel project used **BitKeeper**, a proprietary Source Control Management (SCM) tool, from **2002**.
- BitKeeper stopped allowing the Linux team to use it for free.
- **Linus Torvalds** is the creator and main developer behind **Linux and Git**.
- In **2005**, he was frustrated with the available VCS tools. They were **slow, closed-source and usually paid**.
- **The birth of Git:**
  - Torvalds wanted a VCS that was **super fast AND free**.
  - On **April 3rd 2005** he started working on his own VCS. Within days most of the basic functionality was done.
  - The first official Git release came a couple of months later.
  - By **2020, over 90% of developers** worldwide used Git daily.
- **Behind the name:**
  - Torvalds called it *"the stupid content tracker"* while building it.
  - In British English slang, *"git"* means an **unpleasant person**.
  - The official source code gives meanings depending on your mood:
    - a random three-letter combination that is pronounceable and not used by any common UNIX command
    - stupid, contemptible and despicable, simple
    - **"global information tracker"** when you're in a good mood and it works for you
    - a rude phrase when it breaks 😄

#### Timeline

```text
 2002 ──────── Linux kernel starts using BitKeeper (proprietary, free licence for Linux)
   │
 2005 Apr ──── Free BitKeeper licence withdrawn
   │  Apr 3 ── Linus Torvalds starts writing Git
   │  Apr 7 ── Git manages its own source code ("self-hosting")
   │  Jun ──── Git manages a Linux kernel release
   │  Jul ──── Junio Hamano becomes Git's maintainer (still is today)
   │  Dec ──── Git 1.0 released
   │
 2008 ──────── GitHub launches, making it easy to host and share Git repos
   │
 2018 ──────── Microsoft acquires GitHub
   │
 2020 ──────── GitHub's default branch name changes from "master" to "main"
   │
 Today ─────── Git is the industry standard for version control
```

#### Torvalds' design goals (why Git works the way it does)

| Goal | Result you'll see in this course |
|---|---|
| **Speed** | Commits, branches, diffs and logs are almost instant |
| **Distributed** | Every clone has the full history, and you can work offline |
| **Data integrity** | Everything is identified by a SHA-1 **hash**, so corruption is detected ([Section 018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md)) |
| **Strong support for branching** | Branches are cheap pointers, so you can make thousands ([Section 006](../006-Working_With_Branches/README.md)) |
| **Handles huge projects** | Built for the Linux kernel: tens of thousands of files and contributors |

### 🖼️ Screenshots

![Linus Torvalds](004-A_Quick_History_Of_Git/Resources/001_history.png)
![The Birth of Git](004-A_Quick_History_Of_Git/Resources/002_history.png)
![Behind The Name](004-A_Quick_History_Of_Git/Resources/003_history.png)

---

## 5. Who Uses Git?

> 📁 Folder: [005-Who_Uses_Git](005-Who_Uses_Git/)

### 📝 Notes

| Who | How they use Git |
|---|---|
| 👩‍💻 **Engineers & Coders** | From tech giants like Facebook and Google to the tiniest startups. Git is a must-have skill for developers. |
| 🎨 **Tech-Adjacent Roles** | Non-developers (especially **designers**) learn Git basics to collaborate with coworkers. |
| 🏛️ **Governments** | Used to draft laws. The **Washington DC City Council** publishes its laws on Git & GitHub, and citizens have even fixed typos collaboratively. |
| 🔬 **Scientists** | Research teams at universities and agencies manage code, data sets and more. Git + GitHub fit the peer-reviewed world of science well. |
| ✍️ **Writers** | Manage drafts of novels, screenplays and other works with many moving parts. Popular for **collaborative textbook writing**. |
| 🙋 **Anyone, Really** | Daily diaries, PhD theses, tracking Photoshop files. At least one composer writes his symphonies with Git! |

#### Famous projects developed with Git

| Project | What it is |
|---|---|
| **Linux kernel** | The project Git was created for |
| **VS Code** | Microsoft's code editor, developed in the open on GitHub |
| **React** | Popular JavaScript UI library |
| **Python (CPython)** | The Python language itself |
| **Kubernetes** | Container orchestration platform |

> 💡 **Why non-programmers love Git too:** it works with any text-based file (Markdown, LaTeX, CSV, HTML, config files), so writers, scientists and lawmakers get the same history, comparison and collaboration features as developers.
>
> ⚠️ Git works best with **text files**. It can store binary files (images, Photoshop, Word), but it can't show meaningful line-by-line differences for them or merge them automatically.

### 🔗 References

- Governments using GitHub: <https://government.github.com/community/>
- Companies using Git: <https://stackshare.io/git>
- A textbook written with Git (HoTT book): <https://github.com/HoTT/book>

### 🖼️ Screenshots

![Engineers & Coders](005-Who_Uses_Git/Resources/001_who_uses_git.png)
![Tech-Adjacent Roles](005-Who_Uses_Git/Resources/002_who_uses_git.png)
![Governments](005-Who_Uses_Git/Resources/003_who_uses_git.png)
![Scientists](005-Who_Uses_Git/Resources/004_who_uses_git.png)
![Writers](005-Who_Uses_Git/Resources/005_who_uses_git.png)
![Anyone Really](005-Who_Uses_Git/Resources/006_who_uses_git.png)

---

## 6. Git Vs GitHub: What's The Difference?

> 📁 Folder: [006-Git_Vs_Github_Difference](006-Git_Vs_Github_Difference/)

### 📝 Notes

> **Git ≠ GitHub**

| Git | GitHub |
|---|---|
| Version control **software** that runs **locally** on your machine | A **service** that **hosts Git repositories in the cloud** |
| No account needed | You **must sign up** for an account |
| No internet needed | An online place to **share work** done with Git |
| You can use Git without ever touching GitHub | Makes it easier to **collaborate** with other people |

- You build your history (commits) locally with Git, then **upload that history to GitHub** to share it with others.

#### Analogy 📸

- **Git is the camera.** It takes the pictures (commits) and keeps them on your device.
- **GitHub is the online photo album.** You upload your pictures so friends can see them, comment on them, and add their own.

#### How they work together

```text
  YOUR COMPUTER (Git)                                 THE CLOUD (GitHub)
 ┌───────────────────────────────┐                  ┌─────────────────────────────┐
 │ my-project/                   │    git push      │ github.com/you/my-project   │
 │   ├── index.html              │ ───────────────▶ │                             │
 │   └── .git/  ← full history   │                  │ • full copy of the history  │
 │                               │    git pull      │ • pull requests & reviews   │
 │ ●──●──●──●  (commits)         │ ◀─────────────── │ • issues, wikis, Pages      │
 └───────────────────────────────┘                  │ • teammates' contributions  │
                                                    └─────────────────────────────┘
```

#### Detailed comparison

| | Git | GitHub |
|---|---|---|
| **What it is** | A command-line tool (software) | A website / company (a platform) |
| **Where it runs** | Your computer | Microsoft's servers (owned since 2018) |
| **Made by** | Linus Torvalds (2005), open source | GitHub Inc. (2008), owned by Microsoft |
| **Cost** | Free | Free for most uses, paid plans for extra features |
| **Main job** | Track history: commits, branches, merges | Host repos and add collaboration tools |
| **Extra features** | None beyond version control | Pull requests, issues, Actions (CI/CD), Pages, Gists, project boards |
| **Alternatives** | Mercurial, SVN (other VCSs) | **GitLab, Bitbucket, Azure DevOps, Gitea** (other Git hosts) |

#### ⚠️ Common misconceptions

- ❌ *"I need GitHub to use Git."* No. Git works completely on its own, offline.
- ❌ *"GitHub made Git."* No. Git came first (2005). GitHub was built on top of it (2008).
- ❌ *"Pushing to GitHub is how I save my work."* Committing saves it **locally**. Pushing **copies** it to GitHub.
- ❌ *"Pull requests are a Git feature."* They're a **GitHub** feature. GitLab calls them *merge requests*.

### 🖼️ Screenshots

![Git is not GitHub](006-Git_Vs_Github_Difference/Resources/001_git_vs_github.png)
![Git vs GitHub](006-Git_Vs_Github_Difference/Resources/002_git_vs_github.png)
![Upload history to GitHub](006-Git_Vs_Github_Difference/Resources/003_github.png)
![Upload history to GitHub 2](006-Git_Vs_Github_Difference/Resources/004_github.png)

---

## 🧪 Hands-On Preview

You'll learn these properly in Sections [003](../003-Installation_And_Setup/README.md) and [004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md). Here's a taste of a version-controlled project, once Git is installed:

```bash
mkdir essay && cd essay
git init                                   # Start tracking this folder

echo "My essay intro" > essay.txt
git add essay.txt
git commit -m "Write intro"                # Checkpoint 1

echo "A strong conclusion" >> essay.txt
git commit -am "Add conclusion"            # Checkpoint 2

git log --oneline                          # See every checkpoint
```

```text
a41f0c2 (HEAD -> master) Add conclusion
3b9e7d1 Write intro
```

One file, a complete history, and no `essay_FINAL_v2.txt` copies.

---

## 🧾 Quick Reference

| Concept | One-line summary |
|---|---|
| Version control | Software that tracks changes to files over time |
| Git | Free, open source, **distributed** VCS that runs locally |
| Distributed | Every clone has the full history, so you can work offline |
| Commit | A checkpoint (save point) in history |
| Branch | A separate line of checkpoints |
| Merge | Combining branches |
| GitHub | Cloud hosting for Git repos + collaboration tools |
| Git's creator | Linus Torvalds, April 2005 |

---

## ✅ Key Takeaways

1. **Version control** tracks changes over time so you can compare, undo and collaborate.
2. **Git** is the most popular VCS: **free, open source, distributed and fast**.
3. Think of Git as **video-game save points** (commits) that can split into **branches** and **merge** back together.
4. Git was created by **Linus Torvalds in 2005** for the Linux kernel, after BitKeeper stopped being free.
5. **Git ≠ GitHub.** Git is the local tool; GitHub is an online service for hosting and collaborating on Git repos.

---

[⬅️ Previous Section](../001-Course_Orientation/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../003-Installation_And_Setup/README.md)
