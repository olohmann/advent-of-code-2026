public class Day01 : SolverBase
{
    public override string Part1(string input)
    {
        var dict = Count(Ints(input));
        var output = dict.OrderByDescending(_ => _.Value).Select(_ => _.Key).Take(3).ToList();
        var result = output.Aggregate((x, y) => x * y);

        return result.ToString();
    }

    public override string Part2(string input)
    {
        var dict = Count(Ints(input));
        var output = dict.OrderBy(_ => _.Value).Select(_ => _.Key).Take(3).ToList();
        var result = output.Aggregate((x, y) => x * y);

        return result.ToString();
    }
}
