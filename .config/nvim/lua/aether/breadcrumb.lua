local M = {}

local cache = {}
local EMPTY = ' ' -- keep winbar visible when there's no breadcrumb

-- LSP SymbolKind icons (spec: https://microsoft.github.io/language-server-protocol/specifications/lsp/3.17/specification/#symbolKind)
local kind_icons = {
    [1]='󰈙 ', [2]=' ',  [3]='󰌗 ', [4]=' ',  -- File, Module, Namespace, Package
    [5]='󰠱 ', [6]='󰆧 ', [7]=' ',  [8]=' ',  -- Class, Method, Property, Field
    [9]=' ',  [10]='󰕘 ',[11]='󰕘 ',[12]='󰊕 ', -- Constructor, Enum, Interface, Function
    [13]='󰆧 ',[14]='󰏿 ',[23]='󰙅 ',[26]='󰊄 ', -- Variable, Constant, Struct, TypeParameter
}

-- Checks whether a (line, col) position falls inside an LSP range.
-- All values are 0-indexed, matching the LSP wire format.
local function in_range(line, col, range)
    local sl, sc = range.start.line, range.start.character
    local el, ec = range['end'].line, range['end'].character
    if line < sl or line > el then return false end   -- outside line span
    if line == sl and col < sc then return false end  -- before symbol start on first line
    if line == el and col > ec then return false end  -- after symbol end on last line
    return true
end

-- Recursively walks DocumentSymbol tree, appending matching ancestor names to path.
-- Siblings can't overlap, so we stop after the first match at each level.
local function walk(symbols, line, col, path)
    for _, sym in ipairs(symbols) do
        if sym.range and in_range(line, col, sym.range) then
            table.insert(path, (kind_icons[sym.kind] or '') .. sym.name)
            if sym.children and #sym.children > 0 then
                walk(sym.children, line, col, path)
            end
            return
        end
    end
end

local function update(bufnr)
    -- Skip buffers with no LSP client that supports documentSymbol.
    if #vim.lsp.get_clients({ bufnr = bufnr, method = 'textDocument/documentSymbol' }) == 0 then
        cache[bufnr] = EMPTY
        return
    end

    -- Capture cursor position before the async gap so the result matches where
    -- the user was when the update was triggered, not where they moved to.
    local cursor = vim.api.nvim_win_get_cursor(0)
    local line, col = cursor[1] - 1, cursor[2] -- nvim_win_get_cursor is 1-indexed, LSP is 0-indexed

    vim.lsp.buf_request(bufnr, 'textDocument/documentSymbol',
        { textDocument = vim.lsp.util.make_text_document_params(bufnr) },
        function(err, result)
            -- Walk the symbol tree to build the breadcrumb path, or fall back to EMPTY.
            local path = {}
            if not err and result and vim.api.nvim_buf_is_valid(bufnr) then
                walk(result, line, col, path)
            end
            cache[bufnr] = #path > 0 and table.concat(path, ' > ') or EMPTY
        end
    )
end

function M.get()
    return cache[vim.api.nvim_get_current_buf()] or EMPTY
end

vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
    callback = function()
        update(vim.api.nvim_get_current_buf())
    end,
})

vim.api.nvim_create_autocmd('BufDelete', {
    callback = function(ev) cache[ev.buf] = nil end,
})

return M
