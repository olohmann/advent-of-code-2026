-- Project config for Neovim 0.12+ (loaded when `vim.o.exrc = true`; run `:trust` once).
-- Run ./setup-tools.sh first to install roslyn-language-server and netcoredbg into the repo.
--
-- Keymaps:
--   <leader>ar  run current day          <leader>ae  run current day with example input
--   <leader>at  run today                <leader>an  create a new day (./new-day.sh)
--   <F5>/<leader>dc continue/start debug  <F9>/<leader>db toggle breakpoint
--   <F10> step over  <F11> step into  <F12> step out   <leader>du toggle debug UI

local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h")
local dll = root .. "/bin/Debug/net10.0/AoC.dll"
local netcoredbg = root .. "/.tools/netcoredbg/netcoredbg"

-- The day comes from the current file name (Days/Day05.cs -> "Day05"); anything else means today.
local function current_day()
  local stem = vim.fn.expand("%:t:r")
  return stem ~= "" and stem or "today"
end

---------------------------------------------------------------------------
-- LSP: Roslyn from the local dotnet tool manifest (dotnet-tools.json)
---------------------------------------------------------------------------
vim.lsp.config("roslyn_aoc", {
  cmd = {
    "dotnet", "tool", "run", "roslyn-language-server",
    "--stdio",
    "--autoLoadProjects",
    "--logLevel", "Information",
    "--telemetryLevel", "off",
    "--extensionLogDirectory", vim.fs.joinpath(vim.fn.stdpath("log"), "roslyn"),
  },
  cmd_cwd = root,
  filetypes = { "cs" },
  root_dir = function(bufnr, on_dir)
    if vim.startswith(vim.api.nvim_buf_get_name(bufnr), root) then
      on_dir(root)
    end
  end,
})
vim.lsp.enable("roslyn_aoc")

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("aoc_lsp", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "roslyn_aoc" then
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
  end,
})

---------------------------------------------------------------------------
-- Run keymaps
---------------------------------------------------------------------------
local function run(extra)
  vim.cmd("silent! wall")
  vim.cmd("botright 15new")
  local cmd = vim.list_extend({ "dotnet", "run", "--" }, extra)
  vim.fn.jobstart(cmd, { term = true, cwd = root })
end

local map = vim.keymap.set
map("n", "<leader>ar", function() run({ current_day() }) end, { desc = "AoC: run current day" })
map("n", "<leader>ae", function() run({ current_day(), "--example" }) end, { desc = "AoC: run current day (example)" })
map("n", "<leader>at", function() run({}) end, { desc = "AoC: run today" })
map("n", "<leader>an", function()
  vim.ui.input({ prompt = "New day: " }, function(day)
    if not day or day == "" then return end
    local result = vim.system({ root .. "/new-day.sh", day }, { cwd = root, text = true }):wait()
    vim.notify(vim.trim(result.stdout .. result.stderr), result.code == 0 and vim.log.levels.INFO or vim.log.levels.ERROR)
    if result.code == 0 then
      vim.cmd.edit(vim.fs.joinpath(root, string.format("Days/Day%02d.cs", tonumber(day))))
    end
  end)
end, { desc = "AoC: new day" })

---------------------------------------------------------------------------
-- Debugging: nvim-dap + nvim-dap-ui with the repo-local netcoredbg
---------------------------------------------------------------------------
vim.pack.add({
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/nvim-neotest/nvim-nio",
  "https://github.com/rcarriga/nvim-dap-ui",
})

local ok_dap, dap = pcall(require, "dap")
local ok_ui, dapui = pcall(require, "dapui")
if not (ok_dap and ok_ui) then
  vim.notify("AoC: nvim-dap not available, debugging disabled", vim.log.levels.WARN)
  return
end

dap.adapters.coreclr = {
  type = "executable",
  command = netcoredbg,
  args = { "--interpreter=vscode" },
}

local function build()
  vim.cmd("silent! wall")
  vim.notify("AoC: dotnet build ...")
  local result = vim.system({ "dotnet", "build", "AoC.csproj", "-v", "q", "-nologo" }, { cwd = root, text = true }):wait()
  if result.code ~= 0 then
    vim.notify("AoC: build failed\n" .. result.stdout, vim.log.levels.ERROR)
    return dap.ABORT
  end
  return dll
end

local function debug_config(name, extra)
  return {
    type = "coreclr",
    name = name,
    request = "launch",
    cwd = root,
    program = build,
    args = function() return vim.list_extend({ current_day() }, extra) end,
  }
end

dap.configurations.cs = {
  debug_config("AoC: debug current day", {}),
  debug_config("AoC: debug current day (example)", { "--example" }),
}

dapui.setup()
dap.listeners.after.event_initialized["aoc_dapui"] = function() dapui.open() end
dap.listeners.before.event_terminated["aoc_dapui"] = function() dapui.close() end
dap.listeners.before.event_exited["aoc_dapui"] = function() dapui.close() end

map("n", "<F5>", dap.continue, { desc = "Debug: continue" })
map("n", "<leader>dc", dap.continue, { desc = "Debug: continue" })
map("n", "<F9>", dap.toggle_breakpoint, { desc = "Debug: toggle breakpoint" })
map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Debug: toggle breakpoint" })
map("n", "<F10>", dap.step_over, { desc = "Debug: step over" })
map("n", "<F11>", dap.step_into, { desc = "Debug: step into" })
map("n", "<F12>", dap.step_out, { desc = "Debug: step out" })
map("n", "<leader>du", dapui.toggle, { desc = "Debug: toggle UI" })
