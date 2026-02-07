return {
    'williamboman/mason.nvim',
    -- Mason downloads pre-built binaries that fail on NixOS.
    -- On NixOS, LSP servers are installed via nix and already on PATH.
    cond = vim.fn.filereadable('/etc/NIXOS') == 0,
    lazy = true,
    opts = {
        PATH = 'append',
    },
}
