# 🐙 011 - GitHub: The Basics

[⬅️ Back to Course Home](../README.md)

What GitHub is and why to use it, cloning repos, setting up SSH keys, creating a repo, working with remotes, and pushing code with `git push`.

> 🎯 **By the end of this section you'll be able to:** explain what GitHub adds on top of Git, clone any repository, set up SSH authentication, create a GitHub repo, connect it to a local repo with `git remote`, push branches (including setting an upstream with `-u`), and handle the `main` vs `master` default branch names.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [What Does GitHub Do For Us?](#2-what-does-github-do-for-us)
3. [Why You Should Use GitHub!](#3-why-you-should-use-github)
4. [Cloning GitHub Repos With Git Clone](#4-cloning-github-repos-with-git-clone)
5. [Cloning Non-GitHub Repos](#5-cloning-non-github-repos)
6. [GitHub Setup: SSH Config](#6-github-setup-ssh-config)
7. [Creating Our First GitHub Repo!](#7-creating-our-first-github-repo)
8. [A Crash Course On Git Remotes](#8-a-crash-course-on-git-remotes)
9. [Introducing Git Push](#9-introducing-git-push)
10. [A Closer Look At Git Push](#10-a-closer-look-at-git-push)
11. [Another GitHub Workflow: Cloning First](#11-another-github-workflow-cloning-first)
12. [Main & Master: GitHub Default Branches](#12-main--master-github-default-branches)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - GitHub Basics](https://www.canva.com/design/DAEPtdekgz0/FLOqNt4RpDq1aWo1W-Df3A/view) *(link may no longer work)*
- 📄 Offline PDF: [010_Git_And_Github_GithubBasics.pdf](../000-Resources/001-Resources/Resources/010_Git_And_Github_GithubBasics.pdf)

---

## 2. What Does GitHub Do For Us?

> 📁 Folder: [002-What_Does_Github_Do_For_Us](002-What_Does_Github_Do_For_Us/)

### 📝 Notes

- **GitHub is a hosting platform for Git repositories.** Put your repos on GitHub, access them from anywhere, and share them with people around the world.
- Beyond hosting, GitHub adds **collaboration features** that aren't part of Git itself (but are super useful). It helps people **share and collaborate on repos**.

| Git | GitHub |
|---|---|
| Version control software that runs **locally** on your machine | A **service** that hosts Git repositories **in the cloud** |
| No account needed | You **need an account** |
| No internet needed | An online place to share work done with Git |
| You can use Git without ever touching GitHub | Makes it easier to collaborate with other people |

- The idea: **push** your local commits up to GitHub's copy of the repo, and others **pull/clone** them down to their machines.
- **GitHub is not your only option.** Competing tools with similar hosting and collaboration features include **GitLab**, **Bitbucket** and **Gerrit**.
- **It's very popular:** founded in 2008, GitHub is the world's largest host of source code. In early 2020 it reported over 40 million users and over 190 million repositories (by January 2023 it announced **100 million developers**).
- **It's free:** the Free tier gives unlimited public and private repos, unlimited collaborators and more. Paid Team and Enterprise tiers also exist.

#### How it fits together

```text
    YOUR COMPUTER                     GITHUB (the cloud)                TEAMMATE'S COMPUTER
  ┌─────────────────┐   git push    ┌──────────────────────┐   git clone  ┌─────────────────┐
  │ local repo      │ ────────────▶ │ remote repo          │ ───────────▶ │ local repo      │
  │ (.git)          │               │ github.com/you/app   │  / git pull  │ (.git)          │
  │                 │ ◀──────────── │                      │ ◀─────────── │                 │
  └─────────────────┘   git pull    └──────────────────────┘   git push   └─────────────────┘

  Everyone has a FULL copy. GitHub is the shared meeting point that everyone pushes to and pulls from.
```

#### More than storage: what GitHub adds

| Feature | What it does | Where in this course |
|---|---|---|
| **Repositories** | Host code, browse files and history in the browser | This section |
| **Pull Requests** | Propose changes, discuss them, review the code, merge | [Section 014](../014-Git_Collaboration_Workflow/README.md) |
| **Issues** | Track bugs, ideas and tasks | [Section 013](../013-Github_Grab_Bag_Odds_And_Ends/README.md) |
| **Forks** | Your own copy of someone else's repo | [Section 014](../014-Git_Collaboration_Workflow/README.md) |
| **GitHub Pages** | Free hosting for static websites | [Section 013](../013-Github_Grab_Bag_Odds_And_Ends/README.md) |
| **Gists** | Share small snippets of code | [Section 013](../013-Github_Grab_Bag_Odds_And_Ends/README.md) |
| **Actions** | Automatically run tests, builds and deployments (CI/CD) | *(beyond this course)* |

### 🖼️ Screenshots

![What Is GitHub?](002-What_Does_Github_Do_For_Us/Resources/001_github.png)
![Git vs GitHub](002-What_Does_Github_Do_For_Us/Resources/002_github.png)
![Pushing local commits to GitHub](002-What_Does_Github_Do_For_Us/Resources/003_github.png)
![Pulling commits from GitHub to another machine](002-What_Does_Github_Do_For_Us/Resources/004_github.png)
![GitHub is not your only option](002-What_Does_Github_Do_For_Us/Resources/005_github.png)
![It's very popular](002-What_Does_Github_Do_For_Us/Resources/006_github.png)
![It's free](002-What_Does_Github_Do_For_Us/Resources/007_github.png)

---

## 3. Why You Should Use GitHub!

> 📁 Folder: [003-Why_You_Should_Use_Github](003-Why_You_Should_Use_Github/)

### 📝 Notes

| Reason | Why it matters |
|---|---|
| 🤝 **Collaboration** | If you work on a project with at least one other person, GitHub makes life easier, whether it's a hobby project with a friend or a project with the whole world. |
| 🌍 **Open Source Projects** | GitHub is THE home of open source, from React to Swift. To contribute to open source, you need to be comfortable with GitHub. |
| 📸 **Exposure** | Your profile showcases your projects and contributions. It works like a résumé that many employers check when hiring. |
| 📰 **Stay Up To Date** | Being active on GitHub keeps you current with the projects and tools you rely on, including upcoming changes and the debate behind them. |

#### 💡 Making your profile work for you

- **Pin** your best repositories, so they're the first thing visitors see.
- Give every project a clear **README**: what it is, a screenshot, how to run it.
- Push regularly. The **contribution graph** (the green squares) shows activity over time.
- Create a **profile README** (a repo named exactly like your username) to introduce yourself ([Section 013](../013-Github_Grab_Bag_Odds_And_Ends/README.md)).
- Even a backup is a good reason: code on GitHub survives a dead laptop.

### 🖼️ Screenshots

![Collaboration](003-Why_You_Should_Use_Github/Resources/001_why_github.png)
![Open Source Projects](003-Why_You_Should_Use_Github/Resources/002_why_github.png)
![Exposure](003-Why_You_Should_Use_Github/Resources/003_why_github.png)
![Stay Up To Date](003-Why_You_Should_Use_Github/Resources/004_why_github.png)

---

## 4. Cloning GitHub Repos With Git Clone

> 📁 Folder: [004-Cloning_Github_Repos_With_Git_Clone](004-Cloning_Github_Repos_With_Git_Clone/)

### 📝 Notes

- So far we've created repos from scratch. Often we want a **local copy of an existing repository** instead.
- **Clone** a remote repo hosted on GitHub (or similar sites). All you need is its **URL**.
- **`git clone <url>`**:
  - Git retrieves all the files in the repository and copies them to your machine.
  - Git also **initializes a new local repository**, giving you the **full Git history** of the project.
- ⚠️ **Make sure you are not inside a repo when you clone!**
- **Permissions?** **Anyone can clone a public repo.** You don't need to be an owner or collaborator. **Pushing** your changes back to that repo is another story: that needs permission.

```bash
git clone <url>
git clone https://github.com/poteto/hiring-without-whiteboards.git
```

#### Where to find the URL

On any repo page, click the green **`<> Code`** button:

```text
 ┌──────────────────────────────────────────────────────────────┐
 │  [ <> Code  v ]                                              │
 │  ┌────────────────────────────────────────────────────────┐  │
 │  │  Local  |  Codespaces                                  │  │
 │  │  Clone:   HTTPS  |  SSH  |  GitHub CLI                 │  │
 │  │  https://github.com/poteto/hiring-without-...  [copy]  │  │
 │  │  Download ZIP                                          │  │
 │  └────────────────────────────────────────────────────────┘  │
 └──────────────────────────────────────────────────────────────┘
```

| URL type | Looks like | Needs |
|---|---|---|
| HTTPS | `https://github.com/user/repo.git` | Nothing to clone a public repo; a login or token to push |
| SSH | `git@github.com:user/repo.git` | An SSH key added to your GitHub account ([Topic 6](#6-github-setup-ssh-config)) |

> ⚠️ **Download ZIP** gives you the files **without** the `.git` folder: no history, no remote. Use `git clone` when you want a real repo.

#### What a clone looks like

```text
$ git clone https://github.com/poteto/hiring-without-whiteboards.git
Cloning into 'hiring-without-whiteboards'...
remote: Enumerating objects: 4321, done.
remote: Counting objects: 100% (12/12), done.
remote: Compressing objects: 100% (9/9), done.
remote: Total 4321 (delta 4), reused 6 (delta 3), pack-reused 4309
Receiving objects: 100% (4321/4321), 1.71 MiB | 5.12 MiB/s, done.
Resolving deltas: 100% (2706/2706), done.

$ cd hiring-without-whiteboards
$ git log --oneline -3          ← the full history is already here
```

```text
 hiring-without-whiteboards/      ← a new folder, named after the repo
 ├── README.md                    ← the files (latest version of the default branch)
 ├── ...
 └── .git/                        ← the FULL history + the remote "origin", already set up
```

#### Useful variations

| Command | Does |
|---|---|
| `git clone <url> my-folder` | Clone into a folder with a different name |
| `git clone <url> .` | Clone into the current (**empty**) folder |
| `git clone -b dev <url>` | Clone and check out the `dev` branch instead of the default |
| `git clone --depth 1 <url>` | **Shallow** clone: only the latest commit (faster for huge repos) |

### 🔗 References

- Example repo used in the lecture: <https://github.com/poteto/hiring-without-whiteboards>
- `git clone` docs: <https://git-scm.com/docs/git-clone>

### 🖼️ Screenshots

![Cloning](004-Cloning_Github_Repos_With_Git_Clone/Resources/001_cloning.png)
![git clone <url>](004-Cloning_Github_Repos_With_Git_Clone/Resources/002_cloning.png)

---

## 5. Cloning Non-GitHub Repos

> 📁 Folder: [005-Cloning_Non_Github_Repos](005-Cloning_Non_Github_Repos/)

### 📝 Notes

- **We aren't limited to GitHub repos!** `git clone` is a **standard Git command**, not tied to GitHub.
- It clones repos hosted anywhere (GitLab, Bitbucket, a company server...). Most hosted repos just happen to be on GitHub these days.

#### Same command, any host

| Where the repo lives | Example |
|---|---|
| GitHub | `git clone https://github.com/user/repo.git` |
| GitLab | `git clone https://gitlab.com/user/repo.git` |
| Bitbucket | `git clone https://bitbucket.org/user/repo.git` |
| Your company's server (SSH) | `git clone ssh://git@git.company.com/team/repo.git` |
| Another folder on your own disk | `git clone /path/to/existing/repo my-copy` |

> 💡 Git doesn't care **where** a repo is hosted. GitHub, GitLab and Bitbucket are all just servers that speak the same Git protocol, with different websites built around them.

### 🖼️ Screenshots

![Permissions: anyone can clone a public repo](005-Cloning_Non_Github_Repos/Resources/001_clone.png)
![We are not limited to GitHub repos](005-Cloning_Non_Github_Repos/Resources/002_clone.png)

---

## 6. GitHub Setup: SSH Config

> 📁 Folder: [006-Github_Setup_Ssh_Config](006-Github_Setup_Ssh_Config/)

### 📝 Notes

- You must be **authenticated** on GitHub for some operations, like **pushing** code from your machine. Otherwise the terminal asks for your GitHub credentials every time...
- ...unless you **generate and configure an SSH key**. Once configured, you connect to GitHub **without typing a username/password**.

```bash
# 1. Generate a new SSH key (use your GitHub email)
ssh-keygen -t ed25519 -C "your_email@example.com"

# 2. Start the ssh-agent and add the key
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# 3. Copy the PUBLIC key and paste it in GitHub → Settings → SSH and GPG keys → New SSH key
cat ~/.ssh/id_ed25519.pub

# 4. Test the connection
ssh -T git@github.com
```

#### How SSH keys work

```text
       YOUR COMPUTER                                         GITHUB
 ┌──────────────────────────────┐                  ┌──────────────────────────────┐
 │ ~/.ssh/id_ed25519            │   "prove it's    │ Settings → SSH keys          │
 │   PRIVATE key  (SECRET!      │    you"          │   your PUBLIC key            │
 │   never share it)            │ ◀─────────────── │   (id_ed25519.pub)           │
 │                              │                  │                              │
 │ ~/.ssh/id_ed25519.pub        │ ───────────────▶ │ signature matches the        │
 │   PUBLIC key (safe to share) │  signed answer   │ public key → you're in ✅    │
 └──────────────────────────────┘                  └──────────────────────────────┘
```

- The **private key** never leaves your computer. GitHub only stores the **public** one.
- It's like a padlock (public key) that you hand out, and a key (private key) that only you hold.

#### What you'll see

```text
$ ssh-keygen -t ed25519 -C "your_email@example.com"
Generating public/private ed25519 key pair.
Enter file in which to save the key (/c/Users/you/.ssh/id_ed25519):    ← press Enter
Enter passphrase (empty for no passphrase):                            ← optional, recommended
Enter same passphrase again:
Your identification has been saved in /c/Users/you/.ssh/id_ed25519
Your public key has been saved in /c/Users/you/.ssh/id_ed25519.pub

$ cat ~/.ssh/id_ed25519.pub
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAI...lots-of-characters... your_email@example.com
                                         ↑ copy this WHOLE line into GitHub

$ ssh -T git@github.com
The authenticity of host 'github.com (140.82.112.3)' can't be established.
ED25519 key fingerprint is SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Hi your-username! You've successfully authenticated, but GitHub does not provide shell access.
```

> ⚠️ Only ever copy the **`.pub`** file. The file without `.pub` is your private key: never paste it anywhere.
>
> 💡 The first time you connect, compare the fingerprint with the one in [GitHub's published SSH key fingerprints](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) before typing `yes`.

#### HTTPS instead of SSH?

- Also fine. GitHub **no longer accepts your account password** for Git over HTTPS; you need a **Personal Access Token** instead.
- On Windows, **Git Credential Manager** (installed with Git) handles this for you: a browser window opens once, you log in, and it remembers you.
- Already cloned with HTTPS but want SSH? Switch the remote's URL:

```bash
git remote set-url origin git@github.com:your-username/repo.git
```

> 💡 Using several GitHub accounts (personal + work) on one machine? See the SSH config guide in [000 - Resources](../000-Resources/README.md).

### 🔗 References

- GitHub docs, connecting with SSH: <https://docs.github.com/en/authentication/connecting-to-github-with-ssh>

### 🖼️ Screenshots

![SSH Keys](006-Github_Setup_Ssh_Config/Resources/001_ssh_key.png)

---

## 7. Creating Our First GitHub Repo!

> 📁 Folder: [007-Creating_First_Github_Repo](007-Creating_First_Github_Repo/)

### 📝 Notes

Two ways to get a project onto GitHub:

| Option 1: **Existing Repo** | Option 2: **Start From Scratch** |
|---|---|
| You already have a local repo you want on GitHub: | You haven't started work locally yet: |
| 1. Create a new repo on GitHub | 1. Create a brand new repo on GitHub |
| 2. Connect your local repo (**add a remote**) | 2. **Clone** it to your machine |
| 3. **Push** your changes to GitHub | 3. Do some work locally |
| | 4. **Push** your changes to GitHub |

- On GitHub: click **New repository** → give it a name → choose Public/Private → **Create repository**. GitHub then shows the commands for connecting and pushing.

#### The "Create a new repository" form

```text
 ┌─ Create a new repository ──────────────────────────────────────────┐
 │ Owner / Repository name:   you / my-project                        │
 │ Description (optional):    A small demo project                    │
 │ ( ) Public    ( ) Private                                          │
 │                                                                    │
 │ Initialize this repository with:                                   │
 │ [ ] Add a README file                                              │
 │ [ ] Add .gitignore      (template: none)                           │
 │ [ ] Choose a license    (license: none)                            │
 │                                                                    │
 │                                        [ Create repository ]       │
 └────────────────────────────────────────────────────────────────────┘
```

| Your plan | Tick README / .gitignore / license? |
|---|---|
| **Option 1:** push an existing local repo | ❌ **No**: create it **empty**, otherwise your first push is rejected because GitHub has a commit you don't have |
| **Option 2:** clone it and start fresh | ✅ Yes, that's convenient |

#### The page GitHub shows for an empty repo

```text
…or push an existing repository from the command line

git remote add origin git@github.com:you/my-project.git
git branch -M main
git push -u origin main
```

Each line is explained in the next topics: `remote add` ([Topic 8](#8-a-crash-course-on-git-remotes)), `branch -M` ([Topic 12](#12-main--master-github-default-branches)), `push -u` ([Topics 9](#9-introducing-git-push) & [10](#10-a-closer-look-at-git-push)).

### 🖼️ Screenshots

![Option 1: Existing Repo](007-Creating_First_Github_Repo/Resources/001_github_repo.png)
![Option 2: Start From Scratch](007-Creating_First_Github_Repo/Resources/002_github_repo.png)

---

## 8. A Crash Course On Git Remotes

> 📁 Folder: [008-Crash_Course_On_Git_Remotes](008-Crash_Course_On_Git_Remotes/)

### 📝 Notes

- Before pushing anything to GitHub, tell Git about the remote repository: set up a **"destination"** to push to.
- These destinations are called **remotes**. Each remote is simply a **URL where a hosted repository lives**.
- A remote is really two things: a **URL** and a **label (name)**.
- **`origin`** is the conventional remote name, but it's not special at all. It's just a name for a URL. When you clone a repo, the default remote is named `origin`. You can change it, but most people leave it.
- A repo can have **multiple remotes**, e.g. to push the same branch to several repositories.

```bash
git remote                     # List remote names
git remote -v                  # List remotes with their URLs (verbose)

git remote add <name> <url>    # Add a new remote
git remote add origin https://github.com/blah/repo.git
# "Okay Git, anytime I use the name 'origin', I mean this GitHub repo URL."

git remote add mygithuburl https://github.com/meh/repo.git   # Works, but an unusual name

git remote rename <old> <new>  # Rename a remote (rarely needed)
git remote remove <name>       # Delete a remote (rarely needed)
```

#### A remote is like a contact in your phone

```text
   name (label)              URL (the actual address)
  ┌─────────────┐          ┌───────────────────────────────────────┐
  │  origin     │ ───────▶ │ https://github.com/blah/repo.git      │
  └─────────────┘          └───────────────────────────────────────┘
  You say "origin"; Git looks up the address, just like calling "Mom" instead of typing her number.
```

#### What you'll see

```text
$ git remote                  ← a brand-new repo: no output, no remotes yet

$ git remote add origin https://github.com/blah/repo.git
$ git remote -v
origin  https://github.com/blah/repo.git (fetch)     ← used to download (fetch / pull)
origin  https://github.com/blah/repo.git (push)      ← used to upload (push)
```

#### More remote commands

| Command | Does |
|---|---|
| `git remote set-url origin <new-url>` | Change a remote's URL (e.g. HTTPS → SSH, or a renamed repo) |
| `git remote show origin` | Detailed info: URL, branches, tracking |
| `git remote rename origin github` | Rename a remote |
| `git remote remove origin` | Delete a remote (only the link; nothing on GitHub is deleted) |

#### Common remote names

| Name | Usually means |
|---|---|
| `origin` | **Your** main remote (set automatically by `git clone`) |
| `upstream` | The **original** project you forked from ([Section 014](../014-Git_Collaboration_Workflow/README.md)) |

> ⚠️ `error: remote origin already exists.` You already added `origin`. Use `git remote set-url origin <url>` to change it, or `git remote remove origin` and add it again.

### 🖼️ Screenshots

![Remote](008-Crash_Course_On_Git_Remotes/Resources/001_git_remote.png)
![Viewing remotes: git remote -v](008-Crash_Course_On_Git_Remotes/Resources/002_git_remote.png)
![Adding a new remote: git remote add <name> <url>](008-Crash_Course_On_Git_Remotes/Resources/003_git_remote.png)
![git remote add origin](008-Crash_Course_On_Git_Remotes/Resources/004_git_remote.png)
![Origin?](008-Crash_Course_On_Git_Remotes/Resources/005_git_remote.png)
![git remote add mygithuburl](008-Crash_Course_On_Git_Remotes/Resources/006_git_remote.png)
![Other commands: rename and remove](008-Crash_Course_On_Git_Remotes/Resources/007_git_remote.png)

---

## 9. Introducing Git Push

> 📁 Folder: [009-Introducing_Git_Push](009-Introducing_Git_Push/)

### 📝 Notes

- With a remote set up, use **`git push`** to send work to GitHub.
- Specify the **remote** to push to AND the **local branch** to push.
- `git push` is **not GitHub-specific**. It works with any remote.
- You **don't need to be on a branch** to push it (`git push origin <branch>` works from any branch).

```bash
git push <remote> <branch>
git push origin master        # Push the local master branch to the origin remote

# Typical first push for a new GitHub repo (commands GitHub shows you)
git remote add origin <url>
git branch -M main            # Rename the current branch to main
git push -u origin main
```

#### What push does

```text
  LOCAL REPO                                       GITHUB (origin)
  main:  A ── B ── C          git push origin main      main:  A ── B ── C
                          ─────────────────────────▶
  Git uploads the commits GitHub doesn't have yet and moves GitHub's "main" to C.
```

> 💡 Push only sends **commits**. Uncommitted or unstaged changes never leave your computer.

#### What you'll see

```text
$ git push -u origin main
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Writing objects: 100% (3/3), 225 bytes | 225.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
To github.com:you/my-project.git
 * [new branch]      main -> main               ← the branch now exists on GitHub
branch 'main' set up to track 'origin/main'.    ← that's what -u did
```

Refresh the repo page on GitHub, and your files and commits are there.

#### Common push errors

| Error | Cause | Fix |
|---|---|---|
| `fatal: 'origin' does not appear to be a git repository` | No remote named `origin` | `git remote add origin <url>` |
| `error: src refspec main does not match any` | No local branch called `main` (maybe it's `master`), or no commits yet | `git branch` to check the name; commit first |
| `! [rejected] main -> main (fetch first)` | GitHub has commits you don't have | `git pull` first ([Section 012](../012-Fetching_And_Pulling/README.md)), then push |
| `Permission denied (publickey)` | SSH key not set up or not added to GitHub | [Topic 6](#6-github-setup-ssh-config) |
| `remote: Permission to X denied` / `403` | You don't have write access to that repo | Ask to be a collaborator, or fork it ([Section 014](../014-Git_Collaboration_Workflow/README.md)) |

### 🔗 References

- `git push` docs: <https://git-scm.com/docs/git-push>

### 🖼️ Screenshots

![Pushing: git push <remote> <branch>](009-Introducing_Git_Push/Resources/001_git_push.png)
![Example: git push origin master](009-Introducing_Git_Push/Resources/002_git_push.png)

---

## 10. A Closer Look At Git Push

> 📁 Folder: [010-Closer_Look_At_Git_Push](010-Closer_Look_At_Git_Push/)

### 📝 Notes

- **Push in detail:** you usually push a local branch to a remote branch with the **same name**, but you don't have to:

```bash
git push <remote> <local-branch>:<remote-branch>
git push origin pancake:waffle     # Local "pancake" → remote branch "waffle"
git push -u origin dogs:cats
```

- **The `-u` option** (`--set-upstream`) sets the **upstream** of the branch you push. Think of it as a **link** between your local branch and a branch on GitHub.
  - `git push -u origin master` makes local `master` **track** `master` on `origin`.
- **What this means:** once the upstream is set, plain **`git push`** pushes the current branch to its upstream.

```bash
git push -u origin master   # First time: push and set upstream
git push                    # Next time: just this
```

#### `local:remote` visualized

```text
  git push origin pancake:waffle

  LOCAL branch "pancake"  ─────────────▶  branch "waffle" on origin (GitHub)
  (the name on your machine)              (the name on GitHub)
```

#### What the upstream link gives you

```text
  git push -u origin main

  local "main"  ═══════ tracks ═══════▶  "origin/main" (GitHub's main)

  From now on, on this branch:
    git push      → Git knows WHERE to send it
    git pull      → Git knows WHERE to get updates from (Section 012)
    git status    → "Your branch is ahead of 'origin/main' by 1 commit."
```

Check which branches track what:

```text
$ git branch -vv
* main     3c4d5e6 [origin/main] Add footer           ← linked to origin/main
  feature  9a8b7c6 Add search bar                     ← no upstream yet
```

#### No upstream? Git tells you what to do

```text
$ git push
fatal: The current branch feature has no upstream branch.
To push the current branch and set the remote as upstream, use

    git push --set-upstream origin feature
```

> 💡 With Git 2.37 or newer, `git config --global push.autoSetupRemote true` makes plain `git push` set the upstream automatically the first time.

#### Deleting a branch on GitHub

```bash
git push origin --delete waffle     # removes the "waffle" branch from origin
```

### 🖼️ Screenshots

![Push in detail: local-branch:remote-branch](010-Closer_Look_At_Git_Push/Resources/001_git_push_detail.png)
![The -u option](010-Closer_Look_At_Git_Push/Resources/002_git_push_detail.png)
![What this means: git push shorthand](010-Closer_Look_At_Git_Push/Resources/003_git_push_detail.png)

---

## 11. Another GitHub Workflow: Cloning First

> 📁 Folder: [011-Another_Github_Workflow_Cloning_First](011-Another_Github_Workflow_Cloning_First/)

### 📝 Notes

- **Option 2: Start from scratch**: create a brand new repo on GitHub → clone it → do work locally → push.
- A cloned repo already has the `origin` remote configured, so no `git remote add` is needed.

```bash
git clone <url>
cd <repo>
git remote -v      # origin is already set up
# ...work, add, commit...
git push origin main
```

#### Both workflows side by side

```text
  OPTION 1: EXISTING LOCAL REPO               OPTION 2: CLONE FIRST
  ─────────────────────────────               ─────────────────────
  (local repo with commits)                   (create the repo on GitHub, WITH a README)
           │                                            │
  create an EMPTY repo on GitHub              git clone <url>
           │                                  cd <repo>           ← origin is already set,
  git remote add origin <url>                          │            upstream is already set
  git branch -M main                          ...work, git add, git commit...
  git push -u origin main                     git push            ← no -u needed
           │                                            │
           └────────────── both end with the code on GitHub ──────┘
```

> 💡 After a clone, your local `main` **already tracks** `origin/main`, so a plain `git push` works straight away.

### 🖼️ Screenshots

![Option 2: Start From Scratch (clone first)](011-Another_Github_Workflow_Cloning_First/Resources/001_clone_first.png)

---

## 12. Main & Master: GitHub Default Branches

> 📁 Folder: [012-Main_And_Master_Github_Default_Branches](012-Main_And_Master_Github_Default_Branches/)

### 📝 Notes

- If you create a repo on GitHub **with files** (e.g. *Add a README file*), its default branch is **`main`**.
- If you create an **empty** repo and push a local repo whose branch is `master`, GitHub shows `master`.
- You can change the default branch name in your GitHub **settings**.
- To use `main` locally:

```bash
git branch -M main        # Rename the current branch (e.g. master) to main
git push -u origin main
```

#### Why there are two names

| When | What happened |
|---|---|
| 2005 – 2020 | Git's default first branch was `master` |
| Oct 2020 | GitHub changed the default for **new** repos to `main` |
| Git 2.28 (2020) | Git added the `init.defaultBranch` setting |

Both names work exactly the same. `main` vs `master` is just a **name**; nothing else is different.

#### The classic mix-up

```text
  LOCAL:  master ── A ── B             GITHUB (created with a README):  main ── R

  git push -u origin master   → GitHub now has TWO unrelated branches: main and master 😕
```

Avoid it:

```bash
git config --global init.defaultBranch main   # new local repos start on "main"
git branch -M main                            # rename an existing local master → main
```

#### Renaming `master` → `main` on a repo that's already on GitHub

```bash
git branch -m master main          # 1. rename locally
git push -u origin main            # 2. push the new name
# 3. GitHub → Settings → Default branch → choose "main"
git push origin --delete master    # 4. delete the old branch from GitHub
```

> 💡 GitHub also has a **rename** button for the default branch (Settings → Branches), which redirects the old name and shows teammates the commands to update their local copies.

### 🖼️ Screenshots

![GitHub sets main as the default branch](012-Main_And_Master_Github_Default_Branches/Resources/001_default_branch.png)

---

## 🧪 Full Hands-On Walkthrough

### Option 1: Put An Existing Local Project On GitHub

```bash
# Local project
mkdir my-project && cd my-project
git init
echo "# My Project" > README.md
git add README.md && git commit -m "Initial commit"

# On github.com: New repository → name "my-project" → leave it EMPTY → Create

git remote add origin git@github.com:your-username/my-project.git
git remote -v                       # origin (fetch) + origin (push)
git branch -M main                  # master → main
git push -u origin main             # * [new branch] main -> main

# Keep working
echo "More text" >> README.md
git commit -am "Expand README"
git push                            # upstream is set, so no arguments needed
git branch -vv                      # * main ... [origin/main] Expand README
```

### Option 2: Clone First

```bash
# On github.com: New repository → "notes" → tick "Add a README file" → Create
git clone git@github.com:your-username/notes.git
cd notes
echo "Day 1: learned git push" > day1.md
git add day1.md && git commit -m "Add day 1 notes"
git push
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git clone <url>` | Copy a remote repo (with full history) to your machine |
| `git clone <url> <folder>` | Clone into a specific folder |
| `ssh-keygen -t ed25519 -C "email"` | Create an SSH key |
| `ssh -T git@github.com` | Test your SSH connection to GitHub |
| `git remote -v` | List remotes and URLs |
| `git remote add origin <url>` | Add a remote called origin |
| `git remote set-url origin <url>` | Change a remote's URL |
| `git remote rename <old> <new>` / `git remote remove <name>` | Rename or delete a remote |
| `git push <remote> <branch>` | Push a branch to a remote |
| `git push <remote> <local>:<remote-branch>` | Push to a differently named remote branch |
| `git push -u origin main` | Push and set upstream, then just `git push` |
| `git branch -vv` | Show which remote branch each local branch tracks |
| `git push origin --delete <branch>` | Delete a branch on the remote |
| `git branch -M main` | Rename the current branch to main |
| `git config --global init.defaultBranch main` | New repos start on `main` |

---

## ✅ Key Takeaways

1. **Git** is the tool on your machine; **GitHub** is a website that hosts Git repos and adds collaboration features (PRs, issues, Pages...).
2. `git clone <url>` gives you the files **plus the full history** and an `origin` remote. Anyone can clone a public repo; pushing needs permission.
3. **SSH keys** let you push without typing credentials. Share only the **public** (`.pub`) key.
4. A **remote** is just a **name → URL** pair. `origin` is only a convention.
5. `git push -u origin main` the first time links your branch to GitHub's; after that, plain `git push` is enough.
6. Pushing an existing repo? Create the GitHub repo **empty**. Starting fresh? Create it with a README and **clone** it.
7. `main` and `master` are just names. Pick one (`init.defaultBranch`) and keep local and GitHub in sync.

---

[⬅️ Previous Section](../010-Undoing_Changes_And_Time_Traveling/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../012-Fetching_And_Pulling/README.md)
