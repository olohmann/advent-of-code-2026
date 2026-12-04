public class Day01Tests
{
    const string Example = """
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
        """;

    readonly Day01 _day = new();

    [Fact] public void Part1_Example() => Puzzle.Check(expected: "186276", _day.Part1(Example));
    [Fact] public void Part1_Input() => Puzzle.Check(expected: "392977760", _day.Part1(Puzzle.Input(1)));

    [Fact] public void Part2_Example() => Puzzle.Check(expected: "193050", _day.Part2(Example));
    [Fact] public void Part2_Input() => Puzzle.Check(expected: "93999312", _day.Part2(Puzzle.Input(1)));
}
