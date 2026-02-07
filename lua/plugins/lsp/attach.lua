-- LspAttach autocmd and global diagnostic configuration.
-- Called once from lspconfig.lua to set up everything.

local methods = vim.lsp.protocol.Methods

-- Global diagnostic config (set once, not per-buffer)
vim.diagnostic.config({
    virtual_text = {
        source = 'if_many',
        current_line = true,
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = '',
            [vim.diagnostic.severity.WARN] = '',
            [vim.diagnostic.severity.HINT] = '',
            [vim.diagnostic.severity.INFO] = '',
        },
        numhl = {
            [vim.diagnostic.severity.WARN] = 'WarningMsg',
            [vim.diagnostic.severity.ERROR] = 'ErrorMsg',
            [vim.diagnostic.severity.INFO] = 'DiagnosticInfo',
            [vim.diagnostic.severity.HINT] = 'DiagnosticHint',
        },
    },
    severity_sort = true,
})

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspAttach', { clear = true }),
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local bufnr = args.buf

        local nmap = function(keys, func, desc)
            if desc then
                desc = 'LSP: ' .. desc
            end
            vim.keymap.set('n', keys, func, { buffer = bufnr, desc = desc })
        end

        -- Enable builtin completion (autotrigger off, use <C-x><C-o>)
        if
            client
            and client.supports_method(methods.textDocument_completion)
        then
            vim.lsp.completion.enable(
                true,
                client.id,
                bufnr,
                { autotrigger = false }
            )
        end

        nmap('<C-s>', vim.lsp.buf.signature_help, 'Signature Documentation')

        -- Use telescope for LSP navigation
        local telescope_builtin = require('telescope.builtin')

        nmap(
            'grr',
            telescope_builtin.lsp_references,
            '[G]oto [R]eferences by telescope'
        )
        nmap(
            'gd',
            telescope_builtin.lsp_definitions,
            '[G]oto [D]efinitions by telescope'
        )
        nmap(
            'grt',
            telescope_builtin.lsp_type_definitions,
            '[G]oto Type Definitions by telescope'
        )
        nmap(
            'gI',
            telescope_builtin.lsp_implementations,
            '[G]oto [I]mplementations by telescope'
        )

        nmap('gO', function()
            telescope_builtin.lsp_document_symbols({
                symbols = {
                    'namespace',
                    'class',
                    'struct',
                    'enum',
                    'function',
                    'method',
                    'field',
                    'constructor',
                },
            })
        end, '[G]oto document [O]utline by telescope')

        nmap('gH', vim.lsp.buf.typehierarchy, '[G]oto type [H]ierarchy')

        nmap('<A-i>', function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end, 'Toggle inlay hint')

        nmap('<A-v>', function()
            vim.diagnostic.config({
                virtual_lines = not vim.diagnostic.config().virtual_lines,
            })
        end, 'Toggle virtual lines')

        nmap('[D', function()
            vim.diagnostic.jump({
                count = -vim.v.count1,
                severity = vim.diagnostic.severity.ERROR,
                wrap = false,
            })
        end, 'Jump to the previous Error diagnostic')

        nmap(']D', function()
            vim.diagnostic.jump({
                count = vim.v.count1,
                severity = vim.diagnostic.severity.ERROR,
                wrap = false,
            })
        end, 'Jump to the next Error diagnostic')

        -- Buffer-local :Format command
        vim.api.nvim_buf_create_user_command(bufnr, 'Format', function(_)
            vim.lsp.buf.format()
        end, { desc = 'Format current buffer with LSP' })
    end,
})
