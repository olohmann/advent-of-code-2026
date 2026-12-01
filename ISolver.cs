public interface ISolver
{
    string Part1(string input);
    string Part2(string input);
}

public abstract class SolverBase : ISolver
{
    public abstract string Part1(string input);
    public abstract string Part2(string input);
    
    // Helpers available to all solvers
    protected static string[] Lines(string input) =>
        input.ReplaceLineEndings("\n").Split('\n', StringSplitOptions.RemoveEmptyEntries);

    // Splits input into sections separated by blank lines.
    protected static string[] Blocks(string input) =>
        input.ReplaceLineEndings("\n").Split("\n\n", StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);
    
    protected static int[] Ints(string input) =>
        [.. Lines(input).Select(int.Parse)];
    
    protected static long[] Longs(string input) =>
        [.. Lines(input).Select(long.Parse)];
    
    protected static int[][] IntGrid(string input) =>
        [.. Lines(input).Select(line => line.Select(c => c - '0').ToArray())];
    
    protected static char[][] CharGrid(string input) =>
        [.. Lines(input).Select(line => line.ToCharArray())];
    
    protected static Dictionary<TKey, int> Count<TKey>(IEnumerable<TKey> items) where TKey : notnull
    {
        var counts = new Dictionary<TKey, int>();
        foreach (var item in items)
            counts[item] = counts.GetValueOrDefault(item) + 1;
        return counts;
    }
}
