# 🧭 001 - Course Orientation

[⬅️ Back to Course Home](../README.md)

An introduction to the course: why Git matters, where to find the community, and what the curriculum covers.

> 🎯 **By the end of this section you'll know:** why Git is worth learning, what problems it solves, how the course is organized into four parts, what tools you need, and how to get help when you're stuck.

---

## 📑 Topics

1. [Welcome To The Course](#1-welcome-to-the-course)
2. [Join Our Community](#2-join-our-community)
3. [What The Course Covers](#3-what-the-course-covers)

Extras: [🧰 What You Need](#-what-you-need-before-starting) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Welcome To The Course

> 📁 Folder: [001-Welcome_To_The_Course](001-Welcome_To_The_Course/)

### 📝 Notes

- **Git is great.** It's about the single most widely used tool across all programming disciplines and industries.
- Whatever you build (web, mobile, games, data science, DevOps, machine learning, even writing documentation), you'll almost certainly use Git.
- Knowing Git well is expected in practically every software job. It's often one of the first tools you use on day one.

#### The problem Git solves

Without version control, people "save versions" by copying files:

```text
project/
├── report.docx
├── report_v2.docx
├── report_v2_final.docx
├── report_v2_final_REALLY_final.docx
└── report_v2_final_REALLY_final_fixed_by_sam.docx   ← who changed what? when? why?
```

This quickly breaks down:

| Problem | What goes wrong |
|---|---|
| ❌ No history | You can't see what changed between versions, or why |
| ❌ No safe undo | Breaking something means hunting for an old copy, if one exists |
| ❌ Painful teamwork | Two people editing the same file overwrite each other's work |
| ❌ No experiments | Trying a risky idea means copying the whole project |

#### How Git solves it

```text
 Without Git                               With Git
 ───────────                               ────────
 copy → rename → hope                       one folder, full history inside .git

 report_v1  report_v2  report_final        ●──────●──────●──────●   (main)
                                         "draft" "add   "fix   "final
                                                 intro" typos"  review"
                                                         \
                                                          ●──────●   (experiment)
                                                       "try new layout"
```

- ✅ **Complete history:** every saved change (a **commit**) records *what* changed, *who* changed it, *when*, and *why*.
- ✅ **Time travel:** jump back to any earlier version, or undo a mistake.
- ✅ **Safe experiments:** try ideas on a separate **branch** without touching the working version.
- ✅ **Teamwork:** many people work on the same project at once, and Git **merges** their work together.
- ✅ **Backup and sharing:** push your project to **GitHub** so it's stored online and others can see it or contribute.

### 🖼️ Screenshots

![Git is Great](001-Welcome_To_The_Course/Resources/001_git.png)

---

## 2. Join Our Community

> 📁 Folder: [002-Join_Our_Community](002-Join_Our_Community/)

### 📝 Notes

| Instructor | **Colt Steele** |
|---|---|
| Discord | <https://www.coltsteele.com/discord> |
| YouTube | <https://www.youtube.com/channel/UCrqAGUPPMOdo0jfQ6grikZw> |

- The Discord community is the place to ask questions, share progress, and help other learners.
- Explaining something to someone else is one of the fastest ways to learn it yourself.

#### 💡 How to ask a good Git question (and get a fast answer)

When you're stuck, include:

1. **What you were trying to do**, e.g. *"merge my `feature` branch into `main`"*.
2. **The exact commands you ran**, copied and pasted.
3. **The full output or error message**, copied, not paraphrased.
4. **The output of `git status`** and, if relevant, `git log --oneline --graph --all -10`.

```text
Example:
I'm trying to switch back to main, but I get this error:

$ git switch main
error: Your local changes to the following files would be overwritten by checkout:
        index.html
Please commit your changes or stash them before you switch branches.

git status shows index.html as modified. What should I do?
```

> 💡 Often, writing the question this carefully helps you find the answer yourself. The error messages in Git usually tell you exactly what to do next.

---

## 3. What The Course Covers

> 📁 Folder: [003-What_The_Course_Covers](003-What_The_Course_Covers/)

### 📝 Notes

The course is split into **four big parts**:

| Part | Topics |
|---|---|
| 🟩 **Git Core** | Intro to Git, Installation, Git Basics, Committing In Detail, Branching, Merging |
| 🟨 **Next Level Git** | Diffing, Stashing, Undoing Changes |
| 🟩 **GitHub / Collab Core** | GitHub Intro, Fetching & Pulling, GitHub Odds & Ends, Collaborative Workflows |
| 🟨 **Git: The Other Parts** | Rebasing, Interactive Rebasing, Git Tags, Git Behind The Scenes, Reflogs, Custom Aliases |

#### How the parts build on each other

```text
 ┌───────────────────┐   ┌───────────────────┐   ┌────────────────────┐   ┌────────────────────┐
 │ 🟩 PART 1         │   │ 🟨 PART 2         │   │ 🟩 PART 3          │   │ 🟨 PART 4          │
 │ Git Core          │──▶│ Next Level Git    │──▶│ GitHub / Collab    │──▶│ The Other Parts    │
 │                   │   │                   │   │                    │   │                    │
 │ Use Git ALONE     │   │ Inspect & repair  │   │ Work with OTHERS   │   │ Master-level tools │
 │ on your machine   │   │ your work         │   │ online             │   │ and internals      │
 └───────────────────┘   └───────────────────┘   └────────────────────┘   └────────────────────┘
   002 003 004 005         008 009 010             011 012 013 014          015 016 017 018
   006 007                                                                  019 020
```

#### Part-by-part breakdown

**🟩 Part 1: Git Core** (the essentials you'll use every day)

| Section | You'll learn to... |
|---|---|
| [002 Introducing Git](../002-Introducing_Git/README.md) | Explain what Git is and how it differs from GitHub |
| [003 Installation And Setup](../003-Installation_And_Setup/README.md) | Install Git, set your name and email, use the terminal |
| [004 The Very Basics](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md) | Create a repo and save work with `add` and `commit` |
| [005 Commits In Detail](../005-Commits_In_Detail/README.md) | Write good commits, fix the last one, ignore files |
| [006 Working With Branches](../006-Working_With_Branches/README.md) | Work on features in isolation with branches |
| [007 Merging Branches](../007-Merging_Branches/README.md) | Combine branches and resolve conflicts |

**🟨 Part 2: Next Level Git** (inspecting and repairing your work)

| Section | You'll learn to... |
|---|---|
| [008 Git Diff](../008-Comparing_Changes_With_Git_Diff/README.md) | See exactly what changed, line by line |
| [009 Stashing](../009-Ins_And_Outs_Of_Stashing/README.md) | Put unfinished work aside temporarily |
| [010 Undoing Changes](../010-Undoing_Changes_And_Time_Traveling/README.md) | Go back in time and undo mistakes safely |

**🟩 Part 3: GitHub / Collab Core** (working with other people)

| Section | You'll learn to... |
|---|---|
| [011 GitHub: The Basics](../011-Github_The_Basics/README.md) | Clone, connect remotes, push your work to GitHub |
| [012 Fetching & Pulling](../012-Fetching_And_Pulling/README.md) | Download teammates' work |
| [013 GitHub Odds & Ends](../013-Github_Grab_Bag_Odds_And_Ends/README.md) | READMEs, Markdown, Gists, GitHub Pages websites |
| [014 Collaboration Workflows](../014-Git_Collaboration_Workflow/README.md) | Feature branches, pull requests, forking |

**🟨 Part 4: Git: The Other Parts** (powerful extras)

| Section | You'll learn to... |
|---|---|
| [015 Rebasing](../015-Rebasing/README.md) | Keep a clean, linear history |
| [016 Interactive Rebase](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md) | Edit, squash and remove commits |
| [017 Git Tags](../017-Git_Tags/README.md) | Mark releases like `v2.1.0` |
| [018 Behind The Scenes](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md) | Understand how Git stores everything |
| [019 Reflog](../019-Reflog_Retrieving_Lost_Work/README.md) | Rescue "lost" commits |
| [020 Custom Aliases](../020-Writing_Custom_Git_Aliases/README.md) | Create your own command shortcuts |

> 💡 Parts 1 and 3 (🟩) are the **core** most people need daily. Parts 2 and 4 (🟨) make you the person on the team who can fix anything.

### 🖼️ Screenshots

**Git Core**

![Git Core](003-What_The_Course_Covers/Resources/001_curriculum.png)

**Next Level Git**

![Next Level Git](003-What_The_Course_Covers/Resources/002_curriculum.png)

**GitHub / Collab Core**

![GitHub Collab Core](003-What_The_Course_Covers/Resources/003_curriculum.png)

**Git: The Other Parts**

![Git The Other Parts](003-What_The_Course_Covers/Resources/004_curriculum.png)

---

## 🧰 What You Need Before Starting

| Tool | Why | Where it's covered |
|---|---|---|
| **A computer** (Windows, macOS or Linux) | Git runs on all of them | [003](../003-Installation_And_Setup/README.md) |
| **Git** | The version control tool itself | [003](../003-Installation_And_Setup/README.md) |
| **A terminal** (Git Bash on Windows, Terminal on macOS/Linux) | Most of the course types commands | [003](../003-Installation_And_Setup/README.md) |
| **A code editor** (e.g. VS Code) | Editing files, resolving conflicts, writing commit messages | [005](../005-Commits_In_Detail/README.md) |
| **A GitHub account** (free) | Hosting repos online, collaboration | [011](../011-Github_The_Basics/README.md) |
| **GitKraken** (optional GUI) | Seeing the commit graph visually | [003](../003-Installation_And_Setup/README.md) |

Quick check that you're ready (after [Section 003](../003-Installation_And_Setup/README.md)):

```text
$ git --version
git version 2.43.0          ← any recent version is fine

$ git config --global user.name
Your Name

$ git config --global user.email
you@example.com
```

---

## 🧾 Quick Reference

| Item | Value |
|---|---|
| Course | Git And GitHub Bootcamp (Udemy), instructor Colt Steele |
| Course link | <https://www.udemy.com/course/git-and-github-bootcamp/> |
| Structure | 4 parts, 20 sections |
| Slides | [000-Resources](../000-Resources/README.md) |
| First thing to type | `git --version` |

---

## ✅ Key Takeaways

1. **Git is a version control system.** It records the full history of a project so you can undo, compare and collaborate.
2. Git solves "`final_v2_REALLY_final`" chaos with **commits**, **branches** and **merges**.
3. The course has **4 parts**: Git Core → Next Level Git → GitHub/Collaboration → The Other Parts.
4. You need **Git, a terminal, an editor and a GitHub account**. All of it is free.
5. When stuck, share the **exact command, the full output, and `git status`**.

---

[⬅️ Previous Section](../000-Resources/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../002-Introducing_Git/README.md)
