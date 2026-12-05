# Better Russian for Project Azoth

A community localization add-on for Project Azoth on **New World 1.400**. It builds on Azoth’s Russian translation and keeps searchable game names in English while keeping the surrounding text in Russian. Players can read a quest or tooltip in Russian and find the same item, perk, or location in English-language guides and discussions.

[Download the latest release](https://github.com/ColdVision/project-azoth-better-russian/releases/latest)

[Инструкция по установке на русском](#установка-на-русском)

## What changes

| English names | Russian text |
| --- | --- |
| Items, weapons, abilities, perks, and rarities | Tooltips, effect descriptions, and item stats |
| Regions, settlements, points of interest, and gatherable resources | Map instructions and hints |
| Enemies and quest titles | Quest objectives, dialogue, and subtitles |

- Matching English names are also used inside Russian objectives, dialogue, and hints where a match could be verified.
- Weapon mastery notifications use the same weapon names as the mastery screen. For example, `Владение Great Axe` and `Владение War Hammer`.
- Shorter item stat labels fit more comfortably in tooltips. Selected settings labels and descriptions are easier to scan.

## Install

**Requirements:** a working Project Azoth client on New World 1.400 with **Russian** available as a text language. Prepare the game through Azoth Launcher first. [Azoth Launcher downloads](https://github.com/KyzaBOY/azoth-launcher-releases/releases)

1. Download the ZIP from [GitHub Releases](https://github.com/ColdVision/project-azoth-better-russian/releases/latest).
2. Fully exit New World and extract `zzz_azoth_mixed_localization.pak` from the ZIP.
3. Copy that PAK into the `assets` folder of the game client Azoth Launcher starts. For example, if your client folder is `AzothClient`, use `AzothClient\assets`. If you already have a PAK with that name, back up the old copy outside `assets` before replacing it.
4. Start the game through Azoth Launcher. In **Settings → Game → Text Language**, choose **Russian**.
5. Open a weapon tooltip or the quest journal. For example, **Double-Bladed Axe** should have an English name and rarity with a Russian description.

## Remove or roll back

Exit New World and move `zzz_azoth_mixed_localization.pak` out of `assets`. Restore your backup if you want to return to an earlier version of this add-on.

## Установка на русском

**Что понадобится.** Установленный через Azoth Launcher клиент Project Azoth на базе New World 1.400. В настройках игры должен быть доступен русский язык текста.

1. Скачайте ZIP-архив в разделе [Релизы GitHub](https://github.com/ColdVision/project-azoth-better-russian/releases/latest).
2. Полностью закройте игру и извлеките из архива файл `zzz_azoth_mixed_localization.pak`.
3. Скопируйте его в папку `assets` игрового клиента, который запускает Azoth Launcher. Например, `AzothClient\assets`. Если там уже есть одноимённый файл, сохраните его копию за пределами папки `assets` перед заменой.
4. Запустите игру через Azoth Launcher и выберите русский язык в меню **Настройки → Игра → Язык текста**.
5. Откройте карточку оружия или журнал заданий. Например, в карточке **Double-Bladed Axe** название и редкость должны быть на английском, а описание — на русском.

**Как удалить перевод.** Закройте игру и переместите `zzz_azoth_mixed_localization.pak` из папки `assets`. Если вы сохранили предыдущую версию, верните её в эту папку.

Изменения шрифтов в v1.0.0 не входят. Архив содержит пакет локализации и инструкцию.

## Compatibility and feedback

The release contains a text-only PAK built for Azoth’s New World 1.400 client. Font changes are separate from this release. After a client update, confirm that this version still matches your installation.

When reporting a translation issue, include a screenshot, the client version, and where the text appears. For server or launcher help, use the Project Azoth community.

Thanks to the Project Azoth team and the contributors to its Russian localization. [Project Azoth Discord](https://discord.gg/projectazoth) · [Azoth Launcher repository](https://github.com/KyzaBOY/azoth-launcher-releases)
