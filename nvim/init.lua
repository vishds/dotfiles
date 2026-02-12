-- Options
vim.opt.nu = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.incsearch = true
vim.opt.hlsearch = false
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.scrolloff = 8
vim.opt.clipboard = 'unnamedplus'

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true
vim.opt.undodir = os.getenv("HOME") .. "/.local/share/nvim/undodir"

-- Setting the Title
vim.opt.title = true
vim.opt.titlelen = 0 -- no shortening
vim.opt.titlestring = 'nvim %{expand("%:p")}'

vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.signcolumn = "number"
vim.cmd("colorscheme gruvbox")

-- Remaps
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>fm", vim.lsp.buf.format)

-- LSP

vim.lsp.config["pylsp"] = {
    cmd = {"pylsp"},
    filetypes = {"python"},
    root_markers = {"pyproject.toml", ".git"},
    capabilities = {
        -- Use ruff for formatting and diagnostics
        textDocument = {
            formatting = false,
            diagnostic = false,
            publishDiagnostics = false,
            rangeFormatting = false,
        }
    },
    settings = {
        pylsp = {
            plugins = {
                autopep8 = {enabled = false},
                mccabe = {enabled = false},
                pycodestyle = {enabled = false},
                pyflakes = {enabled = false},
                yapf = {enabled = false},
            }
        }
    }
}

vim.lsp.config["ruff"] = {
    cmd = {"ruff", "server"},
    filetypes = {"python"},
    root_markers = {"pyproject.toml", ".git"},
}

vim.lsp.config["ty"] = {
    cmd = {"ty", "server"},
    filetypes = {"python"},
    root_markers = {"pyproject.toml", ".git"},
}

vim.lsp.config["typescript-language-server"] = {
    cmd = {"bunx", "typescript-language-server", "--stdio"},
    filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx",
    },
    root_markers = {"package.json", ".git"},
}

vim.lsp.enable("pylsp")
vim.lsp.enable("ruff")
vim.lsp.enable("ty")
vim.lsp.enable("typescript-language-server")

vim.diagnostic.config({virtual_lines = true})
