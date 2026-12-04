{
  pkgs,
  config,
  ...
}:

{
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    defaultEditor = true;
    extraLuaPackages = ps: [ ps.magick ];
    extraPackages = [ pkgs.imagemagick ];

    plugins = with pkgs.vimPlugins; [
      lazy-nvim
      (pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [
        p.nix
        p.kdl
        p.lua
        p.javascript
        p.css
        p.bash
        p.toml
        p.markdown
        p.markdown_inline
      ]))
    ];

    initLua =
      with config.lib.stylix.colors; # lua
      ''
        local api = vim.api
        local o = vim.opt
        local m = vim.keymap.set

        -- Basic settings
        o.title = true
        o.number = true
        o.relativenumber = true
        o.linebreak = true
        o.termguicolors = true
        o.autoindent = true
        o.smartindent = true
        o.breakindent = true
        o.copyindent = true
        o.expandtab = true
        o.undofile = true
        o.cindent = true
        o.smartcase = true
        o.ignorecase = true
        o.infercase = true
        o.showcmd = true
        o.cursorline = true
        o.signcolumn = "yes:1"
        o.clipboard = "unnamedplus"
        o.virtualedit = "block"
        o.shiftwidth = 2
        o.shiftwidth = 2
        o.cmdheight = 0
        o.numberwidth = 5
        o.scrolloff = 5
        o.laststatus = 3
        o.tabstop = 2
        o.list = true
        o.breakindentopt = { shift = 2, min = 4 }
        o.listchars = {
          eol = "¬",
          tab = "» ",
          trail = "~",
          extends = ">",
          precedes = "<",
        }
        o.updatetime = 300
        o.wildmode = "longest:full,full"
        o.foldmethod = "expr"
        o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        o.foldlevel = 99
        o.foldlevelstart = 99
        o.foldenable = true
        o.spell = false
        o.spelllang = { "ru", "en_us" }
        o.spelloptions = { "camel" }
        o.spellcapcheck = ""
        require("vim._core.ui2").enable()

        -- Maps
        vim.g.mapleader = " "

        m("n", "<TAB>", ":bn<CR>", { silent = true, noremap = true })
        m("n", "<S-TAB>", ":bp<CR>", { silent = true, noremap = true })
        m("n", "<leader>/", ":nohl<CR>", { silent = true, noremap = true })
        m("n", "<leader>fg", function()
          Snacks.picker.grep()
        end)
        m("n", "<leader>ff", function()
          Snacks.picker.smart()
        end)
        m("n", "<leader>fd", function()
          Snacks.picker.zoxide()
        end)
        m("n", "<leader>fu", function()
          Snacks.picker.undo()
        end)
        m("n", "<leader>gg", function()
          require("jujutsu").open()
        end, { silent = true, noremap = true })
        m("n", "<C-A-w>", function()
          Snacks.bufdelete.invisible()
        end)
        m("n", "gq", function()
          require("conform").format()
        end, { silent = true, noremap = true })
        m("n", "<leader>b", function()
          Snacks.picker.buffers()
        end, { desc = "Buffers" })
        m("n", "<leader>fb", ":Yazi toggle<CR>", { silent = true, noremap = true })
        m("n", "<leader>gb", "%", { silent = true, noremap = true })
        m("n", "<leader>r", ":%s/\\<<C-r><C-w>\\>//g<Left><Left>")
        m("n", "<PageDown>", "<S-}>zz")
        m("n", "<PageUp>", "<S-{>zz")
        m("v", "<PageDown>", "<S-}>zz")
        m("v", "<PageUp>", "<S-{>zz")
        m("i", "<C-H>", "<C-w>", { silent = true, noremap = true })
        m({ "n", "v" }, "<leader>h", "^")
        m({ "n", "v" }, "<leader>l", "$")
        m("n", "<leader>cpf", function()
          local filePath = vim.fn.expand("%:~")
          vim.fn.setreg("+", filePath)
          print("File path copied to clipboard: " .. filePath)
        end)

        -- Statusline settings
        statusline = function()
          local modes = {
            n = "NORMAL",
            i = "INSERT",
            v = "VISUAL",
            V = "V-LINE",
            ["\22"] = "V-BLOCK",
            R = "REPLACE",
            c = "COMMAND",
            t = "TERMINAL",
          }

          local m = modes[api.nvim_get_mode().mode] or "UNKNOWN"
          local sf = string.format

          local function get_git_branch()
            local branch = vim.b.gitsigns_head
            if branch and branch ~= "" then
              return "  " .. branch .. " "
            end
            return ""
          end

          return table.concat({
            sf("  %s ", m),
            sf(" %s ", vim.fn.expand("%:p:h:t") .. "/" .. vim.fn.expand("%:t")),
            "%m",
            get_git_branch(),
            "%=",
            " %{&fenc} ",
            " %l:%c  ",
            " %P ",
          })
        end

        o.statusline = "%!v:lua.statusline()"

        -- Diagnostics
        local sev = vim.diagnostic.severity
        vim.diagnostic.config({
          signs = {
            text = {
              [sev.ERROR] = " ",
              [sev.WARN] = " ",
              [sev.INFO] = " ",
              [sev.HINT] = " ",
            },

            linehl = {
              [sev.ERROR] = "DiagnosticLineError",
              [sev.WARN] = "DiagnosticLineWarn",
              [sev.INFO] = "DiagnosticLineInfo",
              [sev.HINT] = "DiagnosticLineHint",
            },

            numhl = {
              [sev.ERROR] = "DiagnosticSignError",
              [sev.WARN] = "DiagnosticSignWarn",
              [sev.INFO] = "DiagnosticSignInfo",
              [sev.HINT] = "DiagnosticSignHint",
            },
          },
        })

        -- Spellcheck
        local group = api.nvim_create_augroup("SpellCheck", { clear = true })

        api.nvim_create_autocmd("FileType", {
          group = group,
          pattern = {
            "markdown",
            "text",
            "gitcommit",
          },
          callback = function()
            vim.opt_local.spell = true
          end,
        })

        -- Plugins
        local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
        o.rtp:prepend(lazypath)

        require("lazy").setup({
          performance = {
            reset_packpath = false,
          },

          spec = {
            { "nvim-tree/nvim-web-devicons" },

            {
              "saghen/blink.cmp",
              dependencies = { "saghen/blink.lib" },
              opts = {
                keymap = {
                  preset = "enter",
                  ["<C-b>"] = { "scroll_documentation_up", "fallback" },
                  ["<C-f>"] = { "scroll_documentation_down", "fallback" },
                  ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
                  ["<C-e>"] = { "hide", "fallback" },
                  ["<CR>"] = { "accept", "fallback" },
                  ["<Tab>"] = { "snippet_forward", "fallback" },
                  ["<S-Tab>"] = { "snippet_backward", "fallback" },
                },

                completion = {
                  keyword = { range = "full" },
                  documentation = { auto_show = true, auto_show_delay_ms = 500 },
                  menu = {
                    draw = {
                      columns = {
                        { "label", "label_description", gap = 1 },
                        { "kind_icon", "kind" },
                      },
                    },
                  },
                },

                sources = {
                  default = { "lsp", "path", "snippets", "buffer" },
                },

                snippets = { preset = "luasnip" },
              },
            },

            {
              "rachartier/tiny-inline-diagnostic.nvim",
              event = "VeryLazy",
              priority = 1000,
              opts = {
                preset = "classic",

                hi = {
                  error = "DiagnosticError", -- Highlight for error diagnostics
                  warn = "DiagnosticWarn", -- Highlight for warning diagnostics
                  info = "DiagnosticInfo", -- Highlight for info diagnostics
                  hint = "DiagnosticHint", -- Highlight for hint diagnostics
                  arrow = "NonText", -- Highlight for the arrow pointing to diagnostic
                  background = "CursorLine", -- Background highlight for diagnostics
                  mixing_color = "Normal", -- Color to blend background with (or "None")
                },
              },
            },

            {
              "dont-be-evil-company/jujutsu.nvim",
              lazy = true,
              dependencies = { "sindrets/diffview.nvim" },
              keys = {
                {
                  "<leader>gg",
                  function()
                    require("jujutsu").open()
                  end,
                  desc = "Jujutsu",
                },
              },
              opts = {
                kind = "floating",
              },
            },

            {
              "3rd/image.nvim",
              build = false,
              opts = {
                processor = "magick_cli",
              },
            },

            {
              "OXY2DEV/markview.nvim",
              lazy = false,
            },

            {
              "obsidian-nvim/obsidian.nvim",
              version = "*",
              opts = {
                legacy_commands = false,

                ui = {
                  enable = false,
                },

                workspaces = {
                  {
                    name = "main",
                    path = "~/Downloads/Repository/Notes",
                  },
                },

                templates = {
                  folder = "templates",
                  date_format = "%Y-%m-%d",
                  time_format = "%H:%M",
                },

                daily_notes = {
                  folder = "daily",
                  date_format = "%Y-%m-%d",
                  template = "dailyTemplate.md",
                },

                callbacks = {
                  enter_note = function()
                    local m = function(lhs, rhs, desc, mode)
                      vim.keymap.set(mode or "n", lhs, rhs, {
                        buffer = true,
                        desc = desc,
                      })
                    end

                    m("<leader>fo", "<cmd>Obsidian<cr>")
                    m("<leader>ff", "<cmd>Obsidian quick_switch<cr>")
                    m("<leader>fg", "<cmd>Obsidian search<cr>")
                    m("<leader>ft", "<cmd>Obsidian template<cr>")
                  end,
                },
              },
            },

            -- {
            --   "folke/trouble.nvim",
            --   opts = {},
            --   cmd = "Trouble",
            -- },

            {
              "aveplen/ruscmd.nvim",
              event = "VeryLazy",
              opts = {},
            },

            {
              "danilamihailov/beacon.nvim",
              event = "VeryLazy",
              opts = {},
            },

            {
              "nvim-mini/mini.notify",
              event = "VeryLazy",
              opts = {
                window = {
                  config = function()
                    local has_statusline = vim.o.laststatus > 0
                    local pad = vim.o.cmdheight + (has_statusline and 2 or 0)
                    return {
                      anchor = "SE",
                      col = vim.o.columns,
                      row = vim.o.lines - pad,
                      border = "none",
                    }
                  end,
                  winblend = 95,
                },
              },
            },

            {
              "wurli/contextindent.nvim",
              event = "VeryLazy",
              opts = { pattern = "*" },
              dependencies = { "nvim-treesitter/nvim-treesitter" },
            },

            {
              "glacambre/firenvim",
              build = ":call firenvim#install(0)",
              config = function()
                vim.g.firenvim_config = {
                  globalSettings = { alt = "all" },
                  localSettings = {
                    [".*"] = {
                      takeover = "never",
                    },
                  },
                }
              end,
            },

            {
              "HiPhish/rainbow-delimiters.nvim",
              config = function()
                local rainbow_delimiters = require("rainbow-delimiters")
                vim.g.rainbow_delimiters = {
                  strategy = {
                    [""] = rainbow_delimiters.strategy["global"],
                    vim = rainbow_delimiters.strategy["local"],
                  },
                  query = {
                    [""] = "rainbow-delimiters",
                    lua = "rainbow-blocks",
                  },
                  priority = {
                    [""] = 110,
                    lua = 210,
                  },
                  highlight = {
                    "RainbowDelimiterRed",
                    "RainbowDelimiterYellow",
                    "RainbowDelimiterBlue",
                    "RainbowDelimiterOrange",
                    "RainbowDelimiterGreen",
                    "RainbowDelimiterViolet",
                    "RainbowDelimiterCyan",
                  },
                }
              end,
            },

            {
              "nvim-treesitter/nvim-treesitter",
              lazy = false,
              build = ":TSUpdate",

              dependencies = {
                "neovim-treesitter/treesitter-parser-registry",
              },

              config = function()
                require("nvim-treesitter").setup()

                vim.api.nvim_create_autocmd("FileType", {
                  pattern = { "lua", "nix", "json", "css", "bash", "kdl" },
                  callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                  end,
                })
              end,
            },

            {
              "m-demare/hlargs.nvim",
              event = "VeryLazy",
              opts = {
                color = "#${base0C}",
              },
            },

            {
              "mikavilpas/yazi.nvim",
              version = "*",
              event = "VeryLazy",
              dependencies = {
                { "nvim-lua/plenary.nvim", lazy = true },
              },
              opts = {
                open_for_directories = false,
              },
            },

            {
              "nvim-mini/mini.pairs",
              event = "VeryLazy",
              config = true,
            },

            {
              "nvim-mini/mini.surround",
              event = "VeryLazy",
              opts = {},
            },

            {
              "folke/snacks.nvim",
              priority = 1000,
              lazy = false,
              opts = {
                indent = {
                  enabled = true,
                },

                picker = {
                  enabled = true,

                  layout = {
                    preset = "default",

                    layout = {
                      box = "vertical",
                      backdrop = false,
                      row = -1,
                      width = 0,
                      height = 0.6,
                      border = "top",
                      title = " {title} {live} {flags}",
                      title_pos = "left",
                      {
                        box = "horizontal",

                        {
                          win = "list",
                          border = "none",
                        },

                        {
                          win = "preview",
                          title = "{preview}",
                          width = 0.5,
                          border = "left",
                        },
                      },

                      {
                        win = "input",
                        height = 1,
                        border = "none",
                      },
                    },
                  },

                  sources = {
                    zoxide = {},
                  },
                },
              },
            },

            {
              "jmbuhr/otter.nvim",
              opts = {
                lsp = {
                  diagnostic_update_events = { "BufWritePost" },
                  root_dir = function(_, bufnr)
                    return vim.fs.root(bufnr or 0, {
                      ".git",
                      "_quarto.yml",
                      "package.json",
                    }) or vim.fn.getcwd(0)
                  end,
                },

                buffers = {
                  set_filetype = true,
                  write_to_disk = false,
                  preambles = {},
                  postambles = {},
                  ignore_pattern = {
                    python = "^(%s*[%%!].*)",
                  },
                },

                handle_leading_whitespace = true,
                extensions = {},
                debug = false,
                verbose = {
                  no_code_found = false,
                },
              },

              config = function(_, opts)
                require("otter").setup(opts)

                vim.api.nvim_create_autocmd("FileType", {
                  pattern = { "nix", "markdown" },
                  callback = function()
                    require("otter").activate()
                  end,
                })
              end,
            },

            {
              "neovim/nvim-lspconfig",
              event = { "BufReadPre", "BufNewFile" },
              config = function()
                local enable = vim.lsp.enable

                local flake_path = "$XDG_CONFIG_HOME/nixos-touka/"

                enable("nixd", {
                  cmd = { "nixd" },
                  filetypes = { "nix" },
                  root_markers = { "flake.nix", ".git" },
                  single_file_support = true,
                  settings = {
                    nixd = {
                      nixpkgs = {
                        expr = "import <nixpkgs> { }",
                      },
                      formatting = {
                        command = { "nixfmt" },
                      },
                      options = {
                        nixos = {
                          expr = string.format(
                            '(builtins.getFlake ("git+file://%s")).nixosConfigurations.think.options',
                            flake_path
                          ),
                        },

                        home_manager = {
                          expr = string.format(
                            '(builtins.getFlake "git+file://%s").nixosConfigurations.think.options.home-manager.users.type.getSubOptions []',
                            flake_path
                          ),
                        },
                      },
                    },
                  },
                })

                enable("lua_ls", {
                  capabilities = capabilities,
                  on_init = function(client)
                    if client.workspace_folders then
                      local path = client.workspace_folders[1].name
                      if
                        path ~= vim.fn.stdpath("config")
                        and (
                          vim.loop.fs_stat(path .. "/.luarc.json")
                          or vim.loop.fs_stat(path .. "/.luarc.jsonc")
                        )
                      then
                        return
                      end
                    end

                    client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
                      runtime = {
                        version = "LuaJIT",
                      },

                      workspace = {
                        checkThirdParty = false,
                        library = {
                          vim.env.VIMRUNTIME,
                        },
                      },
                    })
                  end,
                  settings = {
                    Lua = {},
                  },
                })
              end,
            },

            {
              "stevearc/conform.nvim",
              event = "VeryLazy",
              opts = {
                formatters_by_ft = {
                  nix = { "nixfmt" },
                  lua = { "stylua" },
                  html = { "prettierd" },
                  css = { "prettierd" },
                  javascript = { "prettierd" },
                  json = { "prettierd" },
                  -- go = { "gofmt" },
                },
              },
            },

            {
              "lewis6991/gitsigns.nvim",
              event = "VeryLazy",
              opts = {
                current_line_blame = true,
              },
            },

            {
              "L3MON4D3/LuaSnip",
              event = "VeryLazy",
              dependencies = {
                "rafamadriz/friendly-snippets",
              },
              version = "v2.*",
              config = function()
                require("luasnip.loaders.from_vscode").lazy_load()
              end,
            },

            {
              "echasnovski/mini.cursorword",
              event = "VeryLazy",
              version = false,

              opts = {
                delay = 100,
              },
            },

            {
              "echasnovski/mini.hipatterns",
              event = "VeryLazy",
              version = false,
              opts = function()
                local hipatterns = require("mini.hipatterns")

                return {
                  highlighters = {
                    hex_color = hipatterns.gen_highlighter.hex_color(),
                  },
                }
              end,
            },

            {
              "echasnovski/mini.splitjoin",
              event = "VeryLazy",
              version = false,

              opts = {
                mappings = {
                  toggle = "gS",
                },

                join = {
                  hooks_post = {},
                },
              },
            },

            {
              "RRethy/base16-nvim",
              config = function()
                require("base16-colorscheme").with_config({
                  indentblankline = true,
                  notify = true,
                  ts_rainbow = true,
                  illuminate = true,
                  dapui = true,
                })

                require("base16-colorscheme").setup({
                  base00 = "#${base00}",
                  base01 = "#${base01}",
                  base02 = "#${base02}",
                  base03 = "#${base03}",
                  base04 = "#${base04}",
                  base05 = "#${base05}",
                  base06 = "#${base06}",
                  base07 = "#${base07}",
                  base08 = "#${base08}",
                  base09 = "#${base09}",
                  base0A = "#${base0A}",
                  base0B = "#${base0B}",
                  base0C = "#${base0C}",
                  base0D = "#${base0D}",
                  base0E = "#${base0E}",
                  base0F = "#${base0F}",
                })
              end,
            },
          },
        })

        -- Correct colors
        local hi = vim.api.nvim_set_hl

        hi(0, "RainbowDelimiterRed", { fg = "#${base08}" })
        hi(0, "RainbowDelimiterYellow", { fg = "#${base09}" })
        hi(0, "RainbowDelimiterBlue", { fg = "#${base0D}" })
        hi(0, "RainbowDelimiterOrange", { fg = "#${base0A}" })
        hi(0, "RainbowDelimiterGreen", { fg = "#${base0B}" })
        hi(0, "RainbowDelimiterViolet", { fg = "#${base0E}" })
        hi(0, "RainbowDelimiterCyan", { fg = "#${base0C}" })

        hi(0, "StatusLine", { bg = "#${base00}" })
        hi(0, "WinSeparator", { fg = "#${base03}" })
        hi(0, "LineNr", { fg = "#${base03}" })
        hi(0, "CodeBlock", { bg = "#${base00}" })
        hi(0, "Dash", { bg = "#${base00}", bold = true })
        hi(0, "ZenBg", { bg = "#${base00}" })

        hi(0, "FloatBorder", { fg = "#${base03}" })
        hi(0, "NeogitFloatBorder", { fg = "#${base03}" })
        hi(0, "IndentLine", { fg = "#${base03}" })
        hi(0, "IndentLineCurrent", { fg = "#${base04}" })
      '';
  };
}
