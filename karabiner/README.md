# Karabiner on macOS

Tap Caps Lock for Escape. Hold it for the [Vim shortcuts](karabiner.json)
below. Uppercase letters require Shift. Release Caps to type normally.

| With Caps held | Action |
| --- | --- |
| `h` `j` `k` `l` | Left, down, up, right |
| `d` / `u` | Page down / up |
| `w` / `b` / `e` | Next word start / previous word start / word end. Add Shift to select. |
| `0` / `$` | Line start / end. Use Shift+4 for `$` on a US keyboard. |
| `g` / `G` | Document start / end |
| `o` / `O` | Open a line below / above |
| `x` / `X` | Delete forward / backward |
| Backspace / `D` | Delete the previous word / delete to line end |
| `v` / `y` / `p` | Select the line / copy the selection / paste |

Starting at `|alpha beta`, `e` sends Option+Right and lands at `alpha| beta`.
From the same start, `w` adds one Right arrow and lands at `alpha |beta`.
Punctuation and extra spaces can change where `w` lands.

At line end, `D` can delete the newline. `o` and `O` use Shift+Return and
skip common standalone terminals. Embedded terminals may still run the
current command.
