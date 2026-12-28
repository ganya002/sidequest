# Install Sidequest on an iPhone: instructions for an AI agent

Sidequest is a free iPhone app a friend made. It isn't in the App Store, so it is signed with the phone owner's own free Apple ID. Your job is to get it installed, with the owner doing the parts only they should do.

## Rules

1. Tell the owner what you are about to do before you install software or change a setting, and wait for a yes.
2. **Never ask for, type or store the Apple ID password, the phone passcode or a two-factor code.** The owner types those themselves, into Apple's own windows (or iloader's, on Windows and Linux).
3. Never suggest removing the phone's passcode, jailbreaking, or turning off macOS or Windows security.
4. Download only from the addresses in this file. Similar-looking sites exist and some are malicious.
5. Say plainly when something failed. Don't report success until the app has opened on the phone.

## What the owner should know first

- Developer Mode lowers the phone's protection a little. Apple says it should be used by people who understand that. It can be switched off again, and Sidequest then stops opening.
- With a free Apple ID an app runs for 7 days per signature. The helper renews it automatically on a Mac. A free Apple ID allows 3 such apps on a phone.
- With an account, quest history, the places quests were finished at, and proof photos and videos are stored on a server run by the friend who made Sidequest, and backed up on their Mac. Playing without an account keeps everything on the phone.
- The zip holds that server's address (`installer/server.json`). It isn't a password, but it isn't public either. Don't post it.
- Needed: iPhone 11 or newer on iOS 26.1 or later, a USB cable, and a computer.

## Choose the route

- **Mac: route A.** Uses only Apple's tools and updates itself. Tested end to end, on an iPhone that already had Developer Mode on. Installing over Wi-Fi is Apple's own feature but hasn't been tried with Sidequest yet, so do the first install by cable.
- **Windows or Linux: route B.** Uses community tools. It is put together from their documentation and source code and has **not** been tested by the maker of Sidequest. Tell the owner that.
- If there is any Mac they can borrow for ten minutes, prefer route A. Automatic updates then come from that Mac.

---

## Route A: Mac

### A1. Get the installer

If you are reading this inside the unzipped folder a friend sent, use it. It connects the app to their server. The public copy below installs the same app without friends, squads and radio:

```bash
git clone https://github.com/ganya002/sidequest.git && cd sidequest/installer
```

### A2. Check what's missing

```bash
./sidequest doctor
```

It changes nothing. Every stop prints `STOPPED:` with the reason and `NEXT:` with what to do. Fix it, then run it again until every line says `ok`. Usual order:

| Exit code | Meaning | Who does what |
| --- | --- | --- |
| 10 | Xcode missing or not set up | You: check free disk space (allow 15 GB) and that macOS is new enough. Owner: installs Xcode from the App Store, opens it once, accepts Apple's terms |
| 11 | No Apple ID in Xcode | Owner: Xcode, Settings, Apple Accounts, +, signs in |
| 12 | Phone not found or not paired | Owner: cable in, unlock, tap **Trust**, enter passcode |
| 13 | Developer Mode off | See "Turn on Developer Mode" below |
| 15 | iOS too old | Owner: Settings, General, Software Update |

### A3. Install

```bash
./sidequest install
```

- macOS may ask to use a signing key. The owner enters their Mac password and clicks **Always Allow**.
- If it prints a `NEXT:` about trust, the owner opens **Settings, General, VPN & Device Management** on the phone, taps their Apple ID, taps **Trust**, then opens Sidequest.

This also switches on automatic updates and renewals. On day 6 of 7 the app reminds the owner to plug the phone into this Mac. Within a minute of plugging in, the helper copies the app's data to this Mac, renews it, brings any new version, and opens it again. It also tries over the same Wi-Fi every hour from day 5 on. If the app was ever deleted, `install` puts the last saved progress back.

### A4. Confirm

Ask the owner to open Sidequest and tell you what they see. Then run:

```bash
"$HOME/Library/Application Support/Sidequest/sidequest" status
```

It should say `Automatic updates: on`. The downloaded folder can be deleted now.

---

## Turn on Developer Mode

The switch is **hidden until the phone has been paired with a computer for development**. Apple: "Developer Mode only appears in Settings if you initiate pairing or if you previously paired the device to a Mac." So a missing switch is normal, not a fault.

1. Make the switch appear:
   - **Mac:** plug the phone in, unlock it, tap Trust, and run `./sidequest doctor`. That starts the pairing. If the switch still isn't there, open Xcode and look at the phone in its device window (Window menu).
   - **Windows or Linux:** plug the phone in, unlock it, tap Trust, then with Python 3 installed:
     ```bash
     python3 -m pip install --user pymobiledevice3
     ```
     ```bash
     python3 -m pymobiledevice3 amfi reveal-developer-mode
     ```
     This only shows the switch. It doesn't turn it on. On Windows use `py` in place of `python3`.
2. On the phone, close Settings completely and open it again. Go to **Privacy & Security**, scroll to the very bottom, tap **Developer Mode**.
3. Switch it on and tap **Restart**.
4. After the restart, unlock the phone. Tap **Turn On** (or **Enable**) in the message and enter the passcode. Skipping this message leaves it off.

Still missing? Turn off any Focus, restart the phone, plug it in again and repeat step 1. Phones managed by a school or employer may block it.

---

## Route B: Windows or Linux

Tools: [iloader](https://github.com/nab138/iloader/releases) installs apps from a computer. [SideStore](https://docs.sidestore.io) lives on the phone and handles updates.

1. **Windows only:** install iTunes from Apple (https://apple.co/ms). It has the drivers.
2. Install iloader from its GitHub releases page or https://iloader.app. Nowhere else.
3. Plug in the phone, unlock it, tap **Trust**.
4. In iloader the owner signs in with their Apple ID. This is a third-party tool, so mention that they can use a spare Apple ID.
5. Choose **Install SideStore (Stable)**.
6. Turn on Developer Mode as above. On the phone, trust the Apple ID under **Settings, General, VPN & Device Management**.
7. SideStore needs a small on-device VPN to install apps. Its documentation names WireGuard, from the App Store, with SideStore's own configuration file. Follow https://docs.sidestore.io/docs/installation/install, which stays current. The older LocalDevVPN app was not in the App Store on 28 December 2026.
8. With the VPN on, open this link on the phone to add Sidequest's update source:
   `sidestore://source?url=https://raw.githubusercontent.com/ganya002/sidequest/main/source.json`
   Or in SideStore: Sources, +, and paste the `https` part.
9. Install Sidequest from that source. If asked about app extensions, **keep** them. The Dynamic Island is one.
10. For friends, squads and radio, open the link in `installer/server-link.txt` on the phone and tap **Use it**.
11. On day 6 of 7 Sidequest reminds the owner, with a **Renew now** button that opens SideStore. The VPN has to be on. New versions show up in SideStore as updates.

If SideStore won't cooperate, iloader can install the app directly with **Import IPA**, using the file from https://github.com/ganya002/sidequest/releases/latest. Then repeat that every week.

---

## If something goes wrong

- **"Untrusted Developer" or the app won't open:** trust the Apple ID (see A3), and check Developer Mode is still on.
- **It opened before and now it doesn't:** the 7 days ran out. Mac: plug the phone in and run the installed helper with `install`. Windows or Linux: refresh in SideStore.
- **"Three apps" or exit code 16:** free Apple IDs allow 3 apps on a phone and 10 new app names a week.
- **Apple sign-in fails in iloader or SideStore:** Apple changes this often. Update the tool and check its GitHub issues.
- **Mac helper log:** `~/Library/Application Support/Sidequest/update.log`

The installed helper is `"$HOME/Library/Application Support/Sidequest/sidequest"`. To undo everything on a Mac: run it with `remove`, delete the app from the phone, and switch Developer Mode off.
