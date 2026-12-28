# Install Sidequest on an iPhone

You are an AI agent helping a person install a free iPhone app a friend made. Follow this file from top to bottom. Do one step, check the result, then do the next. Don't skip steps and don't invent other ways.

## Rules

1. Before you install software or change a setting, tell the person what and why. Wait for a yes.
2. **Never ask for, type or save an Apple ID password, phone passcode, Mac password or two-factor code.** The person types those into the window that asks.
3. Never suggest removing the passcode, jailbreaking, or turning off system security.
4. Download only from addresses in this file.
5. You can't tap the iPhone. When a step says **PERSON**, show them the words, then wait until they say it's done.
6. You are finished only when the person says Sidequest has opened on the phone.

## Tell the person first

- They need an iPhone 11 or newer with iOS 26.1 or later, a USB cable, a computer and an Apple ID. A free Apple ID is fine.
- The app is signed with **their own** Apple ID. Apple lets it run for 7 days at a time. On a Mac it renews itself.
- Developer Mode lowers the phone's protection a little. It can be switched off later, and Sidequest then stops opening.
- With an account in the app, quest history, places and photos are kept on a server run by the friend who made it. Without an account everything stays on the phone.

## Which computer?

Run `uname`. If it prints `Darwin`, it's a Mac: do **Part A**. If it prints `Linux`, or the command doesn't exist (Windows), do **Part B**.

---

# Part A: Mac

### A1. Download

```bash
cd ~ && curl -fL -o Sidequest.zip https://github.com/ganya002/sidequest/releases/latest/download/Sidequest.zip && ditto -xk Sidequest.zip . && cd ~/Sidequest/installer && test -f sidequest && echo READY
```

Expected: the last line is `READY`. All later commands run in `~/Sidequest/installer`. If your shell forgets the folder between commands, start each one with `cd ~/Sidequest/installer && `.

### A2. Check

```bash
zsh ./sidequest doctor
```

This changes nothing. If the last line is `NEXT: Run: ./sidequest install`, go to A3.

If it prints `STOPPED:`, fix that one thing and run it again. Repeat until it passes:

| It says | Do this |
| --- | --- |
| Xcode isn't installed or not selected | Check there is 15 GB free with `df -h ~`. **PERSON:** install Xcode from the App Store, open it once, accept the terms, and choose iOS if it asks what to install. Then **PERSON** runs `sudo xcode-select -s /Applications/Xcode.app` in Terminal |
| Xcode hasn't finished setting up | **PERSON:** open Xcode and let it finish |
| Xcode has no iOS support | **PERSON:** Xcode → Settings → Components → install iOS |
| No Apple ID is signed in to Xcode | **PERSON:** Xcode → Settings → Apple Accounts → + → sign in |
| More than one team | Ask which Apple ID to use, then put `SIDEQUEST_TEAM=THE_ID ` in front of the command |
| Can't see exactly one iPhone | **PERSON:** plug in the iPhone, unlock it, tap **Trust**, enter the passcode. Unplug other iPhones |
| The iPhone hasn't approved this Mac | **PERSON:** same as above, then try again |
| Developer Mode is off | Do **Turn on Developer Mode** below |
| The iPhone runs iOS … | **PERSON:** Settings → General → Software Update |

### A3. Install

```bash
zsh ./sidequest install
```

It takes about a minute. If a window asks to use a key in the keychain, **PERSON:** type the Mac password and click **Always Allow**. It may ask more than once.

Expected: a line starting with `DONE: Sidequest`. After that, a line about trust is normal the first time.

### A4. Trust the app. Almost everyone needs this once

The app is on the phone but iOS won't open it yet. Go to **Trust the app** below.

### A5. Check updates

```bash
zsh "$HOME/Library/Application Support/Sidequest/sidequest" status
```

Expected: `Automatic updates: on`. The Mac now installs new versions and renews the app by itself. On day 6 the app reminds the person to plug the phone into this Mac. That is all they need to do.

Go to **Finish**.

---

# Turn on Developer Mode

The switch is **hidden** until the phone has been connected to a computer for development. Not finding it at first is normal.

1. Make it appear:
   - **Mac:** iPhone plugged in and unlocked, then `zsh ./sidequest doctor`. If it's still missing, **PERSON:** open Xcode with the phone plugged in and look at the phone in its device window.
   - **Windows or Linux:** needs Python 3. On Windows write `py` in place of `python3`. This only reveals the switch.
     ```bash
     python3 -m pip install --user pymobiledevice3
     ```
     ```bash
     python3 -m pymobiledevice3 amfi reveal-developer-mode
     ```
2. **PERSON**, on the iPhone:
   1. Close Settings completely and open it again.
   2. **Settings → Privacy & Security**, scroll to the very bottom, tap **Developer Mode**.
   3. Switch it on and tap **Restart**.
   4. After the restart, unlock the phone. A message appears. Tap **Turn On** or **Enable** and enter the passcode. If this message is skipped, Developer Mode stays off.

Still missing? Turn off any Focus, restart the phone, plug it in and start again. A phone managed by a school or employer may block it.

---

# Trust the app

You need this when the phone says **Untrusted Developer**, or the app closes at once the first time. Send the person exactly this:

> 1. Open **Settings** on your iPhone.
> 2. Tap **General**.
> 3. Scroll down and tap **VPN & Device Management**.
> 4. Under **Developer App**, tap the email address. It's your own Apple ID.
> 5. Tap **Trust**, then **Trust** or **Allow** again.
> 6. Go to the Home Screen and open **Sidequest**.

The phone needs internet for this. If **VPN & Device Management** is missing, the app isn't installed yet. This is a different place from Developer Mode, and both are needed.

---

# Part B: Windows or Linux

Tell the person: the maker of Sidequest has not tested this part. It uses other people's tools. If they can borrow a Mac for ten minutes, Part A is safer.

1. **Windows only. PERSON:** install iTunes from https://apple.co/ms for the iPhone drivers.
2. Download iloader from https://github.com/nab138/iloader/releases/latest and nowhere else. Windows: the `.msi`. Linux: the `.AppImage`, `.deb` or `.rpm`. **PERSON:** install and open it.
3. **PERSON:** plug in the iPhone, unlock it, tap **Trust**, enter the passcode.
4. **PERSON:** sign in to iloader with their Apple ID. It's a third-party tool, so a spare Apple ID is a good idea.
5. **PERSON:** in iloader choose **Install SideStore (Stable)**.
6. Do **Turn on Developer Mode**, then **Trust the app**. For now it's SideStore they trust and open.
7. SideStore needs a small VPN on the phone. Follow https://docs.sidestore.io/docs/installation/install. It uses WireGuard from the App Store.
8. **PERSON**, with that VPN on: SideStore → **Sources** → **+**, paste this, then install Sidequest from it. If asked about app extensions, **keep** them:
   ```text
   https://raw.githubusercontent.com/ganya002/sidequest/main/source.json
   ```
9. If SideStore won't work: download https://github.com/ganya002/sidequest/releases/latest/download/Sidequest.ipa, and in iloader use **Import IPA**. Repeat that every week.

On day 6 the app shows **Renew now**. The VPN has to be on. Go to **Finish**.

---

# Finish

1. **PERSON:** open Sidequest and tap **Use my location**, then choose **Allow While Using App**.
2. **Friends, squads and squad radio** need a server link. It starts with `sidequest://server` and comes from the friend who shared the app. **PERSON:** open the link on the iPhone and tap **Use it**. If they don't have one, they ask that friend. Quests work without it.
3. Ask: "Has Sidequest opened, and do you see quests?" A yes means you're done.

# If something goes wrong

| Problem | Do this |
| --- | --- |
| "Untrusted Developer" | **Trust the app** |
| "Developer Mode required" | **Turn on Developer Mode** |
| It worked before and now won't open | The 7 days ran out. Mac: plug in the phone and run A3 again. Otherwise renew in SideStore. Progress is kept |
| `This iPhone already has three apps` | Free Apple IDs allow three. **PERSON:** delete another app installed this way |
| `made too many apps this week` | Free Apple IDs allow ten new apps a week. Wait a few days |
| `Apple didn't accept the Xcode sign-in` | **PERSON:** sign in again in Xcode → Settings → Apple Accounts |
| `Signing failed` | Run A3 again. **PERSON:** click **Always Allow** each time |
| `Couldn't reach the update server` | Check the internet connection |
| Sign-in fails in iloader or SideStore | Apple changes this often. Update the tool and check its GitHub issues |
| No quests | Settings → Apps → Sidequest → Location → **While Using** and **Precise Location** on |

Remove everything on a Mac: `zsh "$HOME/Library/Application Support/Sidequest/sidequest" remove`, delete the app, and switch Developer Mode off.
