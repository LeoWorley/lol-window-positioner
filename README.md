# LoL Window Positioner (AutoHotkey v2)

Automatically saves and restores the window position and size of **League of Legends**
(client and in-game) on Windows.

This script is designed for games that do **not remember window position** and **block hotkeys while in-game**.
It works by detecting the game window and repositioning it automatically, without modifying any game files.

---

## ✨ Features

- Save and restore window position and size
- Automatic repositioning when the game window appears
- Works even when in-game hotkeys are blocked
- Separate handling for:
  - League of Legends client
  - League of Legends in-game window
- No game file modification (safe to use)
- Lightweight and portable

---

## 🧩 Requirements

- Windows 10 or Windows 11
- **AutoHotkey v2.x**
  - Download: https://www.autohotkey.com/

---

## 🚀 Installation

1. Install **AutoHotkey v2**
2. Download `WindowPositions.ahk` from this repository
3. Right-click the file and select **Run as administrator** (recommended)

### Run on Windows startup (optional)

To start the script automatically when Windows boots:

1. Press `Win + R`
2. Type: shell:startup
3. Copy `WindowPositions.ahk` into that folder

---

## 🎮 Usage

### Global Hotkeys (use outside the game)

| Hotkey | Action |
|------|------|
| `Ctrl + Alt + S` | Save active window position |
| `Ctrl + Alt + R` | Restore active window position |
| `Ctrl + Alt + D` | Delete saved window position |
| `Ctrl + Alt + 9` | Save League of Legends in-game window position |
| `Ctrl + Alt + 0` | Apply League of Legends in-game window position once |

> ⚠️ **Note:**  
> League of Legends blocks hotkeys while in-game.  
> This script works around that limitation by detecting the game window automatically.

---

## 🖥 How It Works

- Window positions are stored locally in `window_positions.ini`
- The script periodically checks for the League of Legends game window
- When detected, the window is automatically moved to the saved position
- The process runs silently in the background

---

## ⚠️ Important Notes

- The game must be running in **Windowed mode** (not Borderless)
- In-game hotkeys may not work due to game input capture
- Running the script as administrator improves compatibility
- The script does **not** interact with game memory or files

---

## 🛠 Configuration

If your League of Legends game executable has a different name, update this
section inside `WindowPositions.ahk`:

```ahk
global LOL_GAME_EXES := ["League of Legends.exe", "LeagueGame.exe"]
