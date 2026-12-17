# Changelog

All important changes to this project are in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Add the Islands Dark colorscheme for Neovim 0.9+, ported from the JetBrains IntelliJ IDEA theme
- Add the `setup()` options `transparent`, `terminal_colors`, `styles`, `overrides`, and `on_highlights`
- Add highlights for the editor UI, syntax, Treesitter, LSP semantic tokens, and diagnostics
- Add terminal ANSI colors
- Add plugin highlights for blink.cmp, fzf-lua, gitsigns.nvim, and nvim-tree.lua
- Add Copilot and copilot.lua suggestion highlights
- Add the `get_fzf_colors()` function, an fzf color script, and a Ghostty theme in `extras/`
- Add Treesitter and LSP highlights for Terraform, Protocol Buffers, Go, Lua, and TypeScript
- Add the `@method` and `@method.call` Treesitter groups
- Add the `QuickFixLine`, `ModeMsg`, `OkMsg`, `NormalNC`, and `DiffTextAdd` groups
- Add the `BlinkCmpLabelDetail`, `FzfLuaFzfPointer`, and `FzfLuaFzfCursorLine` groups
- Add the `DiagnosticDeprecated` highlight from the Islands Dark reference
- Add a background color for floating windows (`bg_float`)
- Add the format specifier color to Treesitter strings
- Add the Vim help file `doc/islands-dark.txt`
- Add the IntelliJ reference schemes `reference/IslandsDark.xml` and `reference/DarculaDark.xml`
- Add test files for many languages and the `test/check_theme.lua` script

### Changed

- **BREAKING:** Rename the color fields to short `fg` and `bg` forms. Migration: in your `overrides` and `on_highlights`
  callbacks, use `colors.fg`, `colors.bg`, `colors.fg_bright`, and `colors.bg_surface`. Use `fold_fg`, `fold_bg`, and
  `markup_code_bg` for fold and code block colors.
- Split the colors into `palette.lua` (hex values) and `colors.lua` (semantic roles)
- Link Treesitter and LSP groups to base syntax groups, so that user styles apply to them
- Show constants in italic
- Use the Islands Dark reference colors for diff, Git status, gitsigns.nvim, and nvim-tree.lua
- Change the colors of LSP inlay hints, ghost text, and line numbers to match the reference
- Show the fzf-lua window with the `Normal` background, and remove the fzf-lua backdrop
- Link `Pmenu`, `PmenuSel`, and `PmenuBorder` to the float and visual groups
- Change the `StatusLineNC` colors and the nvim-tree.lua cursor line and window picker colors
- Simplify the LSP semantic token highlights

### Removed

- **BREAKING:** Remove the `on_colors` option. Migration: use `overrides` or `on_highlights` to change highlight colors.
- **BREAKING:** Remove the CodeDiff.nvim and minuet-ai.nvim integrations

### Fixed

- Fix the nvim-tree.lua highlights and the color of deleted Git files
- Fix the yellow color, so that it matches the reference
- Fix the Go highlights for LSP variables, types, and parameters
- Fix the Go highlights after the gopls 0.22 property change
- Fix the Go `%w` and `%t` format specifier highlights in strings

[Unreleased]: https://github.com/vcraescu/islands-dark.nvim/commits/master
