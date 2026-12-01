# ⭐ 🎄 🎅 Advent of Code 2026 🎁 ❄️ ⭐

... back to the roots with C# and .NET.

## Progress ⭐☆

- 🎄 Day 01 ⭐⭐
- 🎄 Day 02 ☆☆
- 🎄 Day 03 ☆☆
- 🎄 Day 04 ☆☆
- 🎄 Day 05 ☆☆
- 🎄 Day 06 ☆☆
- 🎄 Day 07 ☆☆
- 🎄 Day 08 ☆☆
- 🎄 Day 09 ☆☆
- 🎄 Day 10 ☆☆
- 🎄 Day 11 ☆☆
- 🎄 Day 12 ☆☆

## Usage

```sh
./new-day.sh 2              # creates Days/Day02.cs, Inputs/day02.txt and Inputs/day02.example.txt
dotnet run -- 2             # also accepts 02 or Day02; without a day it runs today's puzzle (December only)
dotnet run -- 2 --example   # uses Inputs/day02.example.txt (short: -e)
dotnet build AoC.csproj     # the project must be named because the folder also has the .slnx
```

`new-day.sh` never overwrites existing files. To download the puzzle input automatically, copy
`.env.example` to `.env` and set `AOC_SESSION` to the `session` cookie from adventofcode.com.
Inputs are gitignored, as the AoC author requests.

## Editors

All editors run and debug the day of the file that is open (`Days/Day05.cs` → day 5).
Any other file falls back to today.

Run `./setup-tools.sh` once. It installs `roslyn-language-server` (from the local tool manifest
`dotnet-tools.json`) and `netcoredbg` into `.tools/`. Nothing is installed globally.

### Zed

Requires the C# extension. `.zed/settings.json` makes Zed use the Roslyn from `dotnet-tools.json`.
Otherwise the extension downloads Roslyn from `api.nuget.org` on every start, which fails behind
a NuGet proxy.

- **Run:** `cmd-shift-r` (`task: spawn`) → *AoC: run current day*, *… (example)*, *AoC: run today* or *dotnet build*. `cmd-alt-r` reruns the last one. The ▶ gutter button on `Program.cs` runs today.
- **Debug:** set breakpoints in the gutter, then `F4` (`debugger: start`) → *AoC: debug current day*, *… (example)* or *AoC: debug today*. It builds first and uses the extension's netcoredbg. `F5` restarts the session.

### VS Code

Requires the C# extension.

- **Run:** tasks *run current day* and *run current day (example)*.
- **Debug:** F5 with *AoC: debug current day* or *… (example)*.

### Neovim (0.12+)

`.nvim.lua` is loaded when `vim.o.exrc = true`. Confirm it once with `:trust`.

- **LSP:** Roslyn, with built-in completion.
- **Debugging:** nvim-dap and nvim-dap-ui, installed via `vim.pack` on first start, with the repo-local netcoredbg.

| Keys | Action |
| --- | --- |
| `<leader>ar` / `<leader>ae` | run current day / with example input |
| `<leader>at` / `<leader>an` | run today / create a new day |
| `F5` or `<leader>dc` | start or continue debugging |
| `F9` or `<leader>db` | toggle breakpoint |
| `F10` / `F11` / `F12` | step over / into / out |
| `<leader>du` | toggle the debug UI |
