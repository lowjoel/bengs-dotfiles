vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.mapleader = " "

vim.opt.clipboard = "unnamedplus"
vim.opt.gdefault = true
vim.opt.report = 999

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "monaqa/dial.nvim",
    config = function()
      local augend = require("dial.augend")

      vim.list_extend(require("dial.config").augends.group.default, {
        augend.constant.alias.bool,
        augend.constant.new({ elements = { "True", "False" } }),
        augend.constant.new({ elements = { "and", "or" } }),
      })
    end,
    keys = {
      {
        "<C-a>",
        "<Plug>(dial-increment)",
        mode = { "n", "x" },
      },
      {
        "<C-x>",
        "<Plug>(dial-decrement)",
        mode = { "n", "x" },
      },
      {
        "g<C-a>",
        "g<Plug>(dial-increment)",
        mode = { "n", "x" },
        remap = true,
      },
      {
        "g<C-x>",
        "g<Plug>(dial-decrement)",
        mode = { "n", "x" },
        remap = true,
      },
    },
  },
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
      },
      {
        "S",
        mode = { "n", "o", "x" },
        function()
          require("flash").treesitter()
        end,
      },
      {
        "r",
        mode = "o",
        function()
          require("flash").remote()
        end,
      },
      {
        "R",
        mode = { "o", "x" },
        function()
          require("flash").treesitter_search()
        end,
      },
    },
    opts = {
      highlight = {
        backdrop = false,
      },
      label = {
        after = false,
        before = true,
        rainbow = {
          enabled = true,
        },
        uppercase = false,
      },
      modes = {
        char = {
          autohide = true,
          config = function(opts)
            opts.jump_labels = vim.v.count == 0 and vim.fn.mode(true) == "n"
          end,
          highlight = {
            backdrop = false,
          },
          label = {
            exclude = "acdghijklrx",
          },
        },
        search = {
          enabled = true,
        },
      },
    },
  },
  {
    "chrishrb/gx.nvim",
    keys = {
      { "gX", "<cmd>Browse<cr>", desc = "Browse", mode = { "n", "x" } },
    },
    opts = {},
  },
  {
    "nvim-mini/mini.ai",
    event = "VeryLazy",
  },
  {
    "nvim-mini/mini.move",
    keys = function()
      local keys = {}

      for key, direction in pairs({
        h = "Left",
        j = "Down",
        k = "Up",
        l = "Right",
      }) do
        table.insert(keys, "<S-" .. direction .. ">")
        table.insert(keys, { "<M-" .. key .. ">", mode = "x" })
        table.insert(keys, {
          "<M-" .. key .. ">",
          function()
            require("mini.move").move_line(direction:lower())
          end,
          mode = "i",
        })
      end

      return keys
    end,
    opts = {
      mappings = {
        line_down = "<S-Down>",
        line_left = "<S-Left>",
        line_right = "<S-Right>",
        line_up = "<S-Up>",
      },
      options = {
        reindent_linewise = false,
      },
    },
  },
  {
    "nvim-mini/mini.operators",
    keys = {
      { "gR", desc = "Replace operator" },
      { "gR", desc = "Replace selection", mode = "x" },
      { "gRR", desc = "Replace line" },
      { "gs", desc = "Sort operator" },
      { "gs", desc = "Sort selection", mode = "x" },
      { "gss", desc = "Sort line" },
      { "gx", desc = "Exchange operator" },
      { "gx", desc = "Exchange selection", mode = "x" },
      { "gxx", desc = "Exchange line" },
    },
    opts = {
      exchange = {
        prefix = "gx",
      },
      replace = {
        prefix = "gR",
      },
      sort = {
        func = function(content)
          return MiniOperators.default_sort_func(content, {
            compare_fun = function(a, b)
              return vim.fn.tolower(a) < vim.fn.tolower(b)
            end,
          })
        end,
      },
    },
  },
  {
    "nvim-mini/mini.surround",
    keys = {
      "cz",
      "dz",
      "gzf",
      "gzF",
      "gzh",
      "gzn",
      "yz",
      { "yzz", "yz_", remap = true },
      { "z", ":<C-u>lua MiniSurround.add('visual')<cr>", mode = "x" },
    },
    opts = {
      mappings = {
        add = "yz",
        delete = "dz",
        find = "gzf",
        find_left = "gzF",
        highlight = "gzh",
        replace = "cz",
        update_n_lines = "gzn",
      },
    },
  },
  {
    "kevinhwang91/nvim-hlslens",
    keys = {
      { "/" },
      { "?" },
      {
        "n",
        "<cmd>execute('normal! ' . v:count1 . 'n')<cr><cmd>lua require('hlslens').start()<cr>",
      },
      {
        "N",
        "<cmd>execute('normal! ' . v:count1 . 'N')<cr><cmd>lua require('hlslens').start()<cr>",
      },
      { "*", "*<cmd>lua require('hlslens').start()<cr>" },
      { "#", "#<cmd>lua require('hlslens').start()<cr>" },
      {
        "g*",
        "g*<cmd>lua require('hlslens').start()<cr>",
        desc = "Search word forward",
      },
      {
        "g#",
        "g#<cmd>lua require('hlslens').start()<cr>",
        desc = "Search word backward",
      },
    },
    opts = {
      calm_down = true,
    },
  },
  {
    "chrisgrieser/nvim-spider",
    keys = vim
      .iter({ "b", "e", "ge", "w" })
      :map(function(key)
        return {
          key,
          "<cmd>lua require('spider').motion('" .. key .. "')<cr>",
          mode = { "n", "o", "x" },
        }
      end)
      :totable(),
  },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
    dependencies = "nvim-treesitter/nvim-treesitter-textobjects",
    event = "VeryLazy",
    opts = {
      ensure_installed = {
        "javascript",
        "json",
        "jsonc",
        "lua",
        "markdown",
        "tsx",
        "typescript",
        "yaml",
      },
      highlight = {
        enable = false,
      },
      incremental_selection = {
        enable = true,
        keymaps = {
          node_decremental = "V",
          node_incremental = "v",
        },
      },
      indent = {
        enable = true,
      },
    },
  },
  {
    "chrisgrieser/nvim-various-textobjs",
    keys = vim
      .iter({
        iS = { "inner", "subword" },
        aS = { "outer", "subword" },
        C = { "toNextClosingBracket" },
        Q = { "toNextQuotationMark" },
        gG = { "entireBuffer" },
        i_ = { "inner", "lineCharacterwise" },
        a_ = { "outer", "lineCharacterwise" },
        iv = { "inner", "value" },
        av = { "outer", "value" },
        ik = { "inner", "key" },
        ak = { "outer", "key" },
      })
      :map(function(lhs, textobj)
        return {
          lhs,
          "<cmd>lua require('various-textobjs')."
            .. textobj[#textobj]
            .. "("
            .. (#textobj == 2 and "'" .. textobj[1] .. "'" or "")
            .. ")<cr>",
          desc = table.concat(textobj, " "),
          mode = { "o", "x" },
        }
      end)
      :totable(),
    opts = {
      useDefaults = false,
    },
  },
  {
    "gbprod/substitute.nvim",
    keys = {
      {
        "x",
        function()
          require("substitute").operator()
        end,
      },
      {
        "xx",
        function()
          require("substitute").line()
        end,
      },
      {
        "X",
        function()
          require("substitute").eol()
        end,
      },
      {
        "x",
        function()
          require("substitute").visual()
        end,
        mode = "x",
      },
    },
    opts = {
      on_substitute = function()
        require("yanky.integration").substitute()
      end,
    },
  },
  {
    "kkharji/sqlite.lua",
    lazy = true,
  },
  {
    "Goose97/timber.nvim",
    ft = {
      "go",
      "lua",
      "typescript",
    },
    opts = {},
  },
  {
    "Wansmer/treesj",
    keys = {
      { "J", "<cmd>TSJToggle<cr>" },
    },
    opts = {
      max_join_length = 1000,
      use_default_keymaps = false,
    },
  },
  {
    "aaronik/treewalker.nvim",
    keys = {
      { "<C-A-h>", "<cmd>Treewalker SwapLeft<cr>" },
      { "<C-A-j>", "<cmd>Treewalker SwapDown<cr>" },
      { "<C-A-k>", "<cmd>Treewalker SwapUp<cr>" },
      { "<C-A-l>", "<cmd>Treewalker SwapRight<cr>" },
      { "<C-S-h>", "<cmd>Treewalker Left<cr>", mode = { "n", "x" } },
      { "<C-S-j>", "<cmd>Treewalker Down<cr>", mode = { "n", "x" } },
      { "<C-S-k>", "<cmd>Treewalker Up<cr>", mode = { "n", "x" } },
      { "<C-S-l>", "<cmd>Treewalker Right<cr>", mode = { "n", "x" } },
    },
  },
  {
    "vscode-neovim/vscode-multi-cursor.nvim",
    event = "VeryLazy",
  },
  {
    "svban/YankAssassin.vim",
    event = "VeryLazy",
  },
  {
    "gbprod/yanky.nvim",
    dependencies = "kkharji/sqlite.lua",
    keys = {
      { "p", "<Plug>(YankyPutAfter)", mode = { "n", "x" } },
      { "P", "<Plug>(YankyPutBefore)", mode = { "n", "x" } },
      { "gp", "<Plug>(YankyGPutAfter)", mode = { "n", "x" } },
      { "gP", "<Plug>(YankyGPutBefore)", mode = { "n", "x" } },
      { "[y", "<Plug>(YankyCycleForward)" },
      { "]y", "<Plug>(YankyCycleBackward)" },
      { "]p", "<Plug>(YankyPutIndentAfterLinewise)" },
      { "[p", "<Plug>(YankyPutIndentBeforeLinewise)" },
      { "]P", "<Plug>(YankyPutIndentAfterLinewise)" },
      { "[P", "<Plug>(YankyPutIndentBeforeLinewise)" },
      { ">p", "<Plug>(YankyPutIndentAfterShiftRight)" },
      { "<p", "<Plug>(YankyPutIndentAfterShiftLeft)" },
      { ">P", "<Plug>(YankyPutIndentBeforeShiftRight)" },
      { "<P", "<Plug>(YankyPutIndentBeforeShiftLeft)" },
      { "=p", "<Plug>(YankyPutAfterFilter)" },
      { "=P", "<Plug>(YankyPutBeforeFilter)" },
    },
    opts = {
      ring = {
        storage = "sqlite",
      },
      system_clipboard = {
        sync_with_ring = false,
      },
    },
  },
}, {
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})

vim.api.nvim_create_user_command("LazyPlugins", function()
  local plugins = vim
    .iter(require("lazy").plugins())
    :map(function(plugin)
      return plugin.name
    end)
    :totable()

  table.sort(plugins)

  print(table.concat(plugins, "\n"))
end, {})

vim.keymap.set("n", "[<space>", function()
  vim.fn.append(vim.fn.line(".") - 1, "")
end)

vim.keymap.set("n", "]<space>", function()
  ---@diagnostic disable-next-line: param-type-mismatch
  vim.fn.append(vim.fn.line("."), "")
end)

-- https://nanotipsforvim.prose.sh/keeping-your-register-clean-from-dd
vim.keymap.set("n", "dd", function()
  return vim.fn.getline(".") == "" and '"_dd' or "dd"
end, { expr = true })

for key, action in pairs({
  ["<C-r>"] = "redo",
  ["<leader>,"] = "workbench.action.showAllEditors",
  ["<leader>-"] = "workbench.action.splitEditorDown",
  ["<leader>/"] = "television.ToggleTextFinder",
  ["<leader><space>"] = "television.ToggleFileFinder",
  ["<leader>ca"] = "editor.action.codeAction",
  ["<leader>cr"] = "editor.action.rename",
  ["<leader>e"] = "workbench.action.toggleSidebarVisibility",
  ["<leader>ff"] = "workbench.action.quickOpen",
  ["<leader>fr"] = "workbench.action.showAllEditorsByMostRecentlyUsed",
  ["<leader>gw"] = "gitlens.gitCommands.switch",
  ["<leader>qq"] = "workbench.action.quit",
  ["<leader>wd"] = "workbench.action.closeEditorsInGroup",
  ["<leader>|"] = "workbench.action.splitEditor",
  ["<S-h>"] = "workbench.action.previousEditor",
  ["<S-l>"] = "workbench.action.nextEditor",
  gr = "editor.action.goToReferences",
  u = "undo",
}) do
  vim.keymap.set("n", key, function()
    require("vscode").action(action)
  end)
end

vim.keymap.set("x", "<leader>/", function()
  require("vscode").action("television.ToggleTextFinder")
end)

vim.keymap.set("n", "<leader>gf", function()
  require("vscode").eval_async([[
    vscode.window.createTerminal({
      env: {
        GIT_EDITOR: 'code'
      },
      location: vscode.TerminalLocation.Editor,
      shellArgs: ['--filter', vscode.workspace.asRelativePath(vscode.window.activeTextEditor.document.uri)],
      shellPath: 'lazygit'
    })
  ]])
end)

vim.keymap.set("n", "<leader>gg", function()
  require("vscode").eval_async([[
    vscode.window.createTerminal({
      env: {
        GIT_EDITOR: 'code'
      },
      location: vscode.TerminalLocation.Editor,
      shellPath: 'lazygit'
    })
  ]])
end)
