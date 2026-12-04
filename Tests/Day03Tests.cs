public class Day03Tests
{
    // Paste the puzzle's example here. If part 2 uses a different one, add an Example2.
    const string OneSquare_1 = """
        .....
        .....
        .##..
        .##..
        .....
        """;

    const string OneSquare_2 = """
        #######
        #######
        #######
        #######
        #######
        #######
        #######
        """;

    readonly Day03 _day = new();

    [Fact] public void Part1_Example_1() => Puzzle.Check(expected: "1", _day.Part1(OneSquare_1));

    [Fact] public void Part1_Input() => Puzzle.Check(expected: "345", _day.Part1(Puzzle.Input(3)));

    [Fact] public void Part2_Example() => Puzzle.Check(expected: "196", _day.Part2(OneSquare_2));
    [Fact] public void Part2_Input() => Puzzle.Check(expected: "1525", _day.Part2(Puzzle.Input(3)));
}
