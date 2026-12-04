public class Day04Tests
{
    // Paste the puzzle's example here. If part 2 uses a different one, add an Example2.
    const string Example = """

        """;

    readonly Day04 _day = new();

    [Fact] public void Part1_Example() => Puzzle.Check(expected: null, _day.Part1(Example));
    [Fact] public void Part1_Input() => Puzzle.Check(expected: null, _day.Part1(Puzzle.Input(4)));

    [Fact] public void Part2_Example() => Puzzle.Check(expected: null, _day.Part2(Example));
    [Fact] public void Part2_Input() => Puzzle.Check(expected: null, _day.Part2(Puzzle.Input(4)));
}
