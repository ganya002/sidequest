<p align="center"><img src="banner.png" alt="Sidequest. There's a quest around the corner"></p>

<p align="center">
  <a href="https://github.com/ganya002/sidequest/releases/latest/download/Sidequest.zip"><b>Download the zip</b></a> &nbsp;·&nbsp;
  <a href="Sidequest%20guide.pdf"><b>Guide as PDF</b></a> &nbsp;·&nbsp;
  <a href="AGENTS.md"><b>Instructions for AI agents</b></a>
</p>

Sidequest turns real places near you into short, odd, free quests. Follow the arrow, do something strange, punch your card. Bring a squad and talk over the radio.

It isn't in the App Store, so you install it with your own free Apple ID. The zip always holds the newest version.

## The easy way: let an AI do it

Open an AI agent that can run commands on your computer, such as Claude Code, OpenCode or Codex, and paste this:

```text
Install Sidequest on my iPhone. Read https://raw.githubusercontent.com/ganya002/sidequest/main/AGENTS.md and follow it one step at a time. Ask me before you install anything, and let me type every password myself.
```

## By hand, on a Mac

**You need** an iPhone 11 or newer with iOS 26.1 or later, a USB cable, and [Xcode](https://apps.apple.com/app/xcode/id497799835) from the App Store.

**1. Get ready.** Open Xcode once. Go to Settings → Apple Accounts and sign in. Plug in your iPhone, unlock it and tap **Trust**.

**2. Download and check.** Paste this in Terminal. It tells you if anything is missing.

```bash
cd ~ && curl -fL -o Sidequest.zip https://github.com/ganya002/sidequest/releases/latest/download/Sidequest.zip && ditto -xk Sidequest.zip . && cd ~/Sidequest/installer && zsh ./sidequest doctor
```

**3. Turn on Developer Mode** if it asks. On the iPhone: Settings → Privacy & Security → all the way down → **Developer Mode** → on → **Restart**. Afterwards, unlock and tap **Turn On**.

**4. Install.**

```bash
cd ~/Sidequest/installer && zsh ./sidequest install
```

> [!IMPORTANT]
> **5. Trust the app, or it won't open.** On the iPhone: Settings → **General** → **VPN & Device Management** → tap your own email → **Trust**. You do this once.

**6. Join your friends.** Open the server link your friend sent you on the iPhone and tap **Use it**. That switches on squads and squad radio.

## Windows or Linux

This works through SideStore and hasn't been tested by us. Follow [Part B](AGENTS.md#part-b-windows-or-linux). A borrowed Mac is easier.

## Good to know

| | |
| --- | --- |
| **Updates** | On a Mac they install by themselves. In SideStore they show up as updates |
| **Every 7 days** | Apple wants the app renewed. On day 6 it reminds you. Plug the phone into your Mac and it's done |
| **Your progress** | Stays when the app updates or renews. With an account it's on the server too |
| **Your password** | Only ever typed into Apple's own windows on a Mac. This project never asks for it |

<details>
<summary><b>It won't open</b></summary>

- **"Untrusted Developer":** step 5.
- **"Developer Mode required":** step 3. If the switch is missing, plug the phone in and run step 2 again.
- **It worked last week:** the 7 days ran out. Plug the phone into your Mac and run step 4.

More fixes are in [AGENTS.md](AGENTS.md#if-something-goes-wrong).
</details>
