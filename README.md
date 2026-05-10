# neovim-typing-practice

`neovim-typing-practice` is an offline typing practice plugin for Neovim.
It opens a focused typing session inside a floating window, measures your speed
and accuracy, highlights mistakes as you type, and saves lesson results locally
with SQLite.

The project is built for people who want to practice typing without leaving
their editor. It keeps the interface simple, uses modal Neovim-style controls,
and avoids accounts, web services, or external dashboards.

## Features

- Floating typing practice window inside Neovim.
- Main menu with start, options, retry, and quit flows.
- Character-by-character typing engine using an emulated insert mode.
- Live highlighting for future text, correct input, and typing errors.
- WPM, accuracy, total keys, errors, elapsed time, and consistency summary.
- Per-key statistics collected during each lesson.
- Local SQLite persistence for lesson history.
- JSON-backed session configuration.
- Built-in English and Spanish 1,000-word lists.
- Dynamic rule system for changing lesson behavior.
- Configurable word count.
- Wordlist selection from available runtime wordlist files.
- Accent replacement rule for practicing without accented characters.
- Health check for required dependencies.
- Headless test suite powered by Plenary.

## Requirements

- Neovim 0.10 or newer.
- `kkharji/sqlite.lua` for saving lesson results.
- `plenary.nvim` only when running the test suite.

## Installation

With `lazy.nvim`:

```lua
{
  "Mehdidjah/neovim-typing-practice",
  dependencies = {
    "kkharji/sqlite.lua",
  },
  config = function()
    require("neovim-typing-practice").setup()
  end,
}
```

With `packer.nvim`:

```lua
use({
  "Mehdidjah/neovim-typing-practice",
  requires = {
    "kkharji/sqlite.lua",
  },
  config = function()
    require("neovim-typing-practice").setup()
  end,
})
```

For local development, point your plugin manager at this folder:

```lua
{
  dir = "/path/to/neovim-typing-practice",
  dependencies = {
    "kkharji/sqlite.lua",
  },
  config = function()
    require("neovim-typing-practice").setup()
  end,
}
```

## Usage

The plugin creates this command automatically:

```vim
:NeovimTypingPractice
```

You can also start it directly from Lua:

```lua
require("neovim-typing-practice").Start()
```

Or create your own command:

```lua
vim.api.nvim_create_user_command("TypingPractice", function()
  require("neovim-typing-practice").Start()
end, {})
```

## Controls

Main menu:

- `Enter`: start a lesson.
- `o`: open options.
- `q` or `Esc`: quit.

During a lesson:

- Type the displayed text.
- `Ctrl-r`: restart the current lesson.
- `Esc` or `Ctrl-q`: return to the menu.
- `Ctrl-c`: quit.

Post-lesson screen:

- `r`: retry.
- `m`: return to menu.
- `q`: quit.

## Configuration

Open the options screen from the main menu with `o`.

Current options are powered by the rules engine:

- `Wordlist`: choose the wordlist used for lessons.
- `Word count`: choose how many words are generated for a lesson.
- `Replace accents`: convert accented characters such as `á` or `ñ` into plain ASCII equivalents.

Session options are saved to:

```text
stdpath("data")/neovim-typing-practice.json
```

## Data Storage

Lesson results are saved locally in SQLite:

```text
stdpath("data")/neovim-typing-practice.db
```

The database stores:

- Lesson summary data.
- Typed character count.
- Error count.
- Timing data.
- Per-key appearances, errors, and timing.
- Active non-default rules used for the lesson.

## Project Structure

```text
lua/neovim-typing-practice/
  core/       Main lesson orchestration, state, config, and key handling.
  database/   SQLite schema and lesson persistence.
  input/      Menu bindings and raw typing loop.
  rules/      Dynamic rule registry and built-in lesson rules.
  stats/      WPM, accuracy, consistency, and per-key calculations.
  ui/         Floating window, rendering, cursor behavior, and highlights.
  wordlist/   Wordlist discovery, loading, and wrapping.

plugin/       Neovim runtime plugin files and user command registration.
tests/        Plenary specs for core behavior, UI helpers, rules, stats, and database code.
wordlists/    Built-in word lists.
```

## Architecture

The lesson pipeline works like this:

1. `require("neovim-typing-practice").Start()` initializes config and SQLite.
2. The UI module opens a floating window and draws the main menu.
3. Starting a lesson loads the selected wordlist.
4. Active rules transform the word list.
5. The wordlist module wraps the words to fit the window width.
6. The input module captures raw characters with `getcharstr()`.
7. The handler compares each typed character with the target text.
8. The UI highlights correct and incorrect characters.
9. The stats module calculates the lesson summary.
10. The database module saves the lesson, key stats, and active rules.

## Development

Run the test suite with:

```sh
make test
```

The test command runs Neovim in headless mode with Plenary:

```sh
nvim --headless --noplugin -u tests/minimal_init.lua -c "PlenaryBustedDirectory tests/ { minimal_init = 'tests/minimal_init.lua' }"
```

## Current Limitations

- Backspace correction is not fully implemented.
- Stats are saved, but there is not yet a full stats dashboard UI.
- Graphs, keyboard heatmaps, and advanced per-key views are planned but not implemented.
- Some future rule ideas are not implemented yet, such as stop-on-error, skip-word, and spacing-error modes.

## Roadmap

- Improve backspace and error correction behavior.
- Add a stats dashboard.
- Add graphs for WPM, accuracy, consistency, and key-level progress.
- Add keyboard heatmap views.
- Add more wordlist transforms such as punctuation, casing, and quote/code modes.
- Support custom wordlists.
- Add more language wordlists.
- Add more lesson rules and rule configuration UI.
