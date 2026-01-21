-- https://www.khuedoan.com/posts/minimal-neovim-setup-from-scratch
-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Current Directory; global function
function _G.get_oil_winbar()
  local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
  local dir = require("oil").get_current_dir(bufnr)
  if dir then
    return vim.fn.fnamemodify(dir, ":~")
  else
    -- If there is no current directory (e.g. over ssh), just show the buffer name
    return vim.api.nvim_buf_get_name(0)
  end
end

-- Setup lazy.nvim
require("lazy").setup({
  -- Fuzzy Finder
  {
    "https://github.com/junegunn/fzf.vim",
    dependencies = {
      "https://github.com/junegunn/fzf",
    },
    keys = {
      { "<Leader><Leader>", "<Cmd>Files<CR>", desc = "Find files" },
      { "<Leader>,", "<Cmd>Buffers<CR>", desc = "Find buffers" },
      { "<Leader>/", "<Cmd>Rg<CR>", desc = "Search project" },
    },
  },

  -- Oil for File Searching
  {
    "https://github.com/stevearc/oil.nvim",
    config = function()
      require("oil").setup({
        win_options = {
          winbar = "%!v:lua.get_oil_winbar()",
        },
      })
    end,
    keys = {
      { "-", "<Cmd>Oil<CR>", desc = "Browse files from here" },
    },
  },

  -- Auto-comment with gc
  {
    "https://github.com/numToStr/Comment.nvim",
    event = "VeryLazy", -- Special lazy.nvim event for things that can load later and are not important for the initial UI
    config = function()
      require("Comment").setup()
    end,
  },

  -- Start with your cursor wherever it left off
  {
    "https://github.com/farmergreg/vim-lastplace",
    event = "BufReadPost",
  },

  -- Show indent level
  {
    "https://github.com/lukas-reineke/indent-blankline.nvim",
    event = { "VeryLazy" },
    config = function()
      require("ibl").setup()
    end,
  },

  -- Better status line
  {
    "https://github.com/nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    config = function()
      require("lualine").setup()
    end,
  },

  -- Colortheme with OneDark https://github.com/navarasu/onedark.nvim
  {
    "navarasu/onedark.nvim",
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      require('onedark').setup {
        style = 'deep' -- dark darker cool deep warm warmer
      }
      -- Enable theme
      require('onedark').load()
    end
  },

  -- Trim trailing whitespace on save
  {
    "cappyzawa/trim.nvim",
    config = function()
      require("trim").setup({
        highlight = true,
        highlight_bg = 'red',
        highlight_ctermbg = 'red',
        ft_blocklist = {"markdown"}
      })
    end
  },

  -- Copilot for Neovim
  {
    "github/copilot.vim"
  },

  -- Copilot Chat for chat stuff
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = {
      { "nvim-lua/plenary.nvim", branch = "master" },
    },
    build = "make tiktoken",
    opts = {
      auto_insert_mode = true
    }
  },

  -- Check for updates
  checker = { enabled = true }
})
