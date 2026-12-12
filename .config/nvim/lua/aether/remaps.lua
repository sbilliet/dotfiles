local tscope = require 'telescope.builtin'
local dap = require 'dap'
local dap_ui = require 'dapui'
local dap_ui_widgets = require 'dap.ui.widgets'
local gitsigns = require 'gitsigns'
local atu = require 'aether.utils'
local blink = require 'blink.cmp'

-- Lists of keys for all plugins that we're using
local keymap = {
    ['Nvim'] = {
        {
            key='<C-`>',
            mode={'n','t'},
            func=atu.toggle_terminal,
            opts={
                desc="Toggle terminal",
            }
        },
        {
            key='n',
            mode='n',
            func="nzz",
            opts={
                desc="Goto next occurence",
            }
        },
        {
            key='N',
            mode='n',
            func="Nzz",
            opts={
                desc="Goto prev occurence",
            }
        },
        {
            key='J',
            mode='n',
            func="mzJ`z",
            opts={
                desc="Join with line below",
            }
        },
        --Navigate around in the quickfix list
        --Usage: e.g. Telescope pickers <C-q> to add results to qflist
        {
            key='<leader>qd',
            mode='n',
            func=vim.diagnostic.setqflist,
            opts={
                desc="[Q]uickfix list - [D]iagnostics",
            }
        },
        {
            key='<M-j>',
            mode='n',
            func="<cmd>cnext<CR>",
            opts={
                desc="Goto next in quickfix list",
            }
        },
        {
            key='<M-k>',
            mode='n',
            func="<cmd>cprev<CR>",
            opts={
                desc="Goto prev in quickfix list",
            }
        },
        {
            key='<CS-E>',
            mode='n',
            func="<cmd>Lexplore<CR>",
            opts={
                desc="Toggle netrw explorer",
            }
        },
        {
            key='<C-j>',
            mode='n',
            func=atu.super_j,
            opts={
                desc="Super next",
            }
        },
        {
            key='<C-k>',
            mode='n',
            func=atu.super_k,
            opts={
                desc="Super prev",
            }
        },
    },

    ["TScope"] = {
        {
            key={'<CS-F>', '<leader>sif'},
            mode='n',
            func=atu.find_in_files,
            opts={
                desc="[s]earch [i]n [f]iles",
            }
        },
        {
            key={'<C-;>', '<leader>sd'},
            mode='n',
            func=atu.quick_open,
            opts={
                desc="[s]earch [d]ir",
            }
        },
        {
            key={'<S-Tab>', '<leader>so'},
            mode='n',
            func=tscope.oldfiles,
            opts={
                desc="[s]earch [o]ld files",
            }
        },
        {
            key={'<C-Tab>', '<leader>sb'},
            mode='n',
            func=tscope.buffers,
            opts={
                desc="[s]earch [b]uffers",
            }
        },
        {
            key={'<CS-Insert>', '<leader>sr'},
            mode='n',
            func=tscope.registers,
            opts={
                desc="[s]earch [r]egisters",
            }
        },
        {
            key={'<CS-P>', '<leader>sm'},
            mode='n',
            func=tscope.keymaps,
            opts={
                desc="[s]earch key [m]aps",
            }
        },
        {
            key={'<F1>', '<leader>sh'},
            mode='n',
            func=tscope.help_tags,
            opts={
                desc="[s]earch [h]elp",
            }
        },
    },

    ['Cmp'] = {
        {
            key='<C-d>',
            mode={'i', 'c'},
            func=blink.scroll_documentation_up,
            opts={
                desc="Scroll docs up",
            }
        },
        {
            key='<C-f>',
            mode={'i', 'c'},
            func=blink.scroll_documentation_down,
            opts={
                desc="Scroll docs down",
            }
        },
        {
            key='<C-Space>',
            mode={'i', 'c'},
            func=blink.show,
            opts={
                desc="Trigger completion",
            }
        },
        {
            key='<C-e>',
            mode={'i', 'c'},
            func=atu.blink_try_hide,
            opts={
                desc="Abort completion",
            }
        },
        {
            key='<Tab>',
            mode={'i', 'c'},
            func=function() return atu.super_tab() end,
            opts={
                desc="Super tab",
                expr=true,
            }
        },
        {
            key='<Enter>',
            mode={'i', 'c'},
            func=function() return atu.super_enter() end,
            opts={
                desc="Super enter",
                expr=true,
            }
        },
        {
            key={'<C-j>'},
            mode={'i', 'c'},
            func=atu.blink_select_next,
            opts={
                desc="Autocompletions select next item",
            }
        },
        {
            key={'<C-k>'},
            mode={'i', 'c'},
            func=atu.blink_select_prev,
            opts={
                desc="Autocompletions select prev item",
            }
        },
    },

    ['Lsp'] = {
        {
            key='<F2>',
            mode='n',
            func=vim.lsp.buf.rename,
            opts={
                desc="Rename",
            }
        },
        {
            key='<F3>',
            mode='n',
            func=vim.lsp.buf.format,
            opts={
                desc="Buffer format",
            }
        },
        {
            key='<C-h>',
            mode='n',
            func=vim.lsp.buf.hover,
            opts={
                desc="Hover",
            }
        },
        {
            key='<C-.>',
            mode='n',
            func=vim.lsp.buf.code_action,
            opts={
                desc="Code action",
            }
        },
        {
            key='<F12>',
            mode='n',
            func=tscope.lsp_definitions,
            opts={
                desc="Goto definition",
            }
        },
        {
            key='<M-F12>',
            mode='n',
            func=atu.peek_definition,
            opts={
                desc="Peek definition",
            }
        },
        {
            key='<S-F12>',
            mode='n',
            func=tscope.lsp_references,
            opts={
                desc="Goto references",
            }
        },
        {
            key='<C-F12>',
            mode='n',
            func=vim.lsp.buf.implementation,
            opts={
                desc="Goto implementations",
            }
        },
        {
            key='<C-,>',
            mode='n',
            func=tscope.lsp_dynamic_workspace_symbols,
            opts={
                desc="Search Symbols",
            }
        },
        {
            key='<C-k><C-o>',
            mode='n',
            func=atu.switch_source_header,
            opts={
                desc="Toggle source/header",
            }
        },
    },

    ['Dap'] = {
        {
            key={'<F5>', "<leader>dc"},
            mode='n',
            func=atu.dap_launch,
            opts={
                desc="[d]ebug [c]ontinue",
            }
        },
        {
            key={'<F10>', "<leader>dO"},
            mode='n',
            func=dap.step_over,
            opts={
                desc="[d]ebug step [O]ver",
            }
        },
        {
            key={'<F11>', "<leader>di"},
            mode='n',
            func=dap.step_into,
            opts={
                desc="[d]ebug step [i]nto",
            }
        },
        {
            key={'<S-F11>', "<leader>do"},
            mode='n',
            func=dap.step_out,
            opts={
                desc="[d]ebug step [o]ut",
            }
        },
        {
            key={'<F9>', "<leader>db"},
            mode='n',
            func=dap.toggle_breakpoint,
            opts={
                desc="[d]ebug toggle [b]reakpoint",
            }
        },
        {
            key={'<M-F9>', "<leader>dB"},
            mode='n',
            func=function() dap.set_breakpoint(vim.fn.input('Breakpoint condition: ')) end,
            opts={
                desc="[d]ebug [B]reakpoint (conditional)",
            }
        },
        {
            key={'<C-F10>', '<leader>dC'},
            mode='n',
            func=dap.run_to_cursor,
            opts={
                desc="[d]ebug run to [C]ursor",
            }
        },
        {
            key={'<S-F5>', '<leader>dt'},
            mode='n',
            func=dap.terminate,
            opts={
                desc="[d]ebug [t]erminate",
            }
        },
        {
            key='<leader>dl',
            mode='n',
            func=dap.run_last,
            opts={
                desc="[d]ebug run [l]ast",
            }
        },
        {
            key={'<CM-Break>','<leader>dp'},
            mode='n',
            func=dap.pause,
            opts={
                desc="[d]ebug [p]ause",
            }
        },
        {
            key='<leader>dw',
            mode='n',
            func=dap_ui_widgets.hover,
            opts={
                desc="[d]ebug [w]idgets",
            }
        },
        {
            key='<leader>du',
            mode='n',
            func=dap_ui.toggle,
            opts={
                desc="[d]ebug toggle [u]i",
            }
        },
    },

    ['Git'] = {
        --Actions (prefix <leader>g = git, subkeys match git CLI verbs)
        {
            key='<leader>ga',
            mode='n',
            func=gitsigns.stage_hunk,
            opts={
                desc="[g]it [a]dd hunk",
            }
        },
        {
            key='<leader>ga',
            mode='v',
            func=function() gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
            opts={
                desc="[g]it [a]dd hunk",
            }
        },
        {
            key='<leader>gA',
            mode='n',
            func=gitsigns.stage_buffer,
            opts={
                desc="[g]it [A]dd buffer"
            }
        },
        {
            key='<leader>gr',
            mode='n',
            func=gitsigns.reset_hunk,
            opts={
                desc="[g]it [r]estore hunk",
            }
        },
        {
            key='<leader>gr',
            mode='v',
            func=function() gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') }) end,
            opts={
                desc="[g]it [r]estore hunk",
            }
        },
        {
            key='<leader>gR',
            mode='n',
            func=gitsigns.reset_buffer,
            opts={
                desc="[g]it [R]estore buffer"
            }
        },
        {
            key='<leader>gp',
            mode='n',
            func=gitsigns.preview_hunk,
            opts={
                desc="[g]it [p]review hunk"
            }
        },
        {
            key='<leader>gpi',
            mode='n',
            func=gitsigns.preview_hunk_inline,
            opts={
                desc="[g]it [p]review hunk [i]nline"
            }
        },
        {
            key='<leader>gb',
            mode='n',
            func=function() gitsigns.blame_line({ full = true }) end,
            opts={
                desc="[g]it [b]lame"
            }
        },
        {
            key='<leader>gd',
            mode='n',
            func=atu.gitsigns_diff_inline,
            opts={
                desc="[g]it [d]iff inline"
            }
        },
        {
            key='<leader>gD',
            mode='n',
            func=gitsigns.diffthis,
            opts={
                desc="[g]it [D]iff split"
            }
        },
        {
            key='<leader>gs',
            mode='n',
            func=tscope.git_status,
            opts={
                desc="[g]it [s]tatus"
            }
        },
        --Text object
        {
            key='ih',
            mode={'o', 'x'},
            func=gitsigns.select_hunk,
            opts={
                desc="select [i]nner [h]unk"
            }
        },
    },

    ['Ai'] = {
        {
            key = '<leader>ac',
            mode = 'n',
            func = "<cmd>CodeCompanionChat Toggle<cr>",
            opts = { desc = "[a]i [c]hat" },
        },
        {
            key = '<leader>aa',
            mode = 'v',
            func = "<cmd>CodeCompanionChat Add<cr>",
            opts = { desc = "[a]i [a]dd selection to chat" },
        },
        {
            key = '<leader>ai',
            mode = { 'n', 'v' },
            func = "<cmd>CodeCompanion<cr>",
            opts = { desc = "[a]i [i]nline prompt" },
        },
        {
            key = '<leader>a?',
            mode = { 'n', 'v' },
            func = "<cmd>CodeCompanionActions<cr>",
            opts = { desc = "[a]i [?]actions/prompts" },
        },
    },

    ['Neovide'] = {
        {
            key={'<C-=>', '<C-kPlus>'},
            mode='n',
            func=function() atu.change_scale_factor(1.25) end,
            opts={
                desc="Scale text up",
            }
        },
        {
            key={'<C-->', '<C-kMinus>'},
            mode='n',
            func=function() atu.change_scale_factor(1/1.25) end,
            opts={
                desc="Scale text down",
            }
        },
    }
}

-- Auto bind lspkeys on lspattach
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(args)
        atu.bind_keyset_buffer(keymap['Lsp'], args.buf, 'Lsp');
    end,
})

-- Bind global keysets explicitly
for k, v in pairs(keymap) do
    if k ~= 'Lsp' then
        atu.bind_keyset(v, k)
    end
end
