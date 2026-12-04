public static class Puzzle
{
    static readonly string RepoRoot = FindRepoRoot();

    // Real puzzle input from Inputs/dayNN.txt. Skips the test when the file is missing or empty.
    public static string Input(int day)
    {
        var path = Path.Combine(RepoRoot, "Inputs", $"day{day:D2}.txt");
        if (!File.Exists(path) || new FileInfo(path).Length == 0)
            Assert.Skip($"No input yet: run ./new-day.sh {day}");
        return File.ReadAllText(path);
    }

    // While the expected answer is unknown (null), the test is skipped and reports what was computed.
    public static void Check(string? expected, string actual)
    {
        if (expected is null)
            Assert.Skip($"Answer: {actual}  (paste it as expected once it's accepted)");
        Assert.Equal(expected, actual);
    }

    static string FindRepoRoot()
    {
        for (var dir = new DirectoryInfo(AppContext.BaseDirectory); dir is not null; dir = dir.Parent)
            if (File.Exists(Path.Combine(dir.FullName, "AoC.csproj")))
                return dir.FullName;
        throw new InvalidOperationException("Could not find the repo root (AoC.csproj).");
    }
}
