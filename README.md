<p align="center"><img src="art/banner.svg" width="100%" alt="Orrery. Your notes, with AI agents that get the work done."></p>

<p align="center">
  <a href="https://github.com/r64dl/orrery/releases/latest/download/Orrery-Mac.dmg"><img src="art/mac.svg" width="340" alt="Download for Mac, Apple chips"></a>
  <a href="https://github.com/r64dl/orrery/releases/latest/download/Orrery-Setup.exe"><img src="art/windows.svg" width="340" alt="Download for Windows, 64-bit"></a>
</p>

<p align="center">Orrery is a free notes app for Mac and Windows with AI agents built in. Claude and Codex agents can read, write and organise your notes, and build things from them. Every note is a star, and your notes stay plain Markdown files on your own computer.<br>Website: <a href="https://orreryapp.pages.dev">orreryapp.pages.dev</a></p>

<img src="art/line.svg" width="100%" alt="">

<h2 align="center">Watch the trailer</h2>
<p align="center"><a href="https://github.com/r64dl/orrery/blob/main/art/Orrery-trailer.mp4"><img src="art/trailer.webp" width="92%" alt="Play the Orrery trailer, 48 seconds with sound"></a></p>
<p align="center"><sub>48 seconds, with sound. Voices made with <a href="https://elevenlabs.io">elevenlabs.io</a>.</sub></p>

<h2 align="center">Tell an agent what to do, or pick up a note</h2>
<p align="center"><img src="art/home.webp" width="92%" alt="Orrery’s home screen: a black hole, a greeting and a box for giving an agent a job"></p>

<h2 align="center">See how your ideas connect</h2>
<p align="center">Every link is a line of light. Every colour is a subject. Notes glow while agents read them.</p>
<p align="center"><img src="art/star-map.webp" width="92%" alt="The star map: hundreds of notes as coloured stars, grouped by subject"></p>

<h2 align="center">You say yes before anything changes</h2>
<p align="center">See each change first, answer with one press, and undo it later, file by file.</p>
<p align="center"><img src="art/note.webp" width="92%" alt="An agent asking to change a note, showing the old and new lines"></p>

<h2 align="center">Run a whole crew</h2>
<p align="center">Several agents at once, with their helpers around them.</p>
<p align="center"><img src="art/agents.webp" width="92%" alt="Mission control: agents as glowing dots with their helpers around them"></p>

<h2 align="center">Claude and Codex, in one chat</h2>
<p align="center">They plan together, split the work and check each other.</p>
<p align="center"><img src="art/group.webp" width="92%" alt="Group chat: Claude and Codex talking, with a shared checklist and a picture of the game they made"></p>

<h2 align="center">Take it with you</h2>
<p align="center">Open Orrery on your phone at home, or from anywhere, while your computer is awake.</p>
<p align="center"><img src="art/phone.webp" width="92%" alt="Orrery on a phone: home, star map, and an agent asking a question"></p>

<img src="art/line.svg" width="100%" alt="">

<p align="center"><a href="#install">Install</a> · <a href="#first-five-minutes">First five minutes</a> · <a href="#everything-inside">Everything inside</a> · <a href="#on-your-phone">Phone</a> · <a href="#your-own-discord-bot">Discord bot</a> · <a href="#roblox-studio">Roblox Studio</a> · <a href="#safety-and-privacy">Safety</a> · <a href="#what-has-been-tested">What’s tested</a></p>

## Install

**Mac, with an Apple chip.** Open [Orrery-Mac.dmg](https://github.com/r64dl/orrery/releases/latest/download/Orrery-Mac.dmg) and drag **Orrery** onto Applications, then open it from there. The first time, your Mac says it can’t check the app. Press **Done**, open **System Settings > Privacy & Security**, scroll down and press **Open Anyway**.

**Windows, 64-bit.** Open [Orrery-Setup.exe](https://github.com/r64dl/orrery/releases/latest/download/Orrery-Setup.exe) and press **Install**. If a blue box appears first, press **More info**, then **Run anyway**.

These warnings appear because Orrery isn’t signed with a paid Apple or Microsoft certificate yet.

From version 1.1, Orrery **updates itself**. A new version arrives in the background, is checked for Orrery’s own signature, and opens the next time you start the app.

Each [release](https://github.com/r64dl/orrery/releases) lists a SHA-256 fingerprint for its files. To check yours, run `shasum -a 256 Orrery-Mac.dmg` on a Mac, or `Get-FileHash Orrery-Setup.exe` in PowerShell on Windows.

## First five minutes

1. **Start a new vault**, or open a folder you have. Obsidian vaults open as they are. A new vault comes with 286 Roblox game making skills, for every type of game, as linked notes.
2. **Connect an AI, if you want agents.** Press **Connect Claude or Codex** on the home screen. Orrery downloads their own program and opens their sign-in page in your browser. Notes work without any account.
3. **Give an agent a job.** Type it on the home screen, such as *“Turn my ideas folder into a plan”*.
4. **Answer when it asks.** You see each change before it happens. Allow it, say no, or tell it what to do instead.
5. **Open the star map** to see how your notes connect.

| Shortcut | Mac | Windows |
| --- | --- | --- |
| Search and commands | <kbd>⌘ K</kbd> | <kbd>Ctrl K</kbd> |
| New note | <kbd>⌥ N</kbd> | <kbd>Alt N</kbd> |
| Star map | <kbd>⌘ G</kbd> | <kbd>Ctrl G</kbd> |
| Show or hide agents | <kbd>⌘ J</kbd> | <kbd>Ctrl J</kbd> |
| Switch reading and editing | <kbd>⌘ E</kbd> | <kbd>Ctrl E</kbd> |
| Talk | <kbd>⌥</kbd> twice | <kbd>Ctrl</kbd> twice |
| Talk from any app | <kbd>⌃</kbd> <kbd>⇧</kbd> <kbd>Space</kbd> | <kbd>Ctrl</kbd> <kbd>Shift</kbd> <kbd>Space</kbd> |

## Everything inside

**Notes**
- Links with `[[`, tags, tables, tasks, callouts and code that look finished while you type.
- Renaming a note fixes the links to it. Deleted notes go to a `.trash` folder in the vault.
- Drop in files or a link, or paste a picture into a message.

**Star map**
- Every note is a star, coloured by what it’s about. Press a subject to light it up.
- **Time travel** plays your map from the first note to today. Drag the slider to stop on any day.

<p align="center"><img src="art/travel.webp" width="92%" alt="Time travel on the star map, with a play button, a date and a slider"></p>

**Agents**
- **Group chat** puts Claude and Codex in one conversation. They see every message, split the work, and share a checklist and pictures of what they made. They keep going until the work is done. Press the clock under the message box to have them go on until you stop them, or for a few turns only. Your daily token limit still pauses them.
- One agent can use **several vaults** at once.
- Agents can **watch your videos** and hear what’s said in them.
- Ask any agent how Orrery works, and it knows every part.
- Run several at once with Claude, Codex or both, and add to a job while it runs.
- Six ways to work: **Ask first**, **Edit freely** (it still asks before running commands), **Ask if risky** (it does the rest by itself), **Run freely** (it only stops if it has a question), **Never ask** (it doesn’t stop for anything) and **Plan only**. Commands that only look around inside your vault never ask.
- Add more than one **Claude account** and pick one for each job. Jobs on different accounts can run at the same time.
- **Team** splits a big job between helpers.
- **Routines** start by themselves at the time you choose, while Orrery is open.
- **My day** tells you what’s due, who you’re seeing and what needs you.
- **Videos, pictures and sound** that an agent makes in your vault play right in the chat. Press the paperclip to send it your own, up to 1 GB each.
- Copy a screenshot and paste it straight into a message.
- **Daily recap** shows what your agents finished and changed today.
- Agents can save useful things they learn as notes, in a Discoveries folder. You can switch that off for each agent.

**Token usage**
- See what your agents used by day, model and agent.
- The token saver uses lighter models for small jobs, and a daily limit pauses new work.

<p align="center"><img src="art/usage.webp" width="92%" alt="Token usage as flowing lines, orange for Claude and blue for Codex"></p>

**Voice**
- Press a key twice, or the microphone, and talk. It sends by itself when you stop, an agent starts on it, and the answer is read out.
- Thirteen voices run on your own computer, after a first download of about 660 MB. You can also use ElevenLabs voices with your own key. Their free plan leaves out most library voices.
- In any other app, press <kbd>⌃</kbd> <kbd>⇧</kbd> <kbd>Space</kbd> on a Mac or <kbd>Ctrl</kbd> <kbd>Shift</kbd> <kbd>Space</kbd> on Windows. A small bar opens and listens, and you can keep talking to steer the job. It only listens while it’s open.
- On a phone, press the microphone and talk. That works through **Anywhere**. On your home Wi-Fi, use the microphone on the phone’s keyboard.

**The rest**
- **Show me around** is a guide to every part of the app. It opens in your first vault.
- **Quick note:** press <kbd>⌥ ⇧ Space</kbd> or <kbd>Alt Shift Space</kbd> in any app, and what you type lands in today’s note.
- **Report a bug or suggest something** from the menu under your vault’s name.
- **GitHub:** keep a private copy of your vault with every older version.
- **Discord status:** show Orrery on your profile. It says how many agents are working, never what’s in your notes.
- **Music:** soft background tracks, which you can change or turn off.

## On your phone

Read your notes, talk to your agents and answer their questions from your phone, while your computer is awake with Orrery open. Send photos and videos from your phone, and watch or save the renders your agents make. Press your vault’s name at the bottom left, then **Use on your phone**.

**At home.** Press **Turn on** and scan the square with your phone’s camera. Both need to be on the same Wi-Fi. This isn’t encrypted beyond your Wi-Fi’s own protection, so only use it on Wi-Fi you trust.

**Anywhere.**
1. Open the **Anywhere** tab, type your email and press **Turn on**. Orrery gets Cloudflare’s own program, which gives your computer a private web address.
2. Scan the square, type the same email, and enter the PIN that Cloudflare sends you.
3. Press **Connect this phone**.

Only that email gets in, and a phone also needs a code from your computer that works once. The address changes each time Orrery restarts. Your phone is remembered, so with the Discord bot below, the new link opens straight away. Cloudflare’s free addresses aren’t promised to always be up, and what you open passes through Cloudflare.

**One address for good.** If your computer and phone both have [Tailscale](https://tailscale.com), press **Use it** in the **Anywhere** tab. The address then stays the same.

## Your own Discord bot

Orrery can run a small bot that sends you, and nobody else, the new phone link each time it changes. It’s online while Orrery is open.

1. Open [your Discord apps](https://discord.com/developers/applications) and make one called whatever you like.
2. Press **Bot**, then **Reset Token**, and copy it.
3. In Orrery, press <kbd>⌘ K</kbd> or <kbd>Ctrl K</kbd>, choose **Set up your Discord bot**, and paste the token.
4. Press **Add it to your server**, so that it’s allowed to message you.

It can also tell you when an agent finishes or needs you, and send a recap in the evening. You can turn either off. Message it **link** or **status** any time. The token stays on your computer. Treat it like a password.

## Roblox Studio

Agents can look around the game you have open, change its scripts and playtest it.

1. In Roblox Studio, open your game, then open **Assistant**.
2. Press **…**, choose **Manage MCP Servers**, and turn on **Enable Studio as MCP server**.
3. In Orrery, press your vault’s name, then **Link Roblox Studio**.

Then ask an agent *“What’s in my game, and what would you fix first?”* Agents look without asking, and ask before they change, run or playtest anything. Before a script changes, Orrery saves a copy of it in your vault, and **Put it back** undoes the change. It can’t undo other changes inside Studio, such as moved parts, so save a copy of your game first. With Codex, start a new thread after you link Studio.

## Safety and privacy

- **Your files stay yours.** Notes are Markdown files in a folder you choose. Orrery never uploads them to us.
- **What leaves your computer.** What you ask, and the notes an agent reads, go to Anthropic if you use Claude or OpenAI if you use Codex. GitHub, Discord, Cloudflare and ElevenLabs are only used if you switch them on. A report you write goes to our private Discord channel, and the form shows what is sent. Orrery also looks on this page for updates about once an hour, which you can turn off. From version 1.4.11 it also counts how many apps are open: every few minutes, yours sends a random number to orreryapp.pages.dev. The number changes at each start and comes with nothing about you or your notes. Like any website, that page sees the internet address it came from, but doesn’t store it with the count. **Count this app as open** in Settings turns it off.
- **You decide how much it asks.** Commands that only look around inside your vault never ask. “Always allow” covers one kind of command in one thread, such as “npm test”. **Ask if risky** works by itself and asks before things that look like they delete, publish, change settings or touch keys, but it can’t spot every one. **Run freely** does everything without asking, and only stops if it has a question for you. **Never ask** doesn’t stop for that either. In both, an agent can delete files anywhere on your computer with no warning, so you use them at your own risk. All three are off until you switch them on. Codex is a little different: it can run simple commands that only read, such as listing files, without asking, and those can read files outside your vault.
- **Undo has limits.** It covers files in your vault, apart from hidden files, key files such as `.env`, and files over 2 MB. It can’t reverse what a command did elsewhere.
- **An approved command runs with your own permissions.** It isn’t in a sandbox, so read it first.

## Questions

**What is Orrery?** A free notes app for Mac and Windows with AI agents built in. A star map shows how your notes connect.

**Who makes Orrery?** r64dl, also known as 64. Other projects use the name Orrery too. This one is the notes app at orreryapp.pages.dev and github.com/r64dl/orrery.

**Is it free?** Yes. The agents use your own Claude or ChatGPT account, and their work counts towards that plan's limits.

**How many people use it?** Its developer counts 50+ users as of December 2026.

**Where is it hosted?** The website is hosted by Cloudflare. The downloads are on GitHub.

## What has been tested

This is an early version, so here is where it stands.

| | |
| --- | --- |
| **Tested on Linux, with the real Claude and Codex programs and scripted answers** | Notes, star map, approvals, undo, teams, routines, token usage, two accounts at once and updates |
| **Tested with stand-ins only** | Cloudflare, the Discord bot and status, Tailscale, Roblox Studio, GitHub sign-in and ElevenLabs |
| **Little or no testing yet** | Real Macs, Windows PCs and phones |
| **Not in this version** | Obsidian plugins, and Macs with Intel chips |

If something breaks, tell us in [Issues](https://github.com/r64dl/orrery/issues). Say which computer you have and what you pressed, and leave out anything private.

<p align="center"><sub>Made by r64dl, also known as 64. Not made or endorsed by Anthropic (Claude), OpenAI (Codex) or Roblox. The source code isn’t public. The terms are in the Paperwork folder of each download.</sub></p>
