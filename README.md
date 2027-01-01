<img src="docs/icon.png" width="96" alt="">

# SuperDD

A Mac app that sorts your Downloads folder, or any other folder, into the right places: Pictures, Movies, Documents, or your Google Drive or OneDrive. It works when you click, or by itself on a schedule.

**Pay what you want, from €0:** [choose your price and download SuperDD](https://liliancode.fr/superdd) (page in French). The app is the same at any price. You [activate it](#activation) on that site, even at €0.

*[Lire en français](README.fr.md)*

![The list of files about to be sorted, grouped by destination](docs/screenshot.png)

## What it does

- **Shows everything before moving anything.** Files are grouped by destination. Uncheck the ones that should stay.
- **Sorts by rules you can edit.** File type, extension, words in the name, website it came from, age. Rules can move files, trash them, or leave them alone, and can create a subfolder per month or per year.
- **Sends files to your cloud drive.** Google Drive, OneDrive, iCloud Drive, Dropbox and Box are found automatically once their Mac app is installed.
- **Runs by itself if you want.** As files arrive, every few hours, every day or every week. A sort missed during sleep happens when the Mac wakes up.
- **Undoes any sort,** entirely or file by file, even days later.
- **Lives in the menu bar** when its window is closed.

Drop files or a folder on the window to sort them once, without watching the folder.

## Safety

SuperDD moves real files, so it follows strict rules:

- It never overwrites. If the name is taken, the new file gets a number, as in Finder.
- It skips downloads in progress and files modified in the last few seconds.
- Between two disks, the original is removed only once its copy is complete.
- If a drive is disconnected, files stay where they are.
- It never opens subfolders, and refuses system folders.
- It waits 30 seconds after you edit a rule before sorting automatically.

Your files only leave your Mac through your own drive app. There is no account, no analytics and no network code: [activation](#activation) goes through your browser.

## Install

You need macOS 26 or later. SuperDD is not notarized by Apple, which requires a paid developer account. Depending on how you install it, macOS blocks the first launch: see [below](#if-macos-blocks-superdd).

| | First launch |
| --- | --- |
| [Disk image](#disk-image) | Blocked once |
| [Homebrew](#homebrew) | Blocked once |
| [One command](#one-command) | Opens directly, but macOS may warn you when you paste it |

Whichever way you choose, SuperDD is then [activated](#activation) the same way.

### Disk image

Download [**SuperDD.dmg**](https://github.com/liliansev/superdd/releases/latest/download/SuperDD.dmg), open it, and drag SuperDD to Applications.

### Homebrew

```bash
brew tap liliansev/superdd https://github.com/liliansev/superdd
brew install --cask liliansev/superdd/superdd
```

### One command

```bash
curl -fsSL https://raw.githubusercontent.com/liliansev/superdd/main/script/install.sh | bash
```

It downloads the same disk image, checks that it arrived intact, and copies the app to Applications. It is meant for people who already use Terminal: if you rarely open it, macOS may warn you when you paste the command. You can [read the script](script/install.sh) first. Run it again to update.

### If macOS blocks SuperDD

1. Open SuperDD, then click **Done** in the warning, not **Move to Trash**.
2. Go to **System Settings > Privacy & Security** and scroll down to **Security**.
3. Click **Open Anyway** next to SuperDD, and confirm with your password.

macOS then asks for access to your Downloads folder, and to your drive the first time a file goes there. It may ask again after an update.

## Activation

Everything in SuperDD works for 7 days. To keep sorting after that, activate it:

1. Click **Activate SuperDD**. Your browser opens [liliancode.fr](https://liliancode.fr/superdd), in French, and SuperDD shows a field for the key.
2. If you already chose your price there, that is all. Otherwise choose it, €0 included. At €0, there is no account to create and no email to give.
3. SuperDD opens, activated. If the browser does not open it, copy the key from the page and paste it in that field. If you already have a key, click **I Already Have a Key…** in the settings.

A key works on one Mac and never expires. On another Mac, do it again: €0 works there too. The site receives a code computed from the identifier of your Mac, not the identifier itself, and keeps neither the code nor the key. The app checks the key offline.

After 7 days without activation, SuperDD no longer starts a sort. The history, **Put Back** and **Undo** keep working.

## Connect a drive

1. Install [Google Drive](https://www.google.com/drive/download/) or [OneDrive](https://www.microsoft.com/microsoft-365/onedrive/download) and sign in.
2. Open **Cloud Drives** in SuperDD.
3. Click **Send Everything Here…**, or choose the drive in a single rule.

SuperDD writes to the virtual disk these apps create, and they take care of the upload. It never sees your password. Direct access through the Google and Microsoft APIs would work without those apps, but every user would have to authorise SuperDD on their account, and uploads, retries and conflicts would have to be rebuilt.

## Report a problem

[Open an issue](https://github.com/liliansev/superdd/issues) with your macOS and SuperDD versions.

## License

SuperDD 0.2.0 is released under the [MIT license](LICENSE).
