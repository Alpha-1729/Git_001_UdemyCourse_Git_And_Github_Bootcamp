# ⚙️ 003 - Installation And Setup

[⬅️ Back to Course Home](../README.md)

Installing Git on Windows and Mac, choosing between the terminal and a GUI, configuring your identity, installing GitKraken, and a terminal crash course.

> 🎯 **By the end of this section you'll be able to:** install Git on Windows, macOS or Linux, explain why we learn the command line before GUIs, set your name and email (and understand where Git stores them), and move around, create and delete files and folders from the terminal.

---

## 📑 Topics

1. [Resources](#1-resources)
2. [Installing Git: Terminal Vs GUIs](#2-installing-git-terminal-vs-guis)
3. [Windows Git Installation](#3-windows-git-installation)
4. [Mac Git Installation](#4-mac-git-installation)
5. [Configuring Your Git Name And Email](#5-configuring-your-git-name-and-email)
6. [Installing GitKraken (Our GUI)](#6-installing-gitkraken-our-gui)
7. [Terminal Crash Course: Navigation](#7-terminal-crash-course-navigation)
8. [Terminal Crash Course: Creating Files And Folders](#8-terminal-crash-course-creating-files-and-folders)
9. [Terminal Crash Course: Deleting Files And Folders](#9-terminal-crash-course-deleting-files-and-folders)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Resources

> 📁 Folder: [001-Resources](001-Resources/)

- 🎞️ Course Slides: [Canva - Installation](https://www.canva.com/design/DAEXMu7dx04/YOhzvUC8w3J43Er_njvMnQ/view?utm_content=DAEXMu7dx04&utm_campaign=designshare&utm_medium=link&utm_source=editor) *(link may no longer work)*
- 📄 Offline PDF: [002-Git_And_GIthub_Installation.pdf](../000-Resources/001-Resources/Resources/002-Git_And_GIthub_Installation.pdf)

---

## 2. Installing Git: Terminal Vs GUIs

> 📁 Folder: [002-Installing_Git_Terminal_Vs_Guis](002-Installing_Git_Terminal_Vs_Guis/)

### 📝 Notes

- **Git is (primarily) a terminal tool.** It was created as a command-line tool: you run git commands in a Unix shell. Not the friendliest experience, but it's the core of Git.
- **The rise of GUIs:** companies have built graphical interfaces so people can use Git without being command-line experts.
- **Popular Git GUIs:** GitHub Desktop, SourceTree, Tower, **GitKraken**, Ungit. Code editors like **VS Code** also have a built-in Git panel.

#### How GUIs relate to Git

A GUI doesn't replace Git. It's a layer of buttons **on top of** the same Git commands:

```text
 ┌────────────────────────────────────────────────┐
 │  You                                           │
 └───────────┬────────────────────────┬───────────┘
             │ type commands          │ click buttons
             ▼                        ▼
 ┌──────────────────────┐   ┌──────────────────────┐
 │ Terminal             │   │ GUI (GitKraken,      │
 │ git add / commit ... │   │ GitHub Desktop, VS   │
 └──────────┬───────────┘   │ Code...)             │
            │               └──────────┬───────────┘
            │                          │ runs Git for you
            ▼                          ▼
 ┌────────────────────────────────────────────────┐
 │                 Git (the engine)               │
 │          your repository and .git folder       │
 └────────────────────────────────────────────────┘
```

Anything you do in a GUI you can do in the terminal, and the terminal can do **more**.

| | ✅ Pros | ❌ Cons |
|---|---|---|
| **GUI Clients** | • Much lower barrier to entry for beginners<br>• Friendlier, can be a better experience (when it works)<br>• Some people prefer the visual experience | • Lots of "magic": Git's inner workings are hidden<br>• Leads to dependence on one piece of software<br>• Hard to fix serious problems without the command line<br>• Buttons and menus differ between GUIs |
| **Command Line** | • All docs and online resources use the command line<br>• Much faster once you're comfortable<br>• Some advanced features exist **only** on the command line<br>• Commands are the same on every machine | • Not beginner-friendly at all; commands are hard to remember at first<br>• Some practiced users just don't enjoy it (matter of preference) |

> 💡 **The course approach (and a good habit):** learn the **command line first** so you truly understand what's happening, then use a GUI to **visualize** history when it helps. Many professionals use both.

### 🔗 References

- Popular Git GUI clients: <https://git-scm.com/downloads/guis>

### 🖼️ Screenshots

![Git is primarily a terminal tool](002-Installing_Git_Terminal_Vs_Guis/Resources/001_git.png)
![The Rise of GUIs](002-Installing_Git_Terminal_Vs_Guis/Resources/002_git_gui.png)
![GUI pros and cons](002-Installing_Git_Terminal_Vs_Guis/Resources/003_git_gui_pros_cons.png)
![Command line pros and cons](002-Installing_Git_Terminal_Vs_Guis/Resources/004_git_command_line_pros_cons.png)

---

## 3. Windows Git Installation

> 📁 Folder: [003-Windows_Git_Installation](003-Windows_Git_Installation/)

### 📝 Notes

- **Git Bash** emulates the Unix-based Git command-line experience on Windows.
  1. Download **Git for Windows**: <https://git-scm.com/download/win>
  2. Run the downloaded `.exe` to install Git Bash.
  3. During install, choose **VS Code** as Git's default text editor.
- **Why Git Bash?**
  - **Bash** is a widely used command-line interface and the default shell on Linux and Mac.
  - Git was designed to run on a Unix-based interface like Bash.
  - Windows ships with **Command Prompt**, which is **not** Unix-based.
  - Git Bash emulates a Bash experience on Windows and comes with Git.

#### Installer choices, screen by screen

The installer asks many questions. The defaults are fine for most screens. These are the ones worth knowing:

| Installer screen | Recommended choice | Why |
|---|---|---|
| Choosing the default editor | **Use Visual Studio Code as Git's default editor** | Commit messages and merges open in an editor you know (the default, Vim, confuses beginners, see [Section 005](../005-Commits_In_Detail/README.md)) |
| Adjusting the name of the initial branch | "Let Git decide" **or** override with `main` | `main` matches GitHub's default |
| Adjusting your PATH environment | **Git from the command line and also from 3rd-party software** | Git then works in Git Bash, PowerShell, CMD and VS Code |
| Choosing the SSH executable | Use bundled OpenSSH | Needed later for GitHub SSH keys |
| Configuring line ending conversions | **Checkout Windows-style, commit Unix-style** | Avoids line-ending noise when working with Mac/Linux teammates |
| Configuring the terminal emulator | Use MinTTY | A nicer Git Bash window |
| Credential helper | Git Credential Manager | Remembers your GitHub login for HTTPS |

> 💡 **Alternative install** from PowerShell: `winget install --id Git.Git -e --source winget`

#### Check that it worked

Open **Git Bash** (Start menu, or right-click inside a folder → *Open Git Bash here*) and run:

```text
$ git --version
git version 2.43.0.windows.1      ← your number may be newer; any recent version is fine
```

```text
 Git Bash window
 ┌─────────────────────────────────────────────────────┐
 │ you@PC MINGW64 ~                                    │  ← user@computer, shell, current folder
 │ $ git --version                                     │  ← $ is the prompt: type after it
 │ git version 2.43.0.windows.1                        │
 └─────────────────────────────────────────────────────┘
```

> ℹ️ In Git Bash, Windows drives look like Unix paths: `C:\Users\you\Desktop` becomes `/c/Users/you/Desktop`.

### 🖼️ Screenshots

![Windows Install](003-Windows_Git_Installation/Resources/001_git_windows.png)
![Why Git Bash](003-Windows_Git_Installation/Resources/002_git_bash.png)

---

## 4. Mac Git Installation

> 📁 Folder: [004-Mac_Git_Installation](004-Mac_Git_Installation/)

### 📝 Notes

- Download page: <https://git-scm.com/download/mac>
- Options for installing Git on macOS:

| Option | Command / How |
|---|---|
| Homebrew | `brew install git` |
| MacPorts | `sudo port install git` |
| Xcode | Apple ships a binary package of Git with Xcode |
| **Binary installer** ⭐ | Download the installer (used in the course) |
| Build from source | Tarballs on kernel.org |
| git-gui / gitk | `brew install git-gui` |

#### Is Git already installed?

macOS often includes Git through Apple's **Command Line Tools**. Open **Terminal** and check:

```text
$ git --version
git version 2.39.3 (Apple Git-146)     ← already installed (Apple's version)
```

- If instead a pop-up asks you to install the **command line developer tools**, accept it, or run `xcode-select --install`.
- Apple's bundled Git is often a bit older. To get the latest and keep it updated easily, use **Homebrew**:

```bash
brew install git      # install
brew upgrade git      # update later
which git             # /opt/homebrew/bin/git (Apple Silicon) or /usr/local/bin/git (Intel) = Homebrew's Git
```

#### Bonus: Linux

```bash
sudo apt install git        # Debian / Ubuntu
sudo dnf install git        # Fedora
git --version
```

### 🖼️ Screenshots

![Download Git for macOS](004-Mac_Git_Installation/Resources/001_git_mac.png)

---

## 5. Configuring Your Git Name And Email

> 📁 Folder: [005-Configuring_Your_Git_Name_And_Email](005-Configuring_Your_Git_Name_And_Email/)

### 📝 Notes

- After installing Git, configure some basic info. No account is needed, but you must provide **your name** and **your email**.
- GUIs usually ask for name and email the first time you open them.
- 💡 When you start using GitHub, your Git email should **match your GitHub account email**.

```bash
# Set your name (associated with every commit you make)
git config --global user.name "Your Name"

# Set your email
git config --global user.email "you@example.com"

# View the current configured name / email
git config user.name
git config user.email
```

#### Why name and email matter

Every commit permanently records who made it:

```text
$ git log
commit 3b9e7d1a6c2f4e8b9d0a1c2e3f4a5b6c7d8e9f01
Author: Your Name <you@example.com>          ← comes from user.name / user.email
Date:   Mon Jan 4 10:21:43 2021 +0530

    Write intro
```

- **GitHub uses the email** to link commits to your account (your avatar and profile link appear next to them).
- 🔒 **Privacy tip:** if you don't want your real email in public history, GitHub gives you a private address like `12345678+username@users.noreply.github.com` (*GitHub → Settings → Emails*). Use that as `user.email`.

#### Where does Git store this? The 3 config levels

```text
 ┌────────────────────────────────────────────────────────────────┐
 │ SYSTEM  --system   every user on the computer                  │
 │  ┌──────────────────────────────────────────────────────────┐  │
 │  │ GLOBAL  --global   you, in every repo   (~/.gitconfig)   │  │
 │  │  ┌────────────────────────────────────────────────────┐  │  │
 │  │  │ LOCAL  --local   one repo only   (.git/config)     │  │  │
 │  │  └────────────────────────────────────────────────────┘  │  │
 │  └──────────────────────────────────────────────────────────┘  │
 └────────────────────────────────────────────────────────────────┘
   The most specific level wins: local > global > system
```

- `--global` writes to the file **`~/.gitconfig`** in your home folder:

```ini
[user]
    name = Your Name
    email = you@example.com
```

- Use `--local` (inside a repo) to use a different identity for one project, e.g. a work email ([Section 018](../018-Git_Behind_The_Scenes_Hashing_And_Objects/README.md)).

#### Useful config commands

```bash
git config --list                       # Show every setting in effect
git config --list --show-origin         # ...and which file each one comes from
git config --global core.editor "code --wait"     # Use VS Code as the editor
git config --global init.defaultBranch main       # New repos start with "main"
git config --global --edit              # Open ~/.gitconfig in your editor
```

#### ⚠️ Common mistakes

- **Forgetting the quotes** around a name with a space: `git config --global user.name Your Name` silently saves only `Your`. Git treats `Name` as a separate extra argument. Always use quotes, then check with `git config user.name`.
- **Typos create new, useless settings:** `git config --global user.nmae "Me"` silently creates `user.nmae`. Check with `git config --list` and remove mistakes with `git config --global --unset user.nmae`.
- **Not configuring at all:** Git guesses from your computer's account name and shows a warning on your first commit. Set it properly before you start.

### 🖼️ Screenshots

![Configuring Git](005-Configuring_Your_Git_Name_And_Email/Resources/001_configure_git.png)
![Configure user.name](005-Configuring_Your_Git_Name_And_Email/Resources/002_configure_git_name.png)
![Configure user.email](005-Configuring_Your_Git_Name_And_Email/Resources/003_configure_git_email.png)

---

## 6. Installing GitKraken (Our GUI)

> 📁 Folder: [006-Installing_Gitkraken_Our_Gui](006-Installing_Gitkraken_Our_Gui/)

### 📝 Notes

- Many GUI options exist and most are easy to install.
- The course uses **GitKraken**. It's free (there's a paid tier we don't need).
- Download: <https://www.gitkraken.com/>

#### What GitKraken is good for

```text
 GitKraken window (simplified)
 ┌──────────────┬──────────────────────────────────────────┬──────────────────┐
 │ LOCAL        │  ● add footer          (main)            │ Commit details   │
 │  main        │  │                                        │  author, date,   │
 │  dark-mode   │  │ ● try dark colors    (dark-mode)       │  changed files,  │
 │ REMOTE       │  │/                                       │  diff of each    │
 │  origin      │  ● add navbar                             │  file            │
 │              │  ● initial commit                         │                  │
 └──────────────┴──────────────────────────────────────────┴──────────────────┘
   branches        the commit GRAPH (where GUIs shine)         details panel
```

- **Seeing the commit graph:** branches, merges and where HEAD is, at a glance.
- **Staging individual lines** and reviewing diffs with clicks.
- **Resolving merge conflicts** in a visual editor.

> 💡 Other free options: **VS Code's Source Control panel** (built in, see the *Source Control* icon in the sidebar) and **GitHub Desktop**. In the terminal, `git log --oneline --graph --all` draws a text version of the graph.

### 🖼️ Screenshots

![Installing a GUI - GitKraken](006-Installing_Gitkraken_Our_Gui/Resources/001_gui.png)

---

## 7. Terminal Crash Course: Navigation

> 📁 Folder: [007-Terminal_Crash_Course_Navigation](007-Terminal_Crash_Course_Navigation/)

### 📝 Notes

```bash
pwd             # Print working directory (where am I?)
ls              # List files and folders in the current directory
ls -a           # List including hidden files (like .git)
cd folderName   # Change into a folder
cd ..           # Go up one level
cd ~            # Go to your home directory

open .          # Mac: open Finder in the current folder
start .         # Windows: open File Explorer in the current folder
```

#### Your file system is a tree

```text
/Users/you                 ← "~" (home)
├── Desktop
│   └── projects
│       ├── blog
│       └── portfolio
│           ├── index.html
│           └── css
│               └── style.css
└── Documents
```

#### Walking around the tree

```text
$ pwd
/Users/you

$ cd Desktop/projects/portfolio      ← relative path: starts from where you are
$ pwd
/Users/you/Desktop/projects/portfolio

$ ls
css  index.html

$ cd ..                              ← up one level
$ pwd
/Users/you/Desktop/projects

$ cd /Users/you/Documents            ← absolute path: starts from the root "/"
$ cd ~                               ← back home from anywhere
```

#### Path shortcuts

| Symbol | Meaning | Example |
|---|---|---|
| `.` | The current folder | `open .` |
| `..` | The parent folder (one level up) | `cd ../..` (up two levels) |
| `~` | Your home folder | `cd ~/Desktop` |
| `/` | The root of the file system (at the start of a path) | `cd /` |
| `-` | The previous folder you were in | `cd -` |

#### More useful navigation commands

```bash
ls -l           # Long list: permissions, size, date
ls -la          # Long list including hidden files
ls css          # List another folder without going into it
cd "My Folder"  # Folder names with spaces need quotes (or My\ Folder)
```

> 💡 **Press Tab to auto-complete** file and folder names. Type `cd Desk` + Tab → `cd Desktop/`. It's faster and avoids typos. Press **↑** to repeat previous commands.
>
> ⚠️ `.git` is hidden, so plain `ls` won't show it. Use `ls -a` to check whether a folder is a Git repository ([Section 004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md)).

---

## 8. Terminal Crash Course: Creating Files And Folders

> 📁 Folder: [008-Terminal_Crash_Course_Creating_Files_And_Folders](008-Terminal_Crash_Course_Creating_Files_And_Folders/)

### 📝 Notes

```bash
touch hello.txt                  # Create a file
touch hello.txt app.py index.html  # Create multiple files at once
touch Pets/dog.py                # Create a file in another location

mkdir Pets                       # Create a folder
```

#### Building a small project structure

```text
$ mkdir Pets
$ touch Pets/dog.py Pets/cat.py
$ mkdir -p Pets/images/thumbnails     ← -p creates all missing parent folders at once
$ ls Pets
cat.py  dog.py  images

Result:
Pets/
├── cat.py
├── dog.py
└── images/
    └── thumbnails/
```

#### Creating files with content, and reading them

```bash
echo "Hello World" > hello.txt     # Create/overwrite hello.txt with this text
echo "Second line" >> hello.txt    # Append a line to the end
cat hello.txt                      # Print the file's contents
code hello.txt                     # Open in VS Code (if the 'code' command is installed)
```

| Operator | Effect | ⚠️ |
|---|---|---|
| `>` | Writes to the file, **replacing** everything in it | Destroys existing content |
| `>>` | **Appends** to the end of the file | Safe for adding lines |

#### Copying, moving and renaming (handy extras)

```bash
cp hello.txt hello-copy.txt        # Copy a file
cp -r Pets Pets-backup             # Copy a folder (recursive)
mv hello.txt greeting.txt          # Rename a file
mv greeting.txt Pets/              # Move a file into a folder
```

> 💡 `touch` on a file that already exists doesn't change its contents. It only updates its "last modified" time.

---

## 9. Terminal Crash Course: Deleting Files And Folders

> 📁 Folder: [009-Terminal_Crash_Course_Deleting_Files_And_Folders](009-Terminal_Crash_Course_Deleting_Files_And_Folders/)

### 📝 Notes

- `rm` deletes files. ⚠️ There is no recycle bin; deleted files are gone.
- Use `rm -rf` to delete a directory (**r = recursive, f = force**).

```bash
rm app.js            # Delete a file
rmdir EmptyFolder    # Delete an empty folder
rm -rf folderName    # Delete a non-empty folder and everything inside it

# Clear the terminal: `clear`, or Cmd + K on Mac
```

#### Which delete command do I need?

```text
 Is it a file?  ──yes──▶  rm file.txt
      │
      no (a folder)
      │
 Is it empty?   ──yes──▶  rmdir folder
      │
      no
      ▼
 rm -r folder      (asks about write-protected files)
 rm -rf folder     (asks NOTHING: force)
```

```text
$ rmdir Pets
rmdir: failed to remove 'Pets': Directory not empty     ← rmdir only removes EMPTY folders

$ rm Pets
rm: cannot remove 'Pets': Is a directory                ← rm needs -r for folders

$ rm -r Pets                                            ✅ removed
```

| Flag | Meaning |
|---|---|
| `-r` | **Recursive**: go inside the folder and delete everything in it |
| `-f` | **Force**: never ask for confirmation, ignore missing files |
| `-i` | **Interactive**: ask before each deletion (safer) |

#### ⚠️ Be careful

- `rm -rf` is **permanent and silent**. Double-check the path before pressing Enter, and run `pwd` first.
- Never run `rm -rf` on `/`, `~` or `*` unless you know exactly what you're doing.
- Deleting the hidden **`.git`** folder (`rm -rf .git`) deletes the **entire Git history** of a project. The files stay, but Git forgets everything ([Section 004](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md)).

### 🖼️ Screenshots

![rm -rf command](009-Terminal_Crash_Course_Deleting_Files_And_Folders/Resources/001_rm_command.png)

---

## 🧪 Full Hands-On Walkthrough

Run this right after installing Git:

```bash
# 1. Verify the install
git --version

# 2. Configure your identity (once per computer)
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global core.editor "code --wait"     # optional: VS Code as editor
git config --global init.defaultBranch main       # optional: start repos on "main"
git config --list --show-origin                   # check everything

# 3. Terminal practice
cd ~/Desktop
mkdir terminal-practice && cd terminal-practice
pwd
mkdir -p notes/drafts
touch notes/todo.txt app.py
echo "Learn Git" > notes/todo.txt
cat notes/todo.txt
ls -la
mv app.py main.py
cd notes && pwd && cd ..
rm main.py
rm -r notes
cd .. && rmdir terminal-practice                  # empty now, so rmdir works
```

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git --version` | Check that Git is installed (and which version) |
| `git config --global user.name "Name"` | Set your name for all repos |
| `git config --global user.email "email"` | Set your email for all repos |
| `git config --list --show-origin` | Show all settings and where they come from |
| `git config --global core.editor "code --wait"` | Use VS Code as Git's editor |
| `pwd` | Show the current folder |
| `ls` / `ls -a` / `ls -la` | List / include hidden / detailed list |
| `cd <dir>` / `cd ..` / `cd ~` / `cd -` | Go into / up / home / back |
| `touch <file>` | Create an empty file |
| `mkdir <dir>` / `mkdir -p a/b/c` | Create a folder / nested folders |
| `echo "text" > file` / `>> file` | Write / append text to a file |
| `cat <file>` | Show a file's contents |
| `cp` / `mv` | Copy / move or rename |
| `rm <file>` | Delete a file (permanently) |
| `rmdir <dir>` | Delete an empty folder |
| `rm -rf <dir>` | Delete a folder and everything in it (careful!) |
| `clear` | Clear the terminal screen |

---

## ✅ Key Takeaways

1. Git is a **command-line tool first**. GUIs are friendly layers on top. Learn the terminal, use GUIs to visualize.
2. **Windows:** install **Git for Windows** and use **Git Bash**. **macOS:** Command Line Tools or **Homebrew** (`brew install git`).
3. Set **`user.name`** and **`user.email`** once with `--global`. They're stamped on every commit, and the email links commits to GitHub.
4. Git config has **3 levels**: system < global (`~/.gitconfig`) < local (`.git/config`). The most specific wins.
5. Terminal basics: `pwd`, `ls -a`, `cd`, `touch`, `mkdir`, `rm`, `rm -rf`. Deleting is **permanent**, so check before you press Enter.

---

[⬅️ Previous Section](../002-Introducing_Git/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../004-The_Very_Basics_Of_Git_Adding_And_Committing/README.md)
