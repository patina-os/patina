# The look

One theme, one data file, everywhere: boot menu, installer, boot splash, login screen,
Plasma splash, Plasma, Konsole, kitty, GTK and Flatpak apps, the install questions, the
terminal greeting and the terminal's tools (btop, neovim, bat, fzf, lazygit, eza,
starship).

![The patina start menu in the light mode](screenshots/start-menu-amd64.webp)

## aurora, the default

Made for OLED screens.

- **Colours:** true black, neon green accent, violet second colour
- **Wallpapers:** a Google DeepMind visualisation from Pexels (a white one of the same
  series in light mode), and a contour map glowing green to violet
- **Icons:** every app a monochrome glyph in the text colour, folders green
- **Start menu:** glass the wallpaper glows through, green category icons, AI and Work
  first; it and the other popups carry a slight grain
- **Boot splash:** the mark builds itself while the machine boots
- **Type:** Source Sans 3 for words, JetBrains Mono for details, Sora for the wordmark

The mark is text: a summit shaded with the letters of patina in violet, with a green
survey point. The terminal and the screens show the same one.

## Themes and modes

```sh
patina theme mode light            # aurora's light palette
patina theme mode dark             # back to dark, the default
patina theme list
patina theme set datum             # graphite, ice and coral around a contour map
patina theme install <git-url>     # a theme from its own repository, data only
```

`PATINA_THEME=<name>` picks one for the install. Making a theme:
[`themes/README.md`](../themes/README.md).

## The desktop's shape

- One bar along the bottom, the start button alone in its centre, so the start menu
  opens in the middle of the screen
- Task icons at the bar's left end; files, browser and terminal pinned
- New windows open centred, at one size
- kitty is the one see-through window

The first `patina install` and every fresh login set up the bar. After that your panels
are yours; `patina theme set <name> --layout` brings the bar back.

Plasma-side speed defaults, as CachyOS has them: lowest compositor latency, shorter
animations, file-name-only indexing, the Wayland session.

## Keys

| Keys | Opens |
|---|---|
| Meta+Return | terminal |
| Meta+Space | search and run, the command palette |
| Meta+B | browser |
| Meta+E | files |
| Meta+A | ask the AI agent |
| Meta+Shift+A | the agent's steps, docked at the right edge |
| Meta+Q | close the window |
| Meta+Tab | all windows and desktops |
| Meta+L | lock the screen |
| Print | screenshot |
| Meta+K | all of them, and Plasma's own (`patina keys`) |

The keys are data: [`defaults/keybindings.yaml`](../defaults/keybindings.yaml).
