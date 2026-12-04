public class Day02Tests
{
    const string ExamplePart1 = """
        rybryb
        """;

    const string ExamplePart2 = """
        rybryb
        """;

    readonly Day02 _day = new();

    [Fact] public void Part1_Example() => Puzzle.Check(expected: "16", _day.Part1(ExamplePart1));
    [Fact] public void Part1_Input() => Puzzle.Check(expected: "3527", _day.Part1(Puzzle.Input(2)));

    [Fact] public void Part2_Example() => Puzzle.Check(expected: "32", _day.Part2(ExamplePart2));
    [Fact] public void Part2_Input() => Puzzle.Check(expected: "5851", _day.Part2(Puzzle.Input(2)));
}
