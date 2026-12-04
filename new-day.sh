#!/usr/bin/env bash
# Usage: ./new-day.sh <day>
# Creates Days/DayNN.cs, Tests/DayNNTests.cs and Inputs/dayNN.txt (never overwrites).
# If AOC_SESSION is set (env or .env), the real puzzle input is downloaded.
set -euo pipefail
cd "$(dirname "$0")"

YEAR=2026

if [[ $# -ne 1 || ! "$1" =~ ^[0-9]+$ ]] || (( 10#$1 < 1 || 10#$1 > 25 )); then
    echo "Usage: $0 <day 1-25>" >&2
    exit 1
fi

DAY_NUM=$((10#$1))
DAY=$(printf "%02d" "$DAY_NUM")
SOLVER="Days/Day$DAY.cs"
INPUT="Inputs/day$DAY.txt"
TESTS="Tests/Day${DAY}Tests.cs"

if [[ -f .env ]]; then
    set -a
    # shellcheck disable=SC1091
    source .env
    set +a
fi

mkdir -p Days Tests Inputs

if [[ -e "$SOLVER" ]]; then
    echo "Skipped $SOLVER (already exists)"
else
    cat > "$SOLVER" << SOLVER
public class Day$DAY : SolverBase
{
    public override string Part1(string input)
    {
        var lines = Lines(input);

        // TODO: Implement part 1

        return "0";
    }

    public override string Part2(string input)
    {
        var lines = Lines(input);

        // TODO: Implement part 2

        return "0";
    }
}
SOLVER
    echo "Created $SOLVER"
fi

if [[ -e "$TESTS" ]]; then
    echo "Skipped $TESTS (already exists)"
else
    cat > "$TESTS" << TESTS
public class Day${DAY}Tests
{
    // Paste the puzzle's example here. If part 2 uses a different one, add an Example2.
    const string Example = """

        """;

    readonly Day$DAY _day = new();

    [Fact] public void Part1_Example() => Puzzle.Check(expected: null, _day.Part1(Example));
    [Fact] public void Part1_Input() => Puzzle.Check(expected: null, _day.Part1(Puzzle.Input($DAY_NUM)));

    [Fact] public void Part2_Example() => Puzzle.Check(expected: null, _day.Part2(Example));
    [Fact] public void Part2_Input() => Puzzle.Check(expected: null, _day.Part2(Puzzle.Input($DAY_NUM)));
}
TESTS
    echo "Created $TESTS (paste the example and its expected answer)"
fi

if [[ -s "$INPUT" ]]; then
    echo "Skipped $INPUT (already has content)"
elif [[ -n "${AOC_SESSION:-}" ]]; then
    URL="https://adventofcode.com/$YEAR/day/$DAY_NUM/input"
    if curl -fsS -A "github.com/olohmann/advent-of-code-2026 via new-day.sh" \
        -b "session=$AOC_SESSION" -o "$INPUT.tmp" "$URL"; then
        mv "$INPUT.tmp" "$INPUT"
        echo "Downloaded $INPUT"
    else
        rm -f "$INPUT.tmp"
        touch "$INPUT"
        echo "Download failed (puzzle not unlocked yet or session expired); created empty $INPUT" >&2
    fi
else
    [[ -e "$INPUT" ]] && STATE="Kept" || STATE="Created"
    touch "$INPUT"
    echo "$STATE empty $INPUT (set AOC_SESSION in .env to download automatically)"
fi

echo "Iterate with: dotnet watch test --project Tests --filter-class Day${DAY}Tests"
