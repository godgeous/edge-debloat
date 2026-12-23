# Edge Debloat

![Edge Debloat: make Microsoft Edge just a browser](images/banner.png)

Make Microsoft Edge behave like a plain browser: no sign-in prompts, no sync, no shopping pop-ups, no news feed, and less data sent to Microsoft.

**No experience needed.** Follow the steps in order. Everything can be undone.

This is an unofficial project, not made or endorsed by Microsoft. It does **not** change how you sign in to Windows, and it will not turn a Microsoft account into a local account.

---

## Easy way: the menu

1. [Download **edge-debloat-v1.3.zip** from the latest release](https://github.com/godgeous/edge-debloat/releases/latest).
2. Right-click the ZIP, choose **Properties**, tick **Unblock** if you see it, then click **OK**.
3. Right-click it again, choose **Extract All**, then **Extract**.
4. Read [Before you start](#before-you-start) below.
5. Double-click **`Start-Here.bat`**. If Windows shows "Windows protected your PC", click **More info**, then **Run anyway**.
6. Click **Yes**, then type a choice and press Enter. Each choice explains itself and asks before changing anything.

The ZIP also contains **`guide.html`**: double-click it to read this guide in your web browser, even offline.

Choose **1** to clean up Edge, or **6** to undo. Before changing existing Edge settings, the menu saves a copy in a `backups` folder.

### What it looks like

**1. The ZIP in your Downloads folder.** Your icon and "Type" may differ, depending on your unzip program.

![The downloaded file edge-debloat-v1.3.zip](images/screenshot-zip.png)

**2. After Extract All.** Double-click `Start-Here.bat`. Windows may hide the `.bat` ending, so look for the type **Windows Batch File**.

![The extracted folder, with Start-Here.bat at the bottom](images/screenshot-folder.png)

**3. The menu.** Type a choice, such as `1` or `2a`, and press Enter.

![The Edge Debloat menu with its numbered choices](images/screenshot-menu.png)

**4. It asks before changing anything.** Type `y` to go ahead, or just press Enter to go back.

![The confirmation shown after choosing 1](images/screenshot-confirm.png)

The rest of this page shows how to do each step by hand.

---

## Contents

1. [What is in the box](#what-is-in-the-box)
2. [Words you will see](#words-you-will-see)
3. [Before you start](#before-you-start)
4. [Download](#download)
5. [Part 1: change Edge](#part-1-change-edge)
6. [Part 2: block Microsoft addresses (optional)](#part-2-block-microsoft-addresses-optional)
7. [Undo everything](#undo-everything)
8. [If something goes wrong](#if-something-goes-wrong)
9. [Every setting explained](SETTINGS.md)

## What is in the box

**Folder `1. Registry Edits`** (changes Edge only)

| File | What it does | Do you need it? |
|---|---|---|
| `Edge_Debloat.reg` | The main clean-up | Yes |
| `Restore_SignIn_Sync_Drive.reg` | Turns sign-in, sync and Drive back on | Only if you want them |
| `Optional_Strict_SignIn_Block.reg` | Stronger lock: refuses every Microsoft account login in Edge and stops new profiles | Optional |
| `Add_AdBlocker.reg` | Installs the ad blocker, uBlock Origin Lite | Optional |
| `Add_SponsorBlock.reg` | Installs SponsorBlock, which skips sponsor parts in YouTube | Optional |
| `Add_Bitwarden.reg` | Installs the Bitwarden password manager | Optional |
| `Optional_Disable_Security.reg` | Turns off protections | **Not recommended** |
| `Undo_Edge_Debloat.reg` | Removes the settings | To undo |

**Folder `2. Hosts Blocker`** (affects the whole PC)

| File | What it does |
|---|---|
| `categorized_microsoft_hosts.txt` | The list of addresses to block, in groups |
| `install_hosts_entries.bat` | Double-click to start blocking |
| `remove_last_installed_hosts_block.bat` | Double-click to stop blocking |
| `hosts-blocker.ps1` | Does the work for the two files above. You do not need to open it |

The older `edge-debloat.reg` from the original project is also kept in this repository. You do not need it.

## Words you will see

| Word | Meaning |
|---|---|
| Registry | Windows' list of settings |
| `.reg` file | A list of settings that gets added to the registry when you double-click it |
| `.bat` file | A small program that runs when you double-click it |
| `.ps1` file | A PowerShell script. Double-clicking usually does **not** run it |
| Administrator | Permission to change the whole PC. Windows asks you with a Yes/No box |
| Hosts file | A file that tells your PC where internet addresses lead. Pointing one at `0.0.0.0` blocks it |

## Before you start

1. **Save your passwords and bookmarks.** In Edge, export favourites and passwords. Keep the password file private and delete it when you are done.
2. **Back up your Edge profile.** Type `edge://version` in the address bar, find **Profile path**, close Edge and copy that folder somewhere safe. The original project warns that applying its policies may delete your profile.
3. **Make a restore point.** Press Start, type `restore point`, open **Create a restore point**, then click **Create**. If the button is greyed out, click **Configure** and turn protection on first.
4. **Is this a work or school PC?** Ask your IT team first.

After this, Edge says **"Managed by your organization"**. That is normal: it means settings were applied through the registry.

## Download

Get the ZIP from the [latest release](https://github.com/godgeous/edge-debloat/releases/latest), then unblock and extract it as in steps 2 and 3 of [the easy way](#easy-way-the-menu).

Always work in the extracted folder, not inside the ZIP.

**Want to read a file first?** (Good idea.) Right-click it, choose **Show more options**, then **Edit**. It opens in Notepad and nothing runs.

## Part 1: change Edge

1. Close all Edge windows.
2. Open the folder `1. Registry Edits`.
3. Double-click **`Edge_Debloat.reg`**.
4. Windows asks for permission: click **Yes**.
5. A warning about the registry appears: click **Yes**, then **OK**.
6. Open Edge, type `edge://policy` in the address bar and press Enter.
7. Click **Reload policies**. You should see a list of settings.

Some rows may show a warning such as "unknown" or "deprecated", or be ignored. That is expected: some settings are retired or work only on business PCs. [SETTINGS.md](SETTINGS.md) marks which ones.

**Optional extras:** repeat steps 3 to 5 with `Restore_SignIn_Sync_Drive.reg` or any of `Add_AdBlocker.reg`, `Add_SponsorBlock.reg` and `Add_Bitwarden.reg`. Apply them **after** the main file.

### The main changes you will notice

- You cannot sign in to Edge, and sync is off.
- New tabs are blank (on work or school PCs). On home PCs the news feed and links are switched off.
- Shopping, rewards, sidebar, Collections and similar extras are off.
- **Spell checking is off**, and so are search suggestions.
- Read Aloud, live captions and image descriptions are off. If you rely on any of these, do not apply the file without removing those lines.
- Websites are blocked from using your location and sending notifications.

## Part 2: block Microsoft addresses (optional)

Skip this if you are unsure. It affects every program on your PC.

**What is blocked by default:** advertising and tracking, telemetry (usage data), and Microsoft Rewards addresses. Other groups are listed but switched off.

### Turn it on

1. Open the folder `2. Hosts Blocker`.
2. Double-click **`install_hosts_entries.bat`**.
3. If you see **"Windows protected your PC"**, read the file first as described above. If you are happy, click **More info**, then **Run anyway**.
4. Click **Yes** when asked for permission.
5. Wait for `Installed ... entries`, then press any key.

A backup of your hosts file is made next to the original, and running the file again does not create duplicates.

### Turn it off

Double-click **`remove_last_installed_hosts_block.bat`** and follow the same steps.

### Block more, or less

Open `categorized_microsoft_hosts.txt` in Notepad. A line starting with `#` is off.

- To block it, delete the `# ` at the start of the line.
- To allow it, put `# ` back.

Save, then run `install_hosts_entries.bat` again. Change one group at a time: the groups marked **HIGH** risk can stop updates or sign-in.

### Running the PowerShell script yourself

You do not need this; the `.bat` files do it for you. If you prefer:

1. Press Start, type `powershell`, right-click **Windows PowerShell**, choose **Run as administrator**.
2. Type `cd`, a space, then drag the `2. Hosts Blocker` folder into the window and press Enter.
3. To block, paste this and press Enter:

```powershell
powershell -ExecutionPolicy Bypass -File .\hosts-blocker.ps1 -Action Install
```

To unblock:

```powershell
powershell -ExecutionPolicy Bypass -File .\hosts-blocker.ps1 -Action Remove
```

`-ExecutionPolicy Bypass` lets this one run of the script go ahead. It does not change your PC's setting.

## Undo everything

1. In `1. Registry Edits`, double-click **`Undo_Edge_Debloat.reg`** and click **Yes**.
2. If you used Part 2, double-click **`remove_last_installed_hosts_block.bat`**.
3. Restart your PC.

Undo removes the values these files set. It does not bring back a value you had set differently before; use your restore point for that.

## If something goes wrong

| Problem | What to do |
|---|---|
| A website or app stopped working | Run the remove file in Part 2, then try again |
| Extensions will not install | Check that `edge.microsoft.com` is not in your hosts file (the remove file clears blocks this tool added) |
| Nothing changed in Edge | Close every Edge window, open `edge://policy`, click **Reload policies** |
| The window closes or shows an access error | Click **Yes** on the permission box, or run it as administrator |
| Antivirus warns about the hosts file | It is reacting to blocked Microsoft addresses. Remove the block if you are not sure |
| You want spell check back | Open `regedit`, go to `HKEY_LOCAL_MACHINE\Software\Policies\Microsoft\Edge`, delete `SpellcheckEnabled` |

## Stronger lock: block account login in every profile (optional)

The main file already turns off Edge sign-in. This extra file (menu choice **1b**) also:

- refuses any account at the login box, and signs out profiles that are already signed in;
- stops people adding new profiles from the profile menu or Settings;
- stops a profile using a Microsoft account found on the PC to sign in to Microsoft websites.

Apply it after the main file. To reverse it, use choice **3** (turn sign-in back on) or **6** (undo everything).

It only controls Edge. You can still type a password into a website's own login page, and Windows and other Microsoft apps are not affected. I tested that the settings are written and removed on dummy settings, not on a live Edge.

## Does this stop OneDrive?

No. The registry files only set Microsoft Edge policies, and the default blocklist has no OneDrive or Microsoft sign-in addresses. The OneDrive app, File Explorer syncing and your Windows sign-in are left alone. What changes is inside Edge: you cannot sign in to the browser, sync is off and Edge's Drive feature is off. You can still open OneDrive on the web and sign in to the website.

If you turn on more groups in the blocklist yourself, especially the sign-in group, that can affect the whole PC.

## Security note

The main file leaves SmartScreen and password protections alone. `Optional_Disable_Security.reg` turns them off and makes you easier to trick with scam sites and unsafe downloads. Export your saved passwords before using it.

## Contributors

- [@godgeous](https://github.com/godgeous): maintainer of this version
- [@marlock9](https://github.com/marlock9): author of the original edge-debloat

## Credits

- Forked from [marlock9/edge-debloat](https://github.com/marlock9/edge-debloat)
- Hosts list adapted from [this gist by niutech](https://gist.github.com/niutech/1f1c1518ce0eba7e8d429c812d39493d)
- [Microsoft Edge policy list](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies)
