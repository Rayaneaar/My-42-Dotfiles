local function g(cp) return vim.fn.nr2char(cp) end

-- { codepoint, highlight }
local dirs = {
  operations = { 0xf1ec, "MiniIconsRed" },
  parser = { 0xf0e8, "MiniIconsPurple" },
  sorting = { 0xf0dc, "MiniIconsCyan" },
  stack = { 0xf24d, "MiniIconsYellow" },
  utils = { 0xf0ad, "MiniIconsOrange" }, util = { 0xf0ad, "MiniIconsOrange" },
  helpers = { 0xf0ad, "MiniIconsOrange" }, tools = { 0xf0ad, "MiniIconsOrange" },
  src = { 0xf121, "MiniIconsAzure" }, source = { 0xf121, "MiniIconsAzure" },
  lib = { 0xf187, "MiniIconsYellow" }, libs = { 0xf187, "MiniIconsYellow" },
  include = { 0xf12e, "MiniIconsPurple" }, headers = { 0xf12e, "MiniIconsPurple" },
  tests = { 0xf0c3, "MiniIconsGreen" }, test = { 0xf0c3, "MiniIconsGreen" },
  docs = { 0xf02d, "MiniIconsCyan" }, doc = { 0xf02d, "MiniIconsCyan" },
  scripts = { 0xf120, "MiniIconsGreen" }, bin = { 0xf120, "MiniIconsGreen" },
  build = { 0xf1b3, "MiniIconsRed" }, dist = { 0xf1b3, "MiniIconsRed" },
  assets = { 0xf03e, "MiniIconsPurple" }, images = { 0xf03e, "MiniIconsPurple" },
  config = { 0xf013, "MiniIconsGrey" }, configs = { 0xf013, "MiniIconsGrey" },
  [".git"] = { 0xf1d3, "MiniIconsOrange" }, [".github"] = { 0xf09b, "MiniIconsGrey" },
  venv = { 0xe73c, "MiniIconsYellow" }, [".venv"] = { 0xe73c, "MiniIconsYellow" },
  ["__pycache__"] = { 0xe73c, "MiniIconsGrey" },
  node_modules = { 0xe718, "MiniIconsGreen" },
}
local files = {
  ["Makefile"] = { 0xf085, "MiniIconsGrey" },
  ["CMakeLists.txt"] = { 0xf085, "MiniIconsGreen" },
  ["requirements.txt"] = { 0xe73c, "MiniIconsYellow" },
  ["pyproject.toml"] = { 0xe73c, "MiniIconsYellow" },
  ["setup.py"] = { 0xe73c, "MiniIconsYellow" },
}
local exts = {
  c = { 0xe61e, "MiniIconsAzure" },
  h = { 0xf0fd, "MiniIconsPurple" },
  py = { 0xe73c, "MiniIconsYellow" },
  pyi = { 0xe73c, "MiniIconsGrey" },
}

local function build(t)
  local out = {}
  for k, v in pairs(t) do out[k] = { glyph = g(v[1]), hl = v[2] } end
  return out
end
local dir_icons = build(dirs)

return {
  {
    "nvim-mini/mini.icons",
    opts = function(_, opts)
      opts.directory = vim.tbl_extend("force", opts.directory or {}, dir_icons)
      opts.file = vim.tbl_extend("force", opts.file or {}, build(files))
      opts.extension = vim.tbl_extend("force", opts.extension or {}, build(exts))
    end,
  },
  {
    -- explorer draws folder icons itself, so swap them per folder name
    "folke/snacks.nvim",
    opts = function(_, opts)
      local closed, open = g(0xF024B), g(0xF0770)
      opts.picker = opts.picker or {}
      opts.picker.sources = vim.tbl_deep_extend("force", opts.picker.sources or {}, {
        explorer = {
          format = function(item, picker)
            local ret = require("snacks.picker.format").file(item, picker)
            if item.dir then
              local d = dir_icons[vim.fs.basename(item.file)]
              if d then
                for _, seg in ipairs(ret) do
                  if type(seg[1]) == "string" and (seg[1]:find(closed, 1, true) or seg[1]:find(open, 1, true)) then
                    seg[1] = d.glyph .. " "
                    seg[2] = d.hl
                    break
                  end
                end
              end
            end
            return ret
          end,
        },
      })
    end,
  },
}
