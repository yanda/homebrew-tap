# yanda/homebrew-tap

Personal Homebrew tap.

```sh
brew install --cask yanda/tap/cleanbar
brew install --cask yanda/tap/font-allo
brew install --cask yanda/tap/switchyard
brew install --cask yanda/tap/soundorder
```

| Package | Description |
| --- | --- |
| [granola-switcher](https://github.com/yanda/granola-switcher) | Deprecated. Granola now supports multiple accounts. [Migration instructions](https://github.com/yanda/granola-switcher#move-your-accounts-to-granola) |
| [cleanbar](https://github.com/yanda/cleanbar-releases) | Organize menu bar icons into categories on macOS 15 or later |
| [font-allo](https://allo.joshpuckett.me/) | Allo typeface by Josh Puckett: 18 static styles and the variable font |
| [switchyard](https://github.com/yanda/switchyard-releases) | Route links to Google Chrome profiles on Apple Silicon Macs running macOS 14 or later |
| [soundorder](https://github.com/yanda/soundorder-releases) | Set audio input and output device priorities on macOS 26 or later |

The Allo cask downloads the unchanged [official release](https://github.com/joshpuckett/allo/releases) and verifies its SHA-256 checksum. It installs the separate **Allo** and **Allo Variable** families. Allo is licensed under the [SIL Open Font License 1.1](https://github.com/joshpuckett/allo/blob/main/OFL.txt); the release's copyright and license file remain in Homebrew's staged installation. This tap maintains the installation recipe and is not affiliated with the font's creator.
