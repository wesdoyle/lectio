# lectio extras

Ports of the lectio palette for other tools, generated from `lua/lectio/palette.lua`:

```sh
nvim -l scripts/extras.lua
```

## Zellij

Copy the theme file into Zellij's theme directory:

```sh
mkdir -p ~/.config/zellij/themes
cp extras/zellij/lectio.kdl ~/.config/zellij/themes/
```

In `~/.config/zellij/config.kdl`:

```kdl
theme "lectio-dark"
```

(or `"lectio-light"`). New sessions pick it up immediately; running sessions after detach/reattach.

## Ghostty

Copy the theme files into Ghostty's theme directory and reference them in your config:

```sh
mkdir -p ~/.config/ghostty/themes
cp extras/ghostty/lectio-* ~/.config/ghostty/themes/
```

In `~/.config/ghostty/config`:

```
theme = dark:lectio-dark,light:lectio-light
```

(or pin one mode with `theme = lectio-dark`). Reload with `cmd+shift+,`.

## VS Code

Copy the extension folder into your local extensions directory:

```sh
cp -r extras/vscode/lectio ~/.vscode/extensions/lectio-theme
```

Restart VS Code, then pick **Lectio Dark** or **Lectio Light** via
`Preferences: Color Theme` (`cmd+k cmd+t`). To follow the OS appearance, add to
`settings.json`:

```json
{
  "window.autoDetectColorScheme": true,
  "workbench.preferredDarkColorTheme": "Lectio Dark",
  "workbench.preferredLightColorTheme": "Lectio Light"
}
```

## JetBrains IDEs

### Plugin (recommended)

Build the installable zip (needs a JDK):

```sh
nvim -l scripts/extras.lua
./scripts/build-jetbrains-plugin.sh
```

Then in the IDE: Settings > Plugins > (three dot menu) > Install Plugin from Disk, pick
`extras/jetbrains/build/lectio-0.1.0.zip`, and restart. Select the theme under
Settings > Appearance & Behavior > Appearance > Theme → Lectio Dark (or Light).

### Color scheme only

Settings > Editor > Color Scheme > (three dot menu) > Import Scheme, pick
`extras/jetbrains/lectio-dark.icls` (or `-light`), then select from the scheme dropdown.

