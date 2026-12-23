<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/blink-logo-white.svg">
  <img src="assets/blink-logo.svg" alt="Blink" width="120">
</picture>

# Blink

**AI for everyone, on your own Mac.**

Private. No account. No subscription. Works without the internet.

[Install](#install) · [Our goal](#our-goal) · [Features](#features) · [The model](#the-model) · [Privacy](#privacy) · [Questions](#questions)

</div>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/page-dark.png">
  <img src="assets/page.png" alt="Blink builds a web page and shows it beside the chat">
</picture>

## Install

Open Terminal, paste this line and press Enter:

```bash
curl -fsSL https://raw.githubusercontent.com/blink-harness/blink/main/install.sh | bash
```

It downloads the app, its engine and its model (about 2 GB), puts Blink on your Desktop and opens it. It asks for no password and needs no other software.

| You need | |
|---|---|
| **Mac** | An Apple chip (M1 or newer) is best. Intel Macs work, but slowly |
| **macOS** | 13.3 or newer |
| **Memory** | 8 GB or more |
| **Free space** | 5 GB |

## Our goal

**Good AI should belong to everyone.** Not only to people who can pay every month, have a fast connection, or are willing to send their private thoughts to someone else's computer.

So we are working to build the **smallest, fastest and smartest AI models for all**:

- **Smallest**, so that they fit on the computer you already have.
- **Fastest**, so that an answer starts right away, with no server in between.
- **Smartest**, so that a small model can do real work: write, code, search, build and plan.

A small model alone is not enough. That is why Blink is two things made for each other: a compact model, and an app around it that gives it tools, checks its work and helps it fix mistakes. We are at the beginning, and every version should move all three forward.

## Features

### Chat
- **Think when it matters.** Quick answers for simple questions, and longer thinking for hard ones with models that support it.
- **Arabic and English**, with a full right-to-left interface. Replies follow the language you write in.
- **Voice.** Speak to Blink, and let it read answers aloud with the voices on your Mac.
- **Memory.** Say "remember that…" and Blink keeps it for later chats. You can edit or delete everything it knows.
- **Earlier chats.** Ask "what did we say about…" and Blink searches your past chats.
- **Private chats** that are deleted when you leave them.
- **Edit and branch.** Change a message to get a new version; the old one stays.

### Build
- **Websites.** Describe a page and watch it appear beside the chat, in one of four clean designs: Pure, Onyx, Mono and Sand. Point at any part to change it, or edit the code yourself.
- **Small apps, charts, drawings and diagrams**, kept in your Library with all their versions.
- **Preview** at phone, tablet and computer size, with a button that asks Blink to fix a page that has an error.

### Work with your files
- **Documents.** Add PDF, Word and text files and ask about them. Answers name the file and page they came from.
- **Folders.** Choose a folder and Blink can read, change and run things in it. It shows you each change and command first, and file changes can be undone.
- **Plan first.** Blink looks around and writes a plan, and changes nothing until you say so.
- **Self-checking.** After file work, Blink compares the result with your request and repairs what it finds broken.
- **Terminal** under the chat, with Blink there to explain and fix failed commands.

### Go further
- **Web search and reading**, with links to the sources.
- **Its own browser.** Blink can open sites, click and fill in forms while you watch. It is separate from yours, and Blink never types your passwords or card numbers.
- **Its own computer.** A small Linux machine inside your Mac, where Blink can run code and make files without touching yours. It is an optional download for Macs with an Apple chip.

### Let it run by itself
- **Scheduled tasks.** "Every morning at 8:30, sum up the files in my reports folder."
- **Agents.** Describe a job in plain words and Blink builds it as steps on a canvas: search, read, think, write a file, tell you. Change any step by hand.
- **Recipes.** Save requests you use often, with blanks to fill in.

Tasks and agents run while Blink is open.

### Make it yours
- **Skills and assistants.** A library of 504 free, open source skills and 482 assistants, added with one click. You can also write your own.
- **Your own models.** Put any GGUF model file in Blink's models folder and pick it from the menu.
- **Abliteration.** Blink can test whether a model refuses requests and make a small add-on that changes this. The original model stays as it was.
- **Search by meaning.** An optional download that finds passages saying the same thing in other words, or in another language.
- **Pictures and scans**, with models that can see. The Blink 1.1 model in this install reads text only.
- **Connections.** Use tools from other programs through MCP, and let other apps on your Mac use Blink's model through a local API in the OpenAI format.
- **Check-up.** Seven small jobs with known answers show how well a model works on your Mac.

### Stays up to date
Blink looks for a new version when it starts, downloads it in the background and uses it the next time you open it. New models are large, so it asks you first.

## The model

| | |
|---|---|
| **Name** | Blink 1.1 |
| **Size** | 4 billion parameters, a 1.9 GB file |
| **Speed** | About 25 tokens a second on a MacBook Air (M4, 16 GB) |
| **Based on** | [Qwen3.5-4B](https://huggingface.co/Qwen/Qwen3.5-4B) by the Qwen team, Apache 2.0 |
| **Runs with** | [llama.cpp](https://github.com/ggml-org/llama.cpp), on your Mac's own graphics chip |

Small models make mistakes. Check anything important, such as health, legal or money questions.

## Privacy

- **The AI runs on your Mac.** Your chats and files are not sent to us or to anyone else.
- **No account, no tracking.**
- **You can see every request.** Blink goes online only for things like web searches, pages, downloads and updates, and lists its requests in Settings → Privacy.
- **Updates can be turned off.** Make an empty file named `no-updates` in `~/Blink/Blink Files`.

## Questions

<details>
<summary><b>Does it really work offline?</b></summary>
<br>
Yes. After the install you can turn Wi-Fi off and keep chatting. Web search, the browser and downloads need the internet.
</details>

<details>
<summary><b>Where is everything kept?</b></summary>
<br>
In the <code>Blink</code> folder in your home folder: the app, the model, your chats and settings. The icon on the Desktop points to it.
</details>

<details>
<summary><b>Something is broken. How do I repair it?</b></summary>
<br>
Quit Blink and paste the install line again. Your chats and settings stay.
</details>

<details>
<summary><b>How do I remove Blink?</b></summary>
<br>
Quit Blink, then move the <code>Blink</code> folder in your home folder and the Desktop icon to the Trash. This also removes your chats.
</details>

## Thanks

Blink stands on the work of Qwen, llama.cpp, Cosmopolitan and redbean, smolvm, and many other open source projects. See [LICENSES.txt](LICENSES.txt).

<div align="center"><br><b>Made for everyone.</b></div>
