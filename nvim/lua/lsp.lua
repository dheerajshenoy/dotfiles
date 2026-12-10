-- settings applied to every server
vim.lsp.config("*", {
    capabilities = vim.lsp.protocol.make_client_capabilities(),
})

-- per-server overrides, merged with lspconfig's defaults
vim.lsp.config("clangd", {
    cmd = { "clangd", "--background-index", "--clang-tidy",
        "--header-insertion=never", "-j=4", "--pch-storage=memory" },
})

vim.lsp.config("lua_ls", {
    settings = { Lua = { diagnostics = { globals = { "vim" } } } },
})

vim.lsp.config("pyright", {
    settings = { python = { analysis = { typeCheckingMode = "off" } } },
})

-- LaTeX LSP
vim.lsp.config("texlab", {
    settings = {
        texlab = {
            build = {
                executable = "latexmk",
                args = { "-pdf", "-interaction=nonstopmode", "-synctex=1", "%f" },
                onSave = true,
            },
            forwardSearch = {
                executable = "lektra",
                args = { "--synctex-forward", "%l:1:%f", "%p" },
            },
        },
    },
})

vim.lsp.config("rust_analyzer", {
    settings = {
        cargo = { allFeatures = true },
        checkOnSave = { command = "clippy" },
    }
})

vim.lsp.config("typescript-language-server", {
    cmd = { "typescript-language-server", "--stdio" },
})


vim.lsp.enable({ "clangd", "lua_ls", "pyright", "texlab", "rust_analyzer", "typescript-language-server" })
