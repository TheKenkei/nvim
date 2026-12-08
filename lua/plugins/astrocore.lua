-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        foo = "fooscript",
      },
      filename = {
        [".foorc"] = "fooscript",
      },
      pattern = {
        [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      i = {
        ["<C-e>"] = { "<End>" },
        ["<A-j>"] = { "<Esc>:m .+1<CR>==gi", noremap = true, silent = true },
        ["<A-k>"] = { "<Esc>:m .-2<CR>==gi", noremap = true, silent = true },
        ["<C-s>"] = { "<Cmd>w<CR>" },
        ["<CA-s>"] = { "<Cmd>wa<CR>" },
      },
      v = {
        ["<Leader>ss"] = { [[y:<C-u>%s/<C-r>"//g<Left><Left>]] },
        ["<A-j>"] = { ":m '>+1<CR>gv=gv", noremap = true, silent = true },
        ["<A-k>"] = { ":m '<-2<CR>gv=gv", noremap = true, silent = true },
        ["<C-s>"] = { "<Cmd>w<CR>" },
        ["<CA-s>"] = { "<Cmd>wa<CR>" },
        ["<Leader>so"] = { "<Cmd>sort<CR>" },
      },
      n = {
        -- second key is the lefthand side of the map

        -- navigate buffer tabs
        ["L"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["H"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },

        ["<Leader>qa"] = {
          function() require("astrocore.buffer").close_all(true) end,
          desc = "Close all buffers except current",
        },
        ["<Leader>qh"] = {
          function() require("astrocore.buffer").close_left() end,
          desc = "Close all buffers to the left",
        },

        ["<Leader>ql"] = {
          function() require("astrocore.buffer").close_right() end,
          desc = "Close all buffers to the left",
        },

        ["<C-d>"] = {
          "<C-d>zz",
        },

        ["<C-f>"] = {
          "<C-f>zz",
        },

        ["<C-b>"] = {
          "<C-b>zz",
        },

        ["<C-u>"] = {
          "<C-u>zz",
        },
        ["<C-a>"] = { "ggVG" },
        ["<Leader>ss"] = { [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]] },
        ["<A-j>"] = { ":m .+1<CR>==", noremap = true, silent = true },
        ["<A-k>"] = { ":m .-2<CR>==", noremap = true, silent = true },
        ["<Leader><Leader>"] = { "<Cmd>Telescope lsp_document_symbols<CR>", noremap = true, silent = true },
        ["<A-/>"] = { "<Cmd>Telescope current_buffer_fuzzy_find<CR>", noremap = true, silent = true },
        ["<Leader>fc"] = { "<Cmd>Telescope lsp_dynamic_workspace_symbols<CR>", noremap = true, silent = true },
        ["<C-s>"] = { "<Cmd>w<CR>" },
        ["<CA-s>"] = { "<Cmd>wa<CR>" },
        ["<A-w>"] = {
          function() require("astrocore.buffer").close() end,
          desc = "Close all buffers except current",
        },
        ["]]"] = {
          function() require("delimited").goto_next() end,
        },

        ["[["] = {
          function() require("delimited").goto_prev() end,
        },

        ["<C-l>"] = { "<Cmd>TmuxNavigateRight<CR>" },
        ["<C-h>"] = { "<Cmd>TmuxNavigateLeft<CR>" },
        ["<C-k>"] = { "<Cmd>TmuxNavigateUp<CR>" },
        ["<C-j>"] = { "<Cmd>TmuxNavigateDown<CR>" },
        ["<A-q>"] = { "<Cmd>q<CR>" },
        ["<CA-q>"] = { "<Cmd>qa<CR>" },
      },
    },
  },
}
