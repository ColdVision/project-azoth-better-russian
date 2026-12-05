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

1. Download the ZIP from [GitHub Releases](https://github.com/ColdVision/project-azoth-better-russian/releases/latest).
2. Fully exit New World and extract the entire ZIP into a folder.
3. Open PowerShell in the extracted folder and build the font PAK. If your client is installed elsewhere, substitute its full path here and below.

   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Build-AzothFonts.ps1" -ClientPath "F:\Azoth\New World 1.400"
   ```

4. Back up any existing copies outside the game folder. Copy the two PAKs to these paths.

   - `F:\Azoth\New World 1.400\assets\zzz_azoth_mixed_localization.pak`
   - `F:\Azoth\New World 1.400\assets\zzz_azoth_nimbus_cyrillic.pak`

5. Start the game through Azoth Launcher. In **Settings → Game → Text Language**, choose **Russian**.
6. Open a weapon tooltip. **Double-Bladed Axe** should have an English name and rarity with a Russian description.

## Remove or roll back

Exit New World and move both PAKs listed in step 4 outside the game folder. Restore your backups to return to an earlier version.

## Установка на русском

**Что понадобится.** Установленный через Azoth Launcher клиент Project Azoth на базе New World 1.400. В настройках игры должен быть доступен русский язык текста.

1. Скачайте ZIP-архив в разделе [Релизы GitHub](https://github.com/ColdVision/project-azoth-better-russian/releases/latest).
2. Полностью закройте игру и распакуйте весь ZIP в отдельную папку.
3. Откройте PowerShell в распакованной папке и выполните команду. Если клиент установлен в другом месте, подставьте полный путь к нему здесь и в следующем шаге.

   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\Build-AzothFonts.ps1" -ClientPath "F:\Azoth\New World 1.400"
   ```

4. Сохраните копии одноимённых файлов за пределами папки игры. Скопируйте пакет перевода и созданный скриптом пакет шрифтов по следующим путям.

   - `F:\Azoth\New World 1.400\assets\zzz_azoth_mixed_localization.pak`
   - `F:\Azoth\New World 1.400\assets\zzz_azoth_nimbus_cyrillic.pak`

5. Запустите игру через Azoth Launcher и выберите русский язык в меню **Настройки → Игра → Язык текста**.
6. Откройте карточку **Double-Bladed Axe**. Название и редкость должны быть на английском, а описание — на русском.

**Как удалить перевод и шрифт.** Закройте игру и переместите оба файла из шага 4 за пределы папки игры. Если вы сохранили предыдущие версии, верните их по тем же путям.

Кириллица основного интерфейса использует Nimbus Sans. Латиница сохраняет исходные начертания, а заголовки по-прежнему используют Pica Azoth.

## Compatibility and feedback

The archive includes the localization PAK and a font patch for Azoth’s New World 1.400 client. The builder checks the original fonts in `assets/zz_azoth_idiomas.pak` and saves the Nimbus PAK in the extracted folder. After a client update, confirm that your installation still matches this version.

The Cyrillic outlines are based on Nimbus Sans and Nimbus Sans Narrow by URW++. [URW Base 35 fonts and license](https://github.com/ArtifexSoftware/urw-base35-fonts)

When reporting a translation issue, include a screenshot, the client version, and where the text appears. For server or launcher help, use the Project Azoth community.

Thanks to the Project Azoth team and the contributors to its Russian localization. [Project Azoth Discord](https://discord.gg/projectazoth) · [Azoth Launcher repository](https://github.com/KyzaBOY/azoth-launcher-releases)
