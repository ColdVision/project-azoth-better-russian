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

- The font patch applies Nimbus Sans to Cyrillic UI text and preserves the original Latin glyphs. Serif headings continue to use Azoth’s Pica font.

## Install

**Requirements:** a working Project Azoth client on New World 1.400 with **Russian** available as a text language. Prepare the game through Azoth Launcher first. [Azoth Launcher downloads](https://github.com/KyzaBOY/azoth-launcher-releases/releases)

1. Fully exit New World and extract `Install-Azoth-Russian.bat` from the ZIP. [Download the BAT installer](https://github.com/ColdVision/project-azoth-better-russian/releases/download/v1.1.0/Azoth-RU-Mixed-1.400-v1.1.0-BAT.zip)
2. Put the BAT in your Azoth client folder alongside the `assets` folder. An example full path is `F:\Azoth\New World 1.400\Install-Azoth-Russian.bat`. The installer locates `assets` relative to the BAT.
3. Double-click `Install-Azoth-Russian.bat` and wait for confirmation. It installs the localization and Nimbus Cyrillic fonts, and backs up any previous copies in an `Azoth-Russian-backup-*` folder next to `assets`.
4. Start the game through Azoth Launcher. In **Settings → Game → Text Language**, choose **Russian**.

For manual installation, follow the README bundled with the [PowerShell ZIP](https://github.com/ColdVision/project-azoth-better-russian/releases/download/v1.1.0/Azoth-RU-Mixed-1.400-v1.1.0.zip).

## Remove or roll back

Exit New World and move these two files outside the game folder. To restore a previous version, copy the backed-up files to the same paths.

- `F:\Azoth\New World 1.400\assets\zzz_azoth_mixed_localization.pak`
- `F:\Azoth\New World 1.400\assets\zzz_azoth_nimbus_cyrillic.pak`

## Установка на русском

**Что понадобится.** Установленный через Azoth Launcher клиент Project Azoth на базе New World 1.400. В настройках игры должен быть доступен русский язык текста.

1. Полностью закройте игру и извлеките `Install-Azoth-Russian.bat` из ZIP. [Скачать архив с BAT](https://github.com/ColdVision/project-azoth-better-russian/releases/download/v1.1.0/Azoth-RU-Mixed-1.400-v1.1.0-BAT.zip)
2. Положите BAT в папку своего клиента Azoth рядом с папкой `assets`. Пример полного пути — `F:\Azoth\New World 1.400\Install-Azoth-Russian.bat`. Установщик ищет `assets` рядом с BAT.
3. Запустите `Install-Azoth-Russian.bat` двойным щелчком и дождитесь сообщения об установке. Он установит перевод и кириллицу Nimbus Sans. Если эти файлы уже стояли, их копии появятся в папке `Azoth-Russian-backup-*` рядом с `assets`.
4. Запустите игру через Azoth Launcher и выберите **Настройки → Игра → Язык текста → Русский**.

Для ручной установки используйте инструкцию из [архива с PowerShell](https://github.com/ColdVision/project-azoth-better-russian/releases/download/v1.1.0/Azoth-RU-Mixed-1.400-v1.1.0.zip).

**Как удалить перевод и шрифт.** Закройте игру и переместите эти два файла за пределы папки игры. Чтобы вернуться к предыдущей версии, скопируйте резервные файлы по тем же путям.

- `F:\Azoth\New World 1.400\assets\zzz_azoth_mixed_localization.pak`
- `F:\Azoth\New World 1.400\assets\zzz_azoth_nimbus_cyrillic.pak`

Кириллица основного интерфейса использует Nimbus Sans. Латиница сохраняет исходные начертания, а заголовки по-прежнему используют Pica Azoth.

## Compatibility and feedback

The installer checks the original fonts in `assets/zz_azoth_idiomas.pak` before building the Nimbus PAK for Azoth’s New World 1.400 client.

The Cyrillic outlines are based on Nimbus Sans and Nimbus Sans Narrow by URW++. [URW Base 35 fonts and license](https://github.com/ArtifexSoftware/urw-base35-fonts)

When reporting a translation issue, include a screenshot, the client version, and where the text appears. For server or launcher help, use the Project Azoth community.

Thanks to the Project Azoth team and the contributors to its Russian localization. [Project Azoth Discord](https://discord.gg/projectazoth) · [Azoth Launcher repository](https://github.com/KyzaBOY/azoth-launcher-releases)
