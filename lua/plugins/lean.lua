return {
    'Julian/lean.nvim',
    lazy = true,
    event = { 'BufReadPre *.lean', 'BufNewFile *.lean' },

    -- lean.nvim manages its own LSP (leanls) internally.
    -- Keymaps and completion come from the global LspAttach autocmd.
    opts = {
        mappings = true,
    },
}
