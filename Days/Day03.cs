public class Day03 : SolverBase
{
    public override string Part1(string input) =>
        CountSquares(CharGrid(input), includeTilted: false).ToString();

    public override string Part2(string input) =>
        CountSquares(CharGrid(input), includeTilted: true).ToString();

    private static int CountSquares(char[][] grid, bool includeTilted)
    {
        var count = 0;
        var maxDy = includeTilted ? grid.Length - 1 : 0;

        foreach (var (x, y, c) in grid.Cells())
        {
            if (c != '#') continue;

            // Side vector (dx, dy); dx >= 1, dy >= 0 picks one unique corner per square.
            for (int dx = 1; dx < grid[0].Length; dx++)
            for (int dy = 0; dy <= maxDy; dy++)
            {
                if (IsHash(grid, x + dx,      y + dy) &&
                    IsHash(grid, x + dx - dy, y + dy + dx) &&
                    IsHash(grid, x - dy,      y + dx))
                    count++;
            }
        }

        return count;
    }

    private static bool IsHash(char[][] grid, int x, int y) =>
        grid.InBounds(x, y) && grid[y][x] == '#';
}
