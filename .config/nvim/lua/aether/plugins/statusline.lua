-- Set lualine as statusline
return {
    'nvim-lualine/lualine.nvim',
    event = "VeryLazy",
    config = function()
        require('lualine').setup {
            options = {
                section_separators = '', --override default of chevrons
            },
            sections = {
                lualine_a = {'mode'},
                lualine_b = { {'filename', path = 1} },
                lualine_c = {'lsp_status'},
                lualine_x = {'diagnostics'},
                lualine_y = {'branch', 'diff'},
                lualine_z = {'progress', 'location'}
            },
            winbar = {
                lualine_c = { function() return require('aether.breadcrumb').get() end },
            },
            inactive_winbar = {
                lualine_c = { function() return require('aether.breadcrumb').get() end },
            },
        }
    end
}
