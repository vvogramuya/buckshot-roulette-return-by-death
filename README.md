# Return by Death — Buckshot Roulette mod

Plays the **Re:Zero "Return by Death"** sound every time you die in Buckshot Roulette.

*Каждый раз, когда ты умираешь в Buckshot Roulette, играет звук «Return by Death» из Re:Zero. Инструкция на русском ниже.*

## Install

1. Download **`ReZero_ReturnByDeath_Mod.zip`** from [Releases](../../releases/latest).
2. Unzip it anywhere.
3. Run **`install.bat`**. It finds the game through Steam automatically
   (if not, it asks you to drag the folder with `Buckshot Roulette.exe` into the window).
4. Launch the game normally from Steam.

To remove the mod, run **`uninstall.bat`**.

## Settings

Open `rezero_mod\ReZeroMod.gd` in Notepad:

| Setting | Meaning |
|---|---|
| `VOLUME_DB` | Volume: `0` = as is, `-6` quieter, `6` louder |
| `DELAY_AFTER_BLACK` | Seconds after the screen goes black before the sound plays (default `0.5`) |

Run `install.bat` again after editing.

## How it works

No game files are modified. The installer puts an `override.cfg` next to the game exe,
which Godot reads on startup and which adds the mod as an autoload. The mod then replaces
`res://scripts/DeathManager.gd` with a subclass (the same trick Godot Mod Loader uses) that
hooks `Kill("player", ...)` and `MedicineDeath()` and plays the sound when the screen goes black.

## Notes

- Singleplayer only (multiplayer uses a different death script).
- Tested on game version **v2.2.0.6**.
- If you already use another mod that relies on `override.cfg`, it gets replaced
  (the old file is saved as `override.cfg.bak` and restored by `uninstall.bat`).
- The sound file is not stored in this repository. It ships only in the release zip.
  The "Return by Death" sound belongs to the Re:Zero rights holders. This is a fan-made,
  non-commercial mod. To use your own sound, put an mp3 named `return_by_death.mp3` into
  the `rezero_mod` folder.

---

## Установка (RU)

1. Скачай **`ReZero_ReturnByDeath_Mod.zip`** из [Releases](../../releases/latest).
2. Распакуй куда угодно.
3. Запусти **`install.bat`**. Он сам найдёт игру в Steam
   (если не найдёт, попросит перетащить в окно папку с `Buckshot Roulette.exe`).
4. Запускай игру как обычно, через Steam.

Удаление: **`uninstall.bat`**.

Громкость и задержка настраиваются в `rezero_mod\ReZeroMod.gd` (`VOLUME_DB`, `DELAY_AFTER_BLACK`),
после правки снова запусти `install.bat`. Работает только в одиночной игре.
