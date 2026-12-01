using System.Diagnostics;

var useExample = args.Any(a => a is "--example" or "-e");
// Arguments without digits (e.g. "Program" when an editor passes the current file) mean "today".
var dayArg = args.FirstOrDefault(a => !a.StartsWith('-') && a.Any(char.IsDigit));

int day;
if (dayArg is not null)
{
    // Accepts "5", "05" or "Day05" so editors can pass the current file name.
    if (!int.TryParse(new string(dayArg.Where(char.IsDigit).ToArray()), out day) || day is < 1 or > 25)
    {
        Console.Error.WriteLine($"Invalid day '{dayArg}'. Expected 1-25, e.g. 5, 05 or Day05.");
        return 1;
    }
}
else if (DateTime.Now.Month == 12 && DateTime.Now.Day <= 25)
{
    day = DateTime.Now.Day;
}
else
{
    Console.Error.WriteLine("Usage: dotnet run -- <day> [--example]");
    return 1;
}

var inputPath = useExample ? $"Inputs/day{day:D2}.example.txt" : $"Inputs/day{day:D2}.txt";
if (!File.Exists(inputPath))
{
    Console.Error.WriteLine($"Input file '{inputPath}' not found. Create it with: ./new-day.sh {day}");
    return 1;
}

ISolver solver;
try
{
    solver = SolverFactory.Create(day);
}
catch (Exception ex)
{
    Console.Error.WriteLine($"{ex.Message}. Create it with: ./new-day.sh {day}");
    return 1;
}

var input = File.ReadAllText(inputPath);

var sw = Stopwatch.StartNew();
var part1 = solver.Part1(input);
var time1 = sw.Elapsed.TotalMilliseconds;

sw.Restart();
var part2 = solver.Part2(input);
var time2 = sw.Elapsed.TotalMilliseconds;

Console.WriteLine($"Day {day}{(useExample ? " (example)" : "")}");
Console.WriteLine($"Part 1: {part1} ({time1:F2}ms)");
Console.WriteLine($"Part 2: {part2} ({time2:F2}ms)");
return 0;
