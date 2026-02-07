-- LSP Configuration
-- nvim-lspconfig is used as a config preset database (provides base cmd,
-- filetypes, root_markers via its lsp/*.lua files). Server-specific extras
-- like clangd's LspClangdSwitchSourceHeader are provided by its on_attach.
--
-- We layer our overrides on top via vim.lsp.config() and enable servers
-- with vim.lsp.enable().

local is_nixos = vim.fn.filereadable('/etc/NIXOS') == 1

return {
    'neovim/nvim-lspconfig',
    dependencies = {
        { 'williamboman/mason.nvim', optional = true },
        { 'williamboman/mason-lspconfig.nvim', optional = true },
    },
    config = function()
        local servers = require('plugins.lsp.servers')

        -- Global defaults for all LSP servers
        vim.lsp.config('*', {
            capabilities = {
                textDocument = {
                    completion = {
                        completionItem = {
                            snippetSupport = true,
                        },
                    },
                },
            },
        })

        -- Apply per-server overrides
        for server, conf in pairs(servers) do
            vim.lsp.config(server, conf)
        end

        -- Set up LspAttach autocmd and diagnostic config
        require('plugins.lsp.attach')

        -- mason-lspconfig.setup({}) auto-enables Mason-installed servers
        -- (automatic_enable = true by default) and provides :LspInstall
        if not is_nixos then
            local ok, mason_lspconfig = pcall(require, 'mason-lspconfig')
            if ok then
                mason_lspconfig.setup({})
            end
        end

        -- Always explicitly enable all configured servers.
        -- On Ubuntu this is redundant with mason-lspconfig but harmless.
        -- On NixOS this is the only way servers get enabled.
        vim.lsp.enable(vim.tbl_keys(servers))
    end,
}
