return {
    'williamboman/mason-lspconfig.nvim',
    cond = vim.fn.filereadable('/etc/NIXOS') == 0,
    lazy = true,
}
