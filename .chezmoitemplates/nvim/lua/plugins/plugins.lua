local util = require("util")

local WSL_WINDOWS_HOMEDIR = "/mnt/c/Users/beng"

local cwd = vim.uv.cwd()
local homedir = vim.uv.os_homedir()
local auto_restore_last_session = vim.fn.argv(0) == ""
  and cwd
  and (
    cwd:match("\\scoop\\apps\\")
    or cwd == vim.env.windir
    or cwd == "/"
    or cwd == homedir
  )
local path_sep = package.config:sub(1, 1)

local autosave_and_restore = function(path, fallback_to_cd)
  if not path then
    return false
  end

  local AutoSession = require("auto-session")
  local Config = require("auto-session.config")

  AutoSession.auto_save_session()
  util.set_virtual_lines(false)

  local session_restored =
    AutoSession.restore_session(path, { show_message = false })

  if not session_restored and fallback_to_cd then
    Config.auto_save = false
    Snacks.bufdelete.all()
    vim.cmd.cd(path)
    Config.auto_save = true
  end

  util.set_virtual_lines(true)

  return session_restored
end

return {
  {
    "otavioschwanck/arrow.nvim",
    dependencies = "nvim-mini/mini.icons",
    keys = { "," },
    opts = {
      index_keys = "asdfjkl'",
      leader_key = ",",
      mappings = {
        delete_mode = "D",
        toggle = "S",
      },
      show_icons = true,
    },
  },
  {
    "rmagatti/auto-session",
    keys = {
      {
        "<leader>ql",
        function()
          local Config = require("auto-session.config")
          local Lib = require("auto-session.lib")

          local alternate_session_name =
            Lib.get_alternate_session_name(Config.session_lens.session_control)

          if not autosave_and_restore(alternate_session_name) then
            vim.cmd.SessionSearch()
          end
        end,
        desc = "Alternate Session",
      },
      { "<leader>qo", "<cmd>AutoSession search<cr>", desc = "Sessions" },
      unpack(vim
        .iter({
          b = "~/sb",
          c = "~/.local/share/chezmoi",
          e = "~/supabase/data-engineering",
          f = "~/thebengeu/qmk_firmware",
          g = "~/thebengeu",
          h = "~/supabase/helper-scripts",
          k = "~/thebengeu/drakon",
          p = "~/supabase/platform",
          r = "~/repos",
          s = "~/supabase",
          u = "~/thebengeu/qmk_userspace",
          w = "~/supabase/supabase",
          z = "~/thebengeu/zmk-config",
        })
        :map(function(key, path)
          local get_directory = key == "g" or key == "r" or key == "s"

          return {
            "<leader>q" .. key,
            get_directory
                and util.get_directory(function(selected_path)
                  autosave_and_restore(selected_path, true)
                end, vim.fn.expand(path))
              or function()
                autosave_and_restore(vim.fn.expand(path), true)
              end,
            desc = path:match("[^/]+$")
              .. (get_directory and " subdirectory" or ""),
          }
        end)
        :totable()),
    },
    lazy = false,
    opts = {
      allowed_dirs = {
        "~/.local/share/chezmoi",
        "~/repos/*",
        "~/sb",
        "~/supabase/*",
        "~/supabase/platform.worktrees/*",
        "~/thebengeu/*",
      },
      auto_restore_last_session = auto_restore_last_session,
      continue_restore_on_error = true,
      cwd_change_handling = true,
      log_level = "error",
      lsp_stop_on_restore = true,
      no_restore_cmds = auto_restore_last_session and {
        "cd ~/.local/share/chezmoi",
      } or nil,
      session_lens = {
        load_on_setup = false,
        previewer = true,
      },
    },
  },
  {
    "saghen/blink.pairs",
    dependencies = "saghen/blink.download",
    event = "InsertEnter",
    opts = {
      highlights = {
        groups = util.rainbow_delimiters_hl,
      },
      mappings = {
        disabled_filetypes = {
          "snacks_picker_input",
          "snacks_picker_list",
          "TelescopePrompt",
        },
      },
    },
    version = "*",
  },
  {
    "zbirenbaum/copilot.lua",
    opts = function()
      require("copilot.api").status = require("copilot.status")
    end,
  },
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    build = "luarocks --local install tiktoken_core",
  },
  {
    "chentoast/marks.nvim",
    event = "LazyFile",
    opts = {
      sign_priority = 13,
    },
  },
  {
    "nvim-mini/mini.bracketed",
    event = "LazyFile",
    keys = {
      { "[d" },
      { "]d" },
    },
    opts = {
      buffer = { suffix = "" },
      comment = { suffix = "" },
      conflict = { suffix = "" },
      file = { suffix = "g" },
      window = { suffix = "" },
      yank = { suffix = "" },
    },
  },
  {
    "nvim-mini/mini.pairs",
    enabled = false,
  },
  {
    "kevinhwang91/nvim-bqf",
    dependencies = "junegunn/fzf",
    ft = "qf",
  },
  {
    "chrisgrieser/nvim-early-retirement",
    event = "VeryLazy",
    opts = {
      minimumBufferNum = 5,
      retirementAgeMins = 60,
    },
  },
  {
    "kevinhwang91/nvim-fundo",
    dependencies = "kevinhwang91/promise-async",
    event = "LazyFile",
    make = function()
      require("fundo").install()
    end,
    opts = {},
  },
  {
    "subnut/nvim-ghost.nvim",
    cond = not not vim.g.neovide,
    priority = 1001,
  },
  {
    "obsidian-nvim/obsidian.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    event = "BufReadPre **/Obsidian/**.md",
    keys = {
      { "<leader>fo", "<cmd>ObsidianQuickSwitch<cr>", desc = "Obsidian" },
      { "<leader>so", "<cmd>ObsidianSearch<cr>", desc = "Obsidian" },
    },
    opts = {
      daily_notes = {
        date_format = "%Y%m%d",
        folder = "Calendar",
      },
      frontmatter = {
        enabled = false,
      },
      workspaces = {
        {
          name = "NotePlan",
          path = homedir
            .. "/Library/Mobile Documents/iCloud~co~noteplan~NotePlan/Documents",
        },
        {
          name = "Obsidian",
          path = (
            vim.fn.isdirectory(WSL_WINDOWS_HOMEDIR) == 1
              and WSL_WINDOWS_HOMEDIR
            or homedir
          )
            .. path_sep
            .. "Obsidian",
        },
      },
    },
  },
  {
    "folke/persistence.nvim",
    enabled = false,
  },
  {
    "tiagovla/scope.nvim",
    event = "VeryLazy",
    opts = {},
  },
  {
    "mrjones2014/smart-splits.nvim",
    keys = {
      {
        "<A-h>",
        function()
          require("smart-splits").resize_left()
        end,
      },
      {
        "<A-j>",
        function()
          require("smart-splits").resize_down()
        end,
      },
      {
        "<A-k>",
        function()
          require("smart-splits").resize_up()
        end,
      },
      {
        "<A-l>",
        function()
          require("smart-splits").resize_right()
        end,
      },
      {
        "<C-h>",
        function()
          require("smart-splits").move_cursor_left()
        end,
      },
      {
        "<C-j>",
        function()
          require("smart-splits").move_cursor_down()
        end,
      },
      {
        "<C-k>",
        function()
          require("smart-splits").move_cursor_up()
        end,
      },
      {
        "<C-l>",
        function()
          require("smart-splits").move_cursor_right()
        end,
      },
      {
        "<C-\\>",
        function()
          require("smart-splits").move_cursor_previous()
        end,
      },
    },
    lazy = vim.env.WEZTERM_UNIX_SOCKET ~= nil,
  },
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = {
        enabled = false,
      },
      indent = {
        indent = {
          hl = util.rainbow_delimiters_hl,
        },
        scope = {
          char = "┃",
          underline = true,
          hl = util.rainbow_delimiters_hl,
        },
      },
      styles = {
        lazygit = {
          height = 0,
          width = 0,
          wo = {
            winblend = 10,
          },
        },
      },
    },
  },
  { "wakatime/vim-wakatime" },
  {
    "folke/which-key.nvim",
    opts = function(_, opts)
      opts.icons = { mappings = false }
      opts.spec[1] = util.filter(opts.spec[1], function(spec)
        if spec[1] == "<leader>gh" then
          spec[1] = "<leader>h"
        elseif spec[1] == "gs" then
          spec[1] = "gz"
        end

        return spec[1] ~= "gx"
      end)
    end,
  },
}
