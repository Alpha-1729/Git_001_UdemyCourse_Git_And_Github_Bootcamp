# 🎒 013 - GitHub Grab Bag: Odds & Ends

[⬅️ Back to Course Home](../README.md)

Repo visibility, adding collaborators, READMEs and Markdown, GitHub Gists, and hosting static websites with GitHub Pages.

> 📄 Offline slides PDF: [012_Git_And_Github_MoreGithub.pdf](../000-Resources/001-Resources/Resources/012_Git_And_Github_MoreGithub.pdf)
>
> 🎯 **By the end of this section you'll be able to:** choose between public and private repos, give teammates push access, write a helpful README in Markdown (including GitHub's extras), share snippets with Gists, and publish a free static website with GitHub Pages.

---

## 📑 Topics

1. [GitHub Repo Visibility: Public Vs. Private](#1-github-repo-visibility-public-vs-private)
2. [Adding GitHub Collaborators](#2-adding-github-collaborators)
3. [What Are READMEs?](#3-what-are-readmes)
4. [A Markdown Crash Course](#4-a-markdown-crash-course)
5. [Creating GitHub Gists](#5-creating-github-gists)
6. [Introducing GitHub Pages](#6-introducing-github-pages)
7. [GitHub Pages Demo](#7-github-pages-demo)

Extras: [🧪 Full Hands-On Walkthrough](#-full-hands-on-walkthrough) · [🧾 Quick Reference](#-quick-reference) · [✅ Key Takeaways](#-key-takeaways)

---

## 1. GitHub Repo Visibility: Public Vs. Private

> 📁 Folder: [001-Github_Repo_Visibility_Public_And_Private](001-Github_Repo_Visibility_Public_And_Private/)

### 📝 Notes

| Public | Private |
|---|---|
| **Anyone on the internet** can see (and clone) the repository | Only you and the people you invite can see it |
| You choose who can commit | You choose who can see and commit |

- Choose the visibility when creating a repo. Change it later under **Settings → General → Danger Zone → Change repository visibility**.

#### Who can do what?

| Action | Public repo | Private repo |
|---|---|---|
| See the code, issues, history | 🌍 Anyone | 🔒 You + invited people |
| Clone / download / fork | 🌍 Anyone | 🔒 Only people with access |
| **Push** commits | ✍️ You + collaborators | ✍️ You + collaborators |
| Change settings, delete the repo | 👑 Owner (and admins) | 👑 Owner (and admins) |

#### Which one should I pick?

| Choose **Public** for... | Choose **Private** for... |
|---|---|
| Open source projects | Client or company work |
| Your portfolio / projects you want employers to see | Unfinished projects you're not ready to show |
| Learning in public (like these notes!) | Anything with personal data or secrets |
| GitHub Pages sites on the free plan | Experiments you just want backed up |

> ⚠️ Before making a private repo **public**, check its **whole history**, not just the latest files. A password or API key committed months ago is still visible in the old commits.

---

## 2. Adding GitHub Collaborators

> 📁 Folder: [002-Adding_Github_Collaborators](002-Adding_Github_Collaborators/)

### 📝 Notes

- By default **only you can push** to your repo. To let teammates push, add them as **collaborators**:
  1. Open the repository.
  2. Go to **Settings**.
  3. Under **Access**, click **Collaborators**.
  4. Click **Add people** and enter their GitHub username or email.
- The invited person must **accept the invitation** before they get access.

#### The invitation flow

```text
  YOU (owner)                          GITHUB                          TEAMMATE
  Settings → Collaborators   ───▶   sends an invite   ───▶   email / notification
  → Add people → "alex-dev"                                         │
                                                                    ▼
                                                             clicks "Accept"
                                                                    │
                                                                    ▼
                                                 can now clone, push and create branches
```

#### What collaborators can do

| On a **personal** repo, a collaborator can... | ...but cannot |
|---|---|
| Push commits and branches | Change the repo's settings |
| Create and merge pull requests | Add or remove other collaborators |
| Manage issues | Delete the repository |

- Repos owned by an **organization** have finer roles: *Read, Triage, Write, Maintain, Admin*.
- Remove a collaborator from the same **Settings → Collaborators** page.

> 💡 For open source, you usually **don't** add strangers as collaborators. They **fork** the repo and send a **pull request** instead ([Section 014](../014-Git_Collaboration_Workflow/README.md)).

### 🖼️ Screenshots

![Settings → Collaborators → Add people](002-Adding_Github_Collaborators/Resources/001_collaborators.png)

---

## 3. What Are READMEs?

> 📁 Folder: [003-What_Are_Readmes](003-What_Are_Readmes/)

### 📝 Notes

- A **README** file communicates important information about a repository:
  - What the project does
  - How to run the project
  - Why it's noteworthy
  - Who maintains the project
- If you put a README in the **root** of your project, **GitHub automatically displays it on the repo's home page**.
- **`README.md`**: READMEs are **Markdown** files with the `.md` extension. Markdown is a convenient syntax for formatted text, and it's easy to pick up.

#### A README template you can copy

````markdown
# Project Name

One sentence that explains what this project does and who it's for.

![Screenshot of the app](docs/screenshot.png)

## Features
- Feature one
- Feature two

## Getting Started

```bash
git clone https://github.com/your-username/project-name.git
cd project-name
npm install
npm start
```

## Usage
Show an example of how to use it.

## Contributing
Pull requests are welcome! Please open an issue first to discuss big changes.

## License
MIT
````

#### Where READMEs show up

| README location | Where GitHub shows it |
|---|---|
| `README.md` in the repo root | The repo's home page (below the file list) |
| `README.md` inside a folder | When someone opens that folder on GitHub (like every section of these notes!) |
| A repo named **exactly like your username** (`your-username/your-username`) | On your **GitHub profile page**: a "profile README" |

> 💡 A good README is often the difference between a project people try and one they skip. Lead with **what it is**, a **screenshot**, and **how to run it**.

### 🖼️ Screenshots

![READMEs: what they contain](003-What_Are_Readmes/Resources/001_readme.png)
![GitHub displays the root README](003-What_Are_Readmes/Resources/002_readme.png)
![README.md is Markdown](003-What_Are_Readmes/Resources/003_readme.png)

---

## 4. A Markdown Crash Course

> 📁 Folder: [004-A_Markdown_Crash_Course](004-A_Markdown_Crash_Course/)

### 📝 Notes

Common Markdown syntax:

````markdown
# Heading 1
## Heading 2
### Heading 3

**bold**   *italic*   ~~strikethrough~~   `inline code`

- unordered item
- another item
  - nested item

1. ordered item
2. another item

[link text](https://example.com)
![image alt text](path/to/image.png)

> blockquote

```js
// fenced code block with syntax highlighting
console.log("Hello");
```

| Column A | Column B |
|----------|----------|
| cell     | cell     |

---   (horizontal rule)
````

#### What it looks like when rendered

| You type | You get |
|---|---|
| `**bold**` | **bold** |
| `*italic*` | *italic* |
| `~~strike~~` | ~~strike~~ |
| `` `code` `` | `code` |
| `[Git docs](https://git-scm.com)` | [Git docs](https://git-scm.com) |
| `> quote` | A gray, indented quote block |
| `- item` | • item |

#### GitHub-Flavored Markdown extras

````markdown
- [x] Task lists with checkboxes
- [ ] (handy in issues and pull requests)

@octocat             ← mentions a user (they get notified)
#42                  ← links to issue / pull request number 42
:tada: :rocket:      ← emoji shortcodes

> [!NOTE]
> Highlighted "alert" boxes: NOTE, TIP, IMPORTANT, WARNING, CAUTION

<details>
<summary>Click to expand</summary>

Hidden content that opens when clicked.

</details>

```diff
- removed line (shown in red)
+ added line (shown in green)
```
````

#### ⚠️ Common Markdown mistakes

- **No blank line** before a list, table or heading: it may not render as one.
- **Line breaks:** a single Enter doesn't start a new line. Leave a **blank line** for a new paragraph (or end the line with two spaces).
- **Spaces in link paths** break links. Use `%20` or avoid spaces in file names.
- **Special characters** like `*` or `_` get turned into formatting. Escape them with a backslash: `\*`.

> 💡 In VS Code, press `Ctrl+Shift+V` (`Cmd+Shift+V` on Mac) to preview a Markdown file as you write it.

### 🔗 References

- Markdown (original syntax by John Gruber): <https://daringfireball.net/projects/markdown/>
- Live Markdown playground: <https://markdown-it.github.io/>
- Extra: GitHub's Markdown guide: <https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax>

---

## 5. Creating GitHub Gists

> 📁 Folder: [005-Creating_Github_Gists](005-Creating_Github_Gists/)

### 📝 Notes

- **GitHub Gists** are a simple way to **share code snippets** and useful fragments with others.
- Gists are much **easier to create**, but have **far fewer features** than a full GitHub repository.
- Create one at **gist.github.com** (or the **+** menu → *New gist*): add a description, a filename with extension, and the content, then choose **Create secret gist** or **Create public gist**.
- Find your gists from your profile menu → **Your gists**.
- Each gist is actually a small Git repo, so it has revisions and can be cloned.

#### Gist vs repository

| | Gist | Repository |
|---|---|---|
| Best for | One or a few files: snippets, configs, notes | Whole projects |
| Folders | ❌ No | ✅ Yes |
| Issues, pull requests, Pages | ❌ No | ✅ Yes |
| History (revisions) | ✅ Yes | ✅ Yes |
| Comments | ✅ Yes | ✅ (on issues / PRs / commits) |

#### Public vs secret gists

| | Public gist | Secret gist |
|---|---|---|
| Listed on your profile & searchable | ✅ Yes | ❌ No |
| Visible to anyone **with the URL** | ✅ Yes | ✅ **Yes!** |

> ⚠️ "Secret" means **unlisted**, not **private**. Anyone with the link can read it, so never put passwords or keys in a gist.

```bash
# A gist is a Git repo: you can clone it, edit it and push changes
git clone https://gist.github.com/<gist-id>.git
```

### 🔗 References

- Create a gist: <https://gist.github.com>
- Discover public gists: <https://gist.github.com/discover>
- Example gist from the lecture: <https://gist.github.com/oanhnn/80a89405ab9023894df7>

### 🖼️ Screenshots

![Create a new gist](005-Creating_Github_Gists/Resources/001_create_new_gist.png)
![GitHub Gists](005-Creating_Github_Gists/Resources/002_gist.png)
![Your gists menu](005-Creating_Github_Gists/Resources/003_gist.png)

---

## 6. Introducing GitHub Pages

> 📁 Folder: [006-Introducing_Github_Pages](006-Introducing_Github_Pages/)

### 📝 Notes

- **GitHub Pages** are public webpages **hosted and published via GitHub**. You create a website just by **pushing your code** to GitHub.
- **Static sites only:** GitHub Pages hosts static webpages. **No server-side code** (Python, Ruby, Node...). Just **HTML/CSS/JS**.

| User Site | Project Sites |
|---|---|
| **One per GitHub account** | **Unlimited**: one per repo |
| Good for a portfolio or personal site | Each repo can have its own hosted website |
| Default URL: `username.github.io` (changeable) | Tell GitHub which branch has the web content |
| | Default URL: `username.github.io/repo-name` |

#### How it works

```text
  your repo                    GitHub Pages                         the world
  index.html  ── git push ──▶  builds & publishes the files  ──▶  https://username.github.io/repo-name/
  style.css                    from the branch/folder you chose
  app.js
```

#### Static vs dynamic: what works on Pages?

| ✅ Works (static: files sent as they are) | ❌ Doesn't work (needs a server) |
|---|---|
| HTML, CSS, JavaScript running in the browser | Node / Express, Python / Django, PHP, Ruby on Rails backends |
| Built React / Vue / Angular apps (the build output) | Your own database (MySQL, MongoDB...) |
| Portfolios, docs, blogs, landing pages, games | Login systems that need a server |
| Calling public APIs from the browser | Code that must keep secrets |

> 💡 Pages is **free** for public repositories. Publishing from private repos requires a paid GitHub plan.

### 🔗 References

- GitHub Pages: <https://pages.github.com/>
- Example project site from the lecture: <https://ovolve.github.io/2048-AI/>

### 🖼️ Screenshots

![gh pages](006-Introducing_Github_Pages/Resources/001_github_pages.png)
![Static sites only](006-Introducing_Github_Pages/Resources/002_github_pages.png)
![User site vs project sites](006-Introducing_Github_Pages/Resources/003_github_pages.png)

---

## 7. GitHub Pages Demo

> 📁 Folder: [007-Github_Pages_Demo](007-Github_Pages_Demo/)

### 📝 Notes

Publishing a project site:

1. Push a repo that contains an **`index.html`** (on `main` or a dedicated branch such as `gh-pages`).
2. On GitHub go to the repo's **Settings → Pages**.
3. Under **Source / Branch**, pick the branch (and folder, e.g. `/root` or `/docs`) with the site.
4. Click **Save**. After a minute the site is live at `https://<username>.github.io/<repo-name>/`.

```bash
git switch -c gh-pages          # Optional: dedicated branch for the website
git push -u origin gh-pages
```

#### The Settings → Pages screen (simplified)

```text
 ┌─ GitHub Pages ───────────────────────────────────────────────────────┐
 │ Build and deployment                                                 │
 │   Source:   [ Deploy from a branch  v ]     (or: GitHub Actions)     │
 │   Branch:   [ main  v ]  [ / (root)  v ]  [ Save ]                   │
 │                              └─ or /docs                             │
 │                                                                      │
 │ ✔ Your site is live at https://username.github.io/repo-name/         │
 └──────────────────────────────────────────────────────────────────────┘
```

#### Which branch / folder?

| Setup | When to use it |
|---|---|
| `main` + `/ (root)` | The whole repo **is** the website |
| `main` + `/docs` | The website lives in a `docs/` folder next to your code |
| `gh-pages` + `/ (root)` | Keep the website on its own branch (the classic approach) |

#### Making a **user site** (`username.github.io`)

```bash
# 1. On GitHub, create a repo named EXACTLY: <username>.github.io
git clone git@github.com:<username>/<username>.github.io.git
cd <username>.github.io
echo "<h1>Hello from GitHub Pages!</h1>" > index.html
git add index.html
git commit -m "Add homepage"
git push
# 2. A minute later: https://<username>.github.io
```

#### ⚠️ Troubleshooting

| Problem | Likely cause |
|---|---|
| 404 page | No `index.html` in the chosen branch/folder, or the file is named `Index.html` (names are case-sensitive) |
| Old version still showing | The build takes a minute or two; hard-refresh the browser (`Ctrl+F5`) |
| CSS / images missing | Paths starting with `/` point to `username.github.io/`, not to `/repo-name/`. Use relative paths like `css/style.css` |
| Changes don't appear | You pushed to a different branch than the one Pages is publishing |

> 💡 Every push to the publishing branch updates the site automatically. You can also add a custom domain under **Settings → Pages → Custom domain**.

---

## 🧪 Full Hands-On Walkthrough

Publish a tiny project site with a proper README:

```bash
mkdir hello-pages && cd hello-pages && git init

cat > index.html <<'EOF'
<!DOCTYPE html>
<html>
  <head><title>Hello Pages</title><link rel="stylesheet" href="style.css"></head>
  <body><h1>Hello from GitHub Pages 👋</h1></body>
</html>
EOF
echo "body { font-family: sans-serif; text-align: center; }" > style.css

cat > README.md <<'EOF'
# Hello Pages
A tiny demo site published with **GitHub Pages**.

- [x] Create the site
- [ ] Add more pages
EOF

git add . && git commit -m "Add demo site and README"

# On github.com: New repository → "hello-pages" → Public → EMPTY → Create
git remote add origin git@github.com:<username>/hello-pages.git
git branch -M main
git push -u origin main

# On github.com: Settings → Pages → Branch: main, / (root) → Save
# Visit: https://<username>.github.io/hello-pages/
```

---

## 🧾 Quick Reference

| Task | Where / How |
|---|---|
| Change visibility | Repo → **Settings → General → Danger Zone → Change repository visibility** |
| Add a collaborator | Repo → **Settings → Collaborators → Add people** (they must accept) |
| Show info on the repo page | Add a `README.md` to the repo root |
| Profile README | Create a repo named exactly like your username, with a `README.md` |
| Preview Markdown in VS Code | `Ctrl+Shift+V` / `Cmd+Shift+V` |
| Share a snippet | <https://gist.github.com> → public or secret (unlisted) gist |
| Clone a gist | `git clone https://gist.github.com/<id>.git` |
| Publish a website | Repo → **Settings → Pages** → choose branch + folder → Save |
| User site | Repo named `<username>.github.io` → `https://<username>.github.io` |
| Project site | Any repo → `https://<username>.github.io/<repo-name>/` |

---

## ✅ Key Takeaways

1. **Public** = anyone can see and clone; **private** = only invited people. Either way, only **you + collaborators** can push.
2. **Collaborators** get push access after they **accept** the invite. Outsiders contribute through forks + pull requests.
3. A **README.md** in the root is your project's front page. Say what it is, show it, and explain how to run it.
4. **Markdown** is simple: `#` headings, `**bold**`, `- lists`, `[links](url)`, fenced code blocks, plus GitHub extras like task lists and alerts.
5. **Gists** are quick snippet repos. "Secret" gists are **unlisted**, not private.
6. **GitHub Pages** hosts **static** sites for free: push an `index.html`, pick the branch in Settings → Pages, done.

---

[⬅️ Previous Section](../012-Fetching_And_Pulling/README.md) | [🏠 Course Home](../README.md) | [Next Section ➡️](../014-Git_Collaboration_Workflow/README.md)
