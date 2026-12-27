local map = vim.keymap.set

map('n', ';', ':', { noremap = true })
map('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
map('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
map('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
map('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
map('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

map('n', '<C-a>', 'ggVG', { desc = 'Select All' })
map('n', '<Tab>', ':bnext<CR>', { noremap = true, silent = true, desc = 'Next buffer' })
map('n', '<S-Tab>', ':bprevious<CR>', { noremap = true, silent = true, desc = 'Previous buffer' })
-- map('n', '<leader>Q', ':qa<CR>', { desc = 'Quit editor', noremap = true, silent = true })
-- map('n', '<leader>w', ':w<CR>', { desc = '[W]rite buffer', noremap = true, silent = true })

map('n', '<leader>gm', ':Gvdiffsplit!<CR>', { desc = '[G]it [M]erge conflict (3-way)', noremap = true, silent = true })
map('n', '<leader>gk', function()
    return vim.wo.diff and ':diffget //2<CR>' or ''
end, { expr = true, desc = '[G]it diff get from LOCAL (ours)' })

map('n', '<leader>gl', function()
    return vim.wo.diff and ':diffget //3<CR>' or ''
end, { expr = true, desc = '[G]it diff get from REMOTE (theirs)' })

map('n', '<leader>gK', function()
    return vim.wo.diff and ':%diffget //2<CR>' or ''
end, { expr = true, desc = '[G]it diff get ALL from LOCAL (ours)' })

map('n', '<leader>gL', function()
    return vim.wo.diff and ':%diffget //3<CR>' or ''
end, { expr = true, desc = '[G]it diff get ALL from REMOTE (theirs)' })

map('n', '<leader>ga', ':Gwrite<CR>', { desc = '[G]it write (save + stage current file)', noremap = true, silent = true })
map('n', '<leader>gh', ':vertical Git log --follow -p -- %<CR>', { desc = '[G]it show file [H]istory', noremap = true, silent = true })

map({ 'i', 'n', 's' }, '<esc>', function()
    vim.cmd 'noh'
    return '<esc>'
end, { expr = true, desc = 'Escape and Clear hlsearch' })

map('n', '<leader>s.', ':SearchAndReplace<CR>', { silent = true, desc = '[S]earch and replace' })

map({ 'x', 'o' }, 'am', function()
    require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects')
end, { noremap = true, silent = true, desc = 'function def' })

map({ 'x', 'o' }, 'im', function()
    require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects')
end, { noremap = true, silent = true, desc = 'function def' })

map({ 'x', 'o' }, 'ac', function()
    require('nvim-treesitter-textobjects.select').select_textobject('@class.outer', 'textobjects')
end, { noremap = true, silent = true, desc = 'class' })

map({ 'x', 'o' }, 'ic', function()
    require('nvim-treesitter-textobjects.select').select_textobject('@class.inner', 'textobjects')
end, { noremap = true, silent = true, desc = 'class' })

map({ 'x', 'o' }, 'ip', function()
    require('nvim-treesitter-textobjects.select').select_textobject('@parameter.inner', 'textobjects')
end, { noremap = true, silent = true, desc = 'parameter' })

map({ 'x', 'o' }, 'ap', function()
    require('nvim-treesitter-textobjects.select').select_textobject('@parameter.outer', 'textobjects')
end, { noremap = true, silent = true, desc = 'parameter' })

map('n', '<leader>tc', function()
    vim.lsp.codelens.enable(not vim.lsp.codelens.is_enabled())
end, { desc = '[T]oggle [C]ode Lens' })

map('n', '<C-Up>', '<cmd>resize +2<cr>', { desc = 'Increase Window Height' })
map('n', '<C-Down>', '<cmd>resize -2<cr>', { desc = 'Decrease Window Height' })
map('n', '<C-Left>', '<cmd>vertical resize -2<cr>', { desc = 'Decrease Window Width' })
map('n', '<C-Right>', '<cmd>vertical resize +2<cr>', { desc = 'Increase Window Width' })
