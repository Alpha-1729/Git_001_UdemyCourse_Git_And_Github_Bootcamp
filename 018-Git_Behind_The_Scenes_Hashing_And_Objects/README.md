# 🔬 018 - Git Behind The Scenes: Hashing & Objects

[⬅️ Back to Course Home](../README.md)

What's inside the `.git` folder (config, refs, HEAD, objects), how hashing and SHA-1 work, Git as a key-value store, and the object types: blobs, trees and commits.

> 📄 Offline slides PDF: [016_Git_And_Github_BehindTheScenes.pdf](../000-Resources/001-Resources/Resources/016_Git_And_Github_BehindTheScenes.pdf)
>
> 🎯 **By the end of this section you'll be able to:** find your way around the `.git` folder, explain what a branch and HEAD *really* are (tiny text files!), describe how Git uses SHA-1 hashes as keys in a key-value store, store and read objects with `git hash-object` and `git cat-file`, and draw how **commits → trees → blobs** fit together.

---

## 📑 Topics

1. [Working With The Local Config File](#1-working-with-the-local-config-file)
2. [Inside Git: The Refs Directory](#2-inside-git-the-refs-directory)
3. [Inside Git: The HEAD File](#3-inside-git-the-head-file)
4. [Inside Git: The Objects Folder](#4-inside-git-the-objects-folder)
5. [A Crash Course On Hashing Functions](#5-a-crash-course-on-hashing-functions)
6. [Git As A Key-Value Datastore](#6-git-as-a-key-value-datastore)
7. [Hashing With Git Hash-Object](#7-hashing-with-git-hash-object)
8. [Retrieving Data With Git Cat-File](#8-retrieving-data-with-git-cat-file)
9. [Deep Dive Into Git Objects: Blobs](#9-deep-dive-into-git-objects-blobs)
10. [Deep Dive Into Git Objects: Trees](#10-deep-dive-into-git-objects-trees)
11. [Deep Dive Into Git Objects: Commits](#11-deep-dive-into-git-objects-commits)

Extras: [🧩 Putting It All Together](#-putting-it-all-together) · [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. Working With The Local Config File

> 📁 Folder: [001-Working_With_The_Local_Config_File](001-Working_With_The_Local_Config_File/)

### 📝 Notes

- **What's in `.git`?** There's more, but the juicy stuff is: **`objects`** (folder), **`config`**, **`HEAD`**, **`index`** (files) and **`refs`** (folder).
- **Config:** the `.git/config` file holds configuration. We've set global settings like name and email for every repo, but you can also configure things **per repo**.
- The local config holds sections such as `[core]`, `[remote "origin"]` (url + fetch), `[branch "master"]` (tracking info), `[user]` and `[color]`.

```bash
git config --local user.name "Your Name"     # Applies to this repo only
git config --local user.email "you@example.com"
```

```ini
# .git/config: per-repo colors
[color]
    ui = true
[color "branch"]
    local = cyan
    current = yellow bold
[color "diff"]
    old = magenta bold
```

#### The `.git` folder at a glance

```text
 .git/
 ├── config        ← settings for THIS repo (this topic)
 ├── HEAD          ← which branch you're on (Topic 3)
 ├── index         ← the staging area (binary file)
 ├── refs/         ← branches, remote branches, tags (Topic 2)
 ├── objects/      ← ALL content: blobs, trees, commits, tags (Topics 4–11)
 ├── logs/         ← the reflog (Section 019)
 ├── hooks/        ← optional scripts that run on events
 └── description, info/, packed-refs, ORIG_HEAD, FETCH_HEAD ...
```

#### A typical `.git/config`, explained

```ini
[core]
    repositoryformatversion = 0
    filemode = false          # ignore executable-bit changes (common on Windows)
    bare = false              # a normal repo with a working directory
    logallrefupdates = true   # keep a reflog
[remote "origin"]             # created by "git clone" or "git remote add"
    url = git@github.com:you/repo.git
    fetch = +refs/heads/*:refs/remotes/origin/*    # GitHub's branches → origin/*
[branch "master"]             # created by "git push -u" / clone: the upstream link
    remote = origin
    merge = refs/heads/master
[user]                        # this repo only: e.g. your WORK email for a work repo
    email = you@work-company.com
```

#### Three levels, and who wins

```text
  --system  (all users)       ┐
  --global  (~/.gitconfig)    ├─ more specific wins:  LOCAL > GLOBAL > SYSTEM
  --local   (.git/config)     ┘
```

```bash
git config --list --show-origin     # every setting AND the file it comes from
git config --local --list           # only this repo's settings
git config --local --edit           # open .git/config in your editor
```

> 💡 Classic use case: your global email is personal, but for one work repo you run `git config --local user.email "you@work-company.com"`. More on the config levels in [Section 003](../003-Installation_And_Setup/README.md).

### 🔗 References

- `git config` docs (all options, including colors): <https://git-scm.com/docs/git-config>

### 🖼️ Screenshots

![What is in .git?](001-Working_With_The_Local_Config_File/Resources/001_local_config.png)
![The config file](001-Working_With_The_Local_Config_File/Resources/002_local_config.png)
![A local .git/config with core, remote and branch sections](001-Working_With_The_Local_Config_File/Resources/003_local_config.png)
![Setting user and colors in the local config](001-Working_With_The_Local_Config_File/Resources/001_config_color.png)

---

## 2. Inside Git: The Refs Directory

> 📁 Folder: [002-Inside_Git_Refs_Directory](002-Inside_Git_Refs_Directory/)

### 📝 Notes

- **`refs/heads`** holds **one file per branch**. Each file is named after a branch and contains the **hash of the commit at the tip of that branch**.
  - e.g. `refs/heads/master` contains the hash of the last commit on `master`.
- **`refs/tags`** holds **one file per tag**.
- **`refs/remotes`** holds remote tracking branches (e.g. `refs/remotes/origin/master`).

```bash
cat .git/refs/heads/master      # Prints a 40-character commit hash
ls .git/refs/tags
```

#### What's inside

```text
 .git/refs/
 ├── heads/                 ← local branches
 │   ├── master             → contains: 3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d
 │   └── feature            → contains: 9a8b7c6d...
 ├── remotes/               ← remote tracking branches (Section 012)
 │   └── origin/
 │       └── master         → contains: a1b2c3d4...
 └── tags/                  ← tags (Section 017)
     └── v1.0.0             → contains: 696e736b...
```

#### Proof: a branch is just a file with a hash in it

```text
$ git branch experiment
$ cat .git/refs/heads/experiment
3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d
$ git rev-parse HEAD
3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d      ← the same hash: the new branch points at HEAD's commit
```

- That's why creating a branch is **instant and nearly free**: Git just writes a 41-byte file.
- Making a commit on a branch = Git **overwrites that file** with the new commit's hash.

> ℹ️ After a clone or `git gc`, many refs are stored together in one file, **`.git/packed-refs`**, instead of individual files. They behave exactly the same. Use `git show-ref` to list all refs regardless of where they are stored.

### 🖼️ Screenshots

![Refs folder: heads and tags](002-Inside_Git_Refs_Directory/Resources/001_refs.png)

---

## 3. Inside Git: The HEAD File

> 📁 Folder: [003-The_Head_File](003-The_Head_File/)

### 📝 Notes

- **HEAD is just a text file** that keeps track of where HEAD points.
- If it contains `ref: refs/heads/master`, HEAD points to the **master branch**.
- In **detached HEAD** (e.g. after `git checkout d8194d6`), the HEAD file contains a **commit hash** instead of a branch reference.

```bash
cat .git/HEAD        # ref: refs/heads/master   (or a raw hash when detached)
```

#### The chain from HEAD to a commit

```text
  .git/HEAD                      .git/refs/heads/master          .git/objects/3c/4d5e6...
 ┌────────────────────────┐     ┌──────────────────────────┐     ┌─────────────────────┐
 │ ref: refs/heads/master │ ──▶ │ 3c4d5e6f7a8b9c0d1e2f...  │ ──▶ │ commit object       │
 └────────────────────────┘     └──────────────────────────┘     └─────────────────────┘
       "which branch?"                "which commit?"                  the actual data
```

#### Watch it change

```text
$ cat .git/HEAD
ref: refs/heads/master

$ git switch feature
$ cat .git/HEAD
ref: refs/heads/feature            ← switching branches = rewriting this one line

$ git checkout d8194d6
$ cat .git/HEAD
d8194d6a3b1c2e4f5a6b7c8d9e0f1a2b3c4d5e6f   ← detached: a raw hash, no branch
```

> 💡 Prefer commands over `cat`: `git symbolic-ref HEAD` prints `refs/heads/master` (and fails when HEAD is detached); `git rev-parse HEAD` prints the commit hash.

### 🖼️ Screenshots

![HEAD is a text file that tracks where HEAD points](003-The_Head_File/Resources/001_head.png)
![Detached HEAD: HEAD points at a commit](003-The_Head_File/Resources/002_head.png)

---

## 4. Inside Git: The Objects Folder

> 📁 Folder: [004-The_Object_Folder](004-The_Object_Folder/)

### 📝 Notes

- The **objects** directory holds all the repo's data: backups of files, the commits, and more.
- Inside are folders with **two-character hexadecimal names**, each holding **compressed** files, so they won't look like much if you open them.
- **4 types of Git objects:**

| Object | Stores |
|---|---|
| **commit** | A tree, parent(s), author, committer and message |
| **tree** | A directory listing (pointers to blobs and other trees) |
| **blob** | The contents of a file |
| **annotated tag** | A tag with tagger, date and message |

#### What it looks like on disk

```text
$ find .git/objects -type f
.git/objects/57/e9529754dc514a3ec10db2ff882018fbe1fcbf     ← a tree
.git/objects/ce/013625030ba8dba906f756967f9e9ca394464a     ← a blob ("hello")
.git/objects/ea/22015f7800ba24b6e09c32ef9925dfc20aa84a     ← a commit
              ▲▲ └──────────────── remaining 38 chars ─────┘
         first 2 chars of the hash = folder name
```

- The files are **zlib-compressed**, so `cat` shows gibberish. Use `git cat-file` ([Topic 8](#8-retrieving-data-with-git-cat-file)).
- Over time, and after a clone, Git bundles objects into **packfiles** (`.git/objects/pack/*.pack`) to save space. `git count-objects -v` shows the numbers.

#### How the 4 object types point to each other

```text
  annotated TAG ──▶ COMMIT ──▶ TREE (root folder) ──▶ BLOB  (file content)
                      │                         └──▶ TREE  (subfolder) ──▶ BLOB ...
                      └──▶ parent COMMIT ──▶ TREE ──▶ ...
```

### 🖼️ Screenshots

![Objects folder](004-The_Object_Folder/Resources/001_object.png)
![4 types of Git objects: commit, tree, blob, annotated tag](004-The_Object_Folder/Resources/002_object.png)

---

## 5. A Crash Course On Hashing Functions

> 📁 Folder: [005-A_Crash_Course_On_Hashing](005-A_Crash_Course_On_Hashing/)

### 📝 Notes

- **Hashing functions** map input data of any size to **fixed-size output values**.
- **Cryptographic hash functions:**
  1. **One-way**: infeasible to invert.
  2. A **small change in input** gives a **large change in output**.
  3. **Deterministic**: the same input always gives the same output.
  4. **Unlikely to find two inputs with the same output** (collision resistant).
- **SHA-1:** Git uses SHA-1 (though this is set to change eventually; newer Git versions support SHA-256).
  - SHA-1 always produces a **40-digit hexadecimal** number.
  - The commit hashes we've seen a million times are SHA-1 outputs.

#### A tiny change, a totally different hash

```text
$ echo 'hello' | git hash-object --stdin
ce013625030ba8dba906f756967f9e9ca394464a

$ echo 'Hello' | git hash-object --stdin          ← only ONE letter changed (h → H)
e965047ad7c57865823c7d992b1d046ea66edf78          ← completely different hash
```

#### Why each property matters to Git

| Property | What it gives Git |
|---|---|
| **Deterministic** | The same content always gets the same ID, on every computer in the world |
| **Avalanche effect** (small change → big change) | Any change, even one character, is detected immediately |
| **Fixed size** | A 1-byte file and a 1-GB file both get a 40-character ID |
| **Collision resistant** | The hash can safely act as the content's unique **ID** |
| **One-way** | (Not really needed by Git, but part of the definition) |

> ℹ️ SHA-1 has known theoretical weaknesses, so Git hardened its SHA-1 implementation and can create **SHA-256** repositories (`git init --object-format=sha256`). Most repos, including GitHub's, still use SHA-1 today.

### 🔗 References

- Online SHA-1 generator: <https://linkgod.github.io/SHA-1/>

### 🖼️ Screenshots

![Hashing functions: arbitrary input, fixed-size output](005-A_Crash_Course_On_Hashing/Resources/001_hashing_function.png)
![Properties of cryptographic hash functions](005-A_Crash_Course_On_Hashing/Resources/002_hashing_function.png)
![SHA-1: 40-digit hexadecimal hashes](005-A_Crash_Course_On_Hashing/Resources/003_hashing_function.png)

---

## 6. Git As A Key-Value Datastore

> 📁 Folder: [006-Git_As_A_Key_Value_Datastore](006-Git_As_A_Key_Value_Datastore/)

### 📝 Notes

- **Git is a key-value data store.** You can put any kind of content into a Git repo, and Git hands back a **unique key** you can later use to get that content back.
- The keys are **SHA-1 checksums** of the content.
- Git uses SHA-1 to hash **files, directories and commits**. V1 and V2 of `app.js` have different content, so they get different hashes and are stored side by side.
  - 💬 *"Please give me the content for this key: 83baae61804e65cc73a7201a7252750c76066a30"* → V2 of `app.js`.

#### Like a giant dictionary

```text
        KEY  (SHA-1 of the content)                         VALUE  (the content)
  ┌──────────────────────────────────────────┐        ┌──────────────────────────────┐
  │ ce013625030ba8dba906f756967f9e9ca394464a │  ───▶  │ "hello\n"                    │
  │ 83baae61804e65cc73a7201a7252750c76066a30 │  ───▶  │ app.js (version 2)           │
  │ 57e9529754dc514a3ec10db2ff882018fbe1fcbf │  ───▶  │ a tree (folder listing)      │
  └──────────────────────────────────────────┘        └──────────────────────────────┘
```

#### What "content-addressable" means for you

| Because the key **is** the hash of the content... | ...you get |
|---|---|
| Identical content always has the identical key | **Deduplication**: 100 copies of the same file are stored **once** |
| Any change, even accidental corruption, changes the hash | **Integrity**: Git notices damaged or tampered data |
| The key doesn't depend on the file's name or location | **Renaming or moving** a file doesn't store its content again |

### 🖼️ Screenshots

![Git database: a key-value store](006-Git_As_A_Key_Value_Datastore/Resources/001_git_database.png)
![Looking up content by key](006-Git_As_A_Key_Value_Datastore/Resources/002_git_database.png)
![Git uses SHA-1 to hash files, directories and commits](006-Git_As_A_Key_Value_Datastore/Resources/003_hashing_function.png)

---

## 7. Hashing With Git Hash-Object

> 📁 Folder: [007-Hashing_With_Git_Hash_Object](007-Hashing_With_Git_Hash_Object/)

### 📝 Notes

- **`git hash-object`** takes some data, (optionally) stores it in `.git/objects`, and returns the SHA-1 hash that refers to it.
- In its simplest form it only **returns the key that WOULD be used**. It doesn't store anything.
- `--stdin` hashes content from standard input instead of a file.
- **`-w`** actually **writes the object** into the database.
- Storage layout: for a 40-character hash, the object lives in `.git/objects/<first 2 chars>/<remaining 38 chars>`.

```bash
echo 'hello' | git hash-object --stdin        # Just print the hash
echo 'hello' | git hash-object --stdin -w     # Hash AND store it in .git/objects
git hash-object <file>                        # Hash a file
git hash-object <file> -w                     # Hash and store a file
# e.g. ce013625030ba8dba906f756967f9e9ca394464a → .git/objects/ce/013625030ba8dba906f756967f9e9ca394464a
```

#### See it for yourself

```text
$ echo 'hello' | git hash-object --stdin          ← only computes the key
ce013625030ba8dba906f756967f9e9ca394464a
$ find .git/objects -type f                       ← nothing was stored

$ echo 'hello' | git hash-object --stdin -w       ← -w = write
ce013625030ba8dba906f756967f9e9ca394464a
$ find .git/objects -type f
.git/objects/ce/013625030ba8dba906f756967f9e9ca394464a   ← now it's in the database
```

#### 🤯 What Git actually hashes

Git doesn't hash just the content. It hashes a small **header + the content**: `blob <size-in-bytes>\0<content>`.

```text
$ echo 'hello' | sha1sum                       ← plain SHA-1 of "hello\n"
f572d396fae9206628714fb2ce00f72e94f2258f  -

$ printf 'blob 6\0hello\n' | sha1sum           ← SHA-1 of "blob 6" + NUL byte + "hello\n"
ce013625030ba8dba906f756967f9e9ca394464a  -    ← exactly Git's blob hash!
```

That's why every Git installation in the world gives `ce013625...` for `hello`.

### 🔗 References

- `git hash-object` docs: <https://git-scm.com/docs/git-hash-object>

### 🖼️ Screenshots

![echo 'hello' | git hash-object --stdin](007-Hashing_With_Git_Hash_Object/Resources/001_hash_object.png)
![git hash-object <file>](007-Hashing_With_Git_Hash_Object/Resources/002_hash_object.png)
![-w writes the object to the database](007-Hashing_With_Git_Hash_Object/Resources/003_hash_object.png)

---

## 8. Retrieving Data With Git Cat-File

> 📁 Folder: [008-Retrieving_Data_With_Git_Cat_File](008-Retrieving_Data_With_Git_Cat_File/)

### 📝 Notes

- Once data is in the object database, **`git cat-file`** gets it back.
- **`-p`** pretty-prints the object's contents according to its type. A full hash or a short prefix (e.g. 5 characters) both work.

```bash
git cat-file -p <full-hash>
git cat-file -p ce013                  # A short hash works too
git hash-object index.html -w          # Store a file's contents
git cat-file -p <hash> > restored.html # Rebuild the file from its hash
```

#### The four useful flags

| Flag | Shows | Example output |
|---|---|---|
| `-p` | The content, pretty-printed for its type | `hello` |
| `-t` | The object's **type** | `blob` / `tree` / `commit` / `tag` |
| `-s` | The object's **size** in bytes | `6` |
| `-e` | Nothing; the exit code says whether the object **exists** | *(exit 0 = yes)* |

```text
$ git cat-file -t ce013
blob
$ git cat-file -s ce013
6
$ git cat-file -p ce013
hello
```

#### Round trip: file → database → file

```text
 index.html ──git hash-object -w──▶ .git/objects/1f/7a7a47...  ──git cat-file -p──▶ restored.html
 (your file)                         (compressed blob, keyed by hash)                (identical content)
```

### 🔗 References

- `git cat-file` docs: <https://git-scm.com/docs/git-cat-file>

### 🖼️ Screenshots

![git cat-file -p <object-hash>](008-Retrieving_Data_With_Git_Cat_File/Resources/001_cat_file.png)

---

## 9. Deep Dive Into Git Objects: Blobs

> 📁 Folder: [009-Git_Object_Blobs](009-Git_Object_Blobs/)

### 📝 Notes

- **Blobs** (*binary large objects*) are the object type Git uses to store **the contents of files**.
- Blobs **don't even include the filename** or any other data. They store only the file's contents.
- Two files with identical contents share the **same blob**.

#### Same content = same blob

```text
$ echo "hello" > a.txt
$ echo "hello" > b.txt
$ git hash-object a.txt b.txt
ce013625030ba8dba906f756967f9e9ca394464a
ce013625030ba8dba906f756967f9e9ca394464a       ← identical: stored only ONCE

  a.txt ──┐
          ├──▶  blob ce01362  ("hello\n")
  b.txt ──┘
```

#### So where are the file names?

In **trees** ([Topic 10](#10-deep-dive-into-git-objects-trees)). A blob is pure content; the tree says "the file called `a.txt` uses blob `ce01362`". That's why renaming a file (`git mv a.txt c.txt`) creates a new **tree** but reuses the same **blob**.

> 💡 Every **version** of a file is its own blob. Change one line in a 1,000-line file, and the new version is a new blob. (Packfiles later compress the similar versions efficiently.)

### 🖼️ Screenshots

![Blobs store only file contents](009-Git_Object_Blobs/Resources/001_git_blobs.png)

---

## 10. Deep Dive Into Git Objects: Trees

> 📁 Folder: [010-Git_Object_Trees](010-Git_Object_Trees/)

### 📝 Notes

- **Trees** store **the contents of a directory**. Each tree holds pointers to **blobs** and to **other trees**.
- Each entry in a tree has the **mode** (file permissions), **type** (blob/tree), **SHA-1 hash** and **filename**.

```text
100644 blob 1f7a7a47...   index.html
100644 blob be321a77...   main.js
040000 tree 982871aa...   styles
```

- A project folder maps to a tree, its files to blobs, and its subfolders (e.g. `styles/`) to nested trees.

```bash
git cat-file -p master^{tree}     # Print the tree that the tip of master points to
git cat-file -t <hash>            # Print an object's TYPE: blob / tree / commit / tag
```

#### A folder becomes a tree

```text
  my-site/                          tree c38719da  (root)
  ├── index.html         ──▶        ├── 100644 blob 1f7a7a47   index.html
  ├── main.js            ──▶        ├── 100644 blob be321a77   main.js
  └── styles/            ──▶        └── 040000 tree 982871aa   styles
      ├── app.css        ──▶            ├── 100644 blob 10abb23...  app.css
      └── nav.css        ──▶            └── 100644 blob ffe77263    nav.css
```

#### File modes you'll see

| Mode | Meaning |
|---|---|
| `100644` | Normal file |
| `100755` | Executable file |
| `120000` | Symbolic link |
| `040000` | Directory (a tree) |
| `160000` | Submodule (a link to another repo's commit) |

> 💡 `git ls-tree HEAD` shows the same thing as `git cat-file -p HEAD^{tree}`, and `git ls-tree -r HEAD` lists **every file** in the commit, recursively.

### 🖼️ Screenshots

![Trees store directory contents](010-Git_Object_Trees/Resources/001_git_trees.png)
![A folder maps to a tree of blobs and trees](010-Git_Object_Trees/Resources/002_git_trees.png)
![Tree objects pointing to blobs and a nested tree](010-Git_Object_Trees/Resources/003_git_trees.png)
![Viewing trees: git cat-file -p master^{tree}](010-Git_Object_Trees/Resources/004_git_trees.png)

---

## 11. Deep Dive Into Git Objects: Commits

> 📁 Folder: [011-Git_Objects_Commits](011-Git_Objects_Commits/)

### 📝 Notes

- **Commit objects** combine a **tree** with information about the context that led to it: a reference to the **parent commit(s)**, the **author**, the **committer**, and the **commit message**.
- When you run `git commit`, Git creates a new commit object whose **parent is the current HEAD commit** and whose **tree is the current content of the index** (staging area).
- The first commit has **no parent**.

```bash
git cat-file -t 79dd61fa...     # commit
git cat-file -p 79dd61fa...     # tree <hash>, parent <hash>, author ..., committer ..., message
```

```text
commit fa49b07 ──▶ tree c38719da ──▶ blob 1f7a7a47 (index.html)
                                 ├─▶ blob be321a77 (main.js)
                                 └─▶ tree 982871aa (styles) ──▶ blob 10abb23 (app.css)
                                                            └─▶ blob ffe77263 (nav.css)
```

#### A commit object, printed

```text
$ git cat-file -p HEAD
tree c38719da3b27e1a5f4c2d9e8b7a6f5e4d3c2b1a0                 ← the snapshot (root tree)
parent 79dd61fa4b3c2d1e0f9a8b7c6d5e4f3a2b1c0d9e               ← the previous commit (none for the first commit;
                                                                 TWO "parent" lines for a merge commit)
author Your Name <you@example.com> 1614600000 +0530           ← who wrote the change (+ Unix timestamp, timezone)
committer Your Name <you@example.com> 1614600000 +0530        ← who made this commit object

Add navbar                                                    ← the message
```

| Field | Usually | Different when... |
|---|---|---|
| **author** | You | Never changes when the commit is rewritten (rebased, cherry-picked, amended) |
| **committer** | You | Someone else applied or rebased your commit, so they become the committer |

#### Why changing anything changes the hash

```text
  commit C                     commit B                     commit A
  ┌──────────────┐  parent     ┌──────────────┐  parent     ┌──────────────┐
  │ tree  ...    │ ──────────▶ │ tree  ...    │ ──────────▶ │ tree  ...    │
  │ parent B     │             │ parent A     │             │ (no parent)  │
  │ author/date  │             │ author/date  │             │ author/date  │
  │ message      │             │ message      │             │ message      │
  └──────────────┘             └──────────────┘             └──────────────┘
```

- A commit's hash is computed from **all** of its fields, **including its parent's hash**.
- Change anything (a file → new blob → new tree; a message; a date; a parent) → a **new hash**, and every commit after it gets a new hash too.
- That's why `--amend` ([005](../005-Commits_In_Detail/README.md)), rebase ([015](../015-Rebasing/README.md)) and interactive rebase ([016](../016-Cleaning_Up_History_With_Interactive_Rebase/README.md)) always produce **new** commits, and why history can't be silently tampered with.

### 🖼️ Screenshots

![Commit objects: tree, parent, author, committer, message](011-Git_Objects_Commits/Resources/001_commits.png)
![A new commit's parent is the current HEAD commit](011-Git_Objects_Commits/Resources/002_commits.png)
![Commit → tree → blobs / trees](011-Git_Objects_Commits/Resources/003_commits.png)
![git cat-file -t / -p on a commit hash](011-Git_Objects_Commits/Resources/004_commits.png)

---

## 🧩 Putting It All Together

What actually happens when you run the everyday commands:

```text
 git add index.html
   └─▶ writes a BLOB with the new content of index.html   (.git/objects/..)
   └─▶ records "index.html → that blob" in the INDEX      (.git/index)

 git commit -m "Add navbar"
   └─▶ writes TREE objects for the folders, built from the index
   └─▶ writes a COMMIT object: root tree + parent (= the commit HEAD points to) + author + message
   └─▶ updates .git/refs/heads/master to the new commit's hash

 git switch feature
   └─▶ rewrites .git/HEAD to "ref: refs/heads/feature"
   └─▶ updates your files to match the tree of feature's commit
```

```text
  .git/HEAD ──▶ refs/heads/master ──▶ COMMIT ──▶ TREE ──▶ BLOBs (your files)
                                        │
                                        └──▶ parent COMMIT ──▶ TREE ──▶ BLOBs (previous snapshot)
```

---

## 🧪 Full Hands-On Walkthrough

Make a commit **without `git commit`**, using only the low-level ("plumbing") commands. It shows that a commit is just objects plus a ref:

```bash
mkdir plumbing-lab && cd plumbing-lab && git init
echo "hello" > greeting.txt

blob=$(git hash-object -w greeting.txt)                          # 1. store the content as a BLOB
git update-index --add --cacheinfo 100644 "$blob" greeting.txt   # 2. add it to the INDEX (staging area)
tree=$(git write-tree)                                           # 3. turn the index into a TREE
commit=$(echo "First commit, made by hand" | git commit-tree "$tree")   # 4. create a COMMIT object
git update-ref HEAD "$commit"                                    # 5. point the current branch at it

git log --oneline          # ea22015 First commit, made by hand   (your hash will differ: timestamps)
git status                 # nothing to commit, working tree clean
git cat-file -p HEAD       # tree 57e95297... / author ... / committer ... / message
git cat-file -p "$tree"    # 100644 blob ce01362...  greeting.txt
find .git/objects -type f  # exactly 3 objects: the blob, the tree, the commit
```

Real output from running these steps (Git 2.52):

```text
blob   = ce013625030ba8dba906f756967f9e9ca394464a
tree   = 57e9529754dc514a3ec10db2ff882018fbe1fcbf     ← the same for everyone with the same file
commit = ea22015f7800ba24b6e09c32ef9925dfc20aa84a     ← different for you (author, time)

$ git cat-file -p 57e9529
100644 blob ce013625030ba8dba906f756967f9e9ca394464a    greeting.txt
```

> 💡 On Windows you may see `warning: in the working copy of 'greeting.txt', LF will be replaced by CRLF...`. It's harmless: Git is telling you about line-ending conversion.

---

## 🧾 Quick Reference

| Command | What it does |
|---|---|
| `git config --local <key> <value>` | Set config for this repo only |
| `git config --list --show-origin` | Every setting and where it comes from |
| `cat .git/HEAD` / `git symbolic-ref HEAD` | See where HEAD points |
| `cat .git/refs/heads/<branch>` / `git rev-parse <branch>` | See a branch's tip commit |
| `git show-ref` | List all refs (branches, remotes, tags) |
| `git hash-object <file> [-w]` | Hash (and store) content |
| `echo 'text' \| git hash-object --stdin` | Hash text from standard input |
| `git cat-file -p <hash>` | Pretty-print an object |
| `git cat-file -t <hash>` / `-s <hash>` | Show an object's type / size |
| `git cat-file -p master^{tree}` | Show master's root tree |
| `git ls-tree -r HEAD` | List every file in the current commit |
| `git count-objects -v` | Count loose and packed objects |

---

## ✅ Key Takeaways

1. `.git` holds everything: **config** (settings), **HEAD** (where you are), **refs** (branches and tags), **objects** (all content) and **index** (staging).
2. A **branch is a tiny file** containing a commit hash. **HEAD is a tiny file** naming the current branch (or a hash when detached).
3. Git is a **key-value store**: key = **SHA-1 hash** of `type + size + content`, value = the compressed content.
4. Four object types: **blob** (file content, no name), **tree** (folder listing with names and modes), **commit** (tree + parents + author + message), **annotated tag**.
5. Same content → same hash → stored **once**. Any change → a new hash.
6. A commit's hash includes its parent's hash, so changing history always creates **new commits**.

---

[⬅️ Previous Section](../017-Git_Tags/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../019-Reflog_Retrieving_Lost_Work/README.md)
