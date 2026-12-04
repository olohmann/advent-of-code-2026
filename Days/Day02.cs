public class Day02 : SolverBase
{
    const string WaypointPattern = "roygbv";

    static int Distance(char from, char to)
    {
        int start = WaypointPattern.IndexOf(from);
        int end = WaypointPattern.IndexOf(to);

        if (start < 0 || end < 0)
            throw new ArgumentException("from/to not valid");

        int distance = (end - start + WaypointPattern.Length) % WaypointPattern.Length;
        return distance == 0 ? WaypointPattern.Length : distance;
    }

    static int TotalDistance(IEnumerable<char> chars) =>
        chars.Prepend('r').Zip(chars, Distance).Sum();

    public override string Part1(string input) =>
        TotalDistance(input.Trim()).ToString();

    public override string Part2(string input)
    {
        var chars = input.Trim().ToCharArray();

        // Greedy: after each char, put the farthest remaining char next.
        for (int i = 0; i < chars.Length - 1; i++)
        {
            var next = chars.Index().Skip(i + 1).MaxBy(x => Distance(chars[i], x.Item)).Index;
            chars.Move(next, i + 1);
        }

        return TotalDistance(chars).ToString();
    }
}
