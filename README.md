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

## Daily loop

1. `./new-day.sh 5` creates `Days/Day05.cs`, `Tests/Day05Tests.cs` and `Inputs/day05.txt`.
2. Paste the puzzle's example and its expected answer into `Tests/Day05Tests.cs`.
3. Start `dotnet watch test --project Tests --filter-class 'Day05*'` (or the VS Code task
   *watch tests (current day)*). Every save reruns the tests.
4. When `Part1_Example` is green, `Part1_Input` shows the real answer in its skip message.
   Submit it, then paste it as `expected` to lock it in.
5. Repeat for part 2. If part 2 uses a different example, add an `Example2` constant.

Each day has four tests: `Part1_Example`, `Part1_Input`, `Part2_Example` and `Part2_Input`.
A test with `expected: null` is skipped and reports the computed answer instead of failing.
Input tests are skipped when `Inputs/dayNN.txt` is missing.

## Commands

```sh
./new-day.sh 2                    # never overwrites existing files
dotnet test --project Tests       # all days
dotnet run -- 2                   # real input; also accepts 02 or Day02, without a day it runs today
dotnet build AoC.csproj           # the project must be named because the folder also has the .slnx
```

To download the puzzle input automatically, copy `.env.example` to `.env` and set `AOC_SESSION`
to the `session` cookie from adventofcode.com. Inputs are gitignored, as the AoC author requests.

## VS Code

Requires the C# Dev Kit extension for the Testing view.

- **Run or debug a single part:** use the ▶ / debug buttons next to each test in `Tests/DayNNTests.cs`,
  or the Testing view (beaker icon). Breakpoints in `Days/DayNN.cs` work.
- **Watch:** task *watch tests (current day)* (`Tasks: Run Test Task`) reruns the open day's tests on save.
- **Real input:** task *run current day*, or F5 with *AoC: debug current day*.
