-- Per-server configuration overrides for vim.lsp.config.
-- nvim-lspconfig provides base configs (cmd, filetypes, root_markers);
-- these tables are merged on top.

local global_tblgen_compile_commands =
    vim.fs.normalize('~/llvm/llvm-build/tablegen_compile_commands.yml')

return {
    lua_ls = {
        settings = {
            Lua = {
                workspace = { checkThirdParty = false },
                telemetry = { enable = false },
                diagnostics = {
                    globals = { 'vim' },
                },
            },
        },
    },

    hls = {
        filetypes = {
            'haskell',
            'lhaskell',
            'cabal',
        },
        settings = {
            haskell = {
                formattingProvider = 'fourmolu',
            },
        },
    },

    clangd = {
        cmd = {
            'clangd',
            '--clang-tidy',
            '--completion-style=detailed',
            '--function-arg-placeholders',
            '--header-insertion=never',
            '--enable-config',
            '--malloc-trim',
        },
    },

    -- pyre = {},
    pyright = {},

    rust_analyzer = {
        settings = {
            diagnostic = {
                enabled = true,
            },
        },
    },

    tblgen_lsp_server = {
        cmd = {
            'tblgen-lsp-server',
            '--tablegen-compilation-database=tablegen_compile_commands.yml',
            '--tablegen-compilation-database='
                .. global_tblgen_compile_commands,
        },
    },

    mlir_lsp_server = {},

    ts_ls = {},
}
