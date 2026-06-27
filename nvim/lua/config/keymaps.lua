local map = vim.keymap.set

map('n', '<leader>l', '<cmd>Lazy<cr>', { desc = 'Lazy' })

map('n', '<leader>q', ':bdelete<CR>')
map('n', '<leader>1', '<Cmd>BufferLineGoToBuffer 1<CR>')
map('n', '<leader>2', '<Cmd>BufferLineGoToBuffer 2<CR>')
map('n', '<leader>3', '<Cmd>BufferLineGoToBuffer 3<CR>')
map('n', '<leader>4', '<Cmd>BufferLineGoToBuffer 4<CR>')
map('n', '<leader>5', '<Cmd>BufferLineGoToBuffer 5<CR>')
map('n', '<leader>6', '<Cmd>BufferLineGoToBuffer 6<CR>')
map('n', '<leader>7', '<Cmd>BufferLineGoToBuffer 7<CR>')
map('n', '<leader>8', '<Cmd>BufferLineGoToBuffer 8<CR>')
map('n', '<leader>9', '<Cmd>BufferLineGoToBuffer 9<CR>')
map('n', '<leader>pb', ':BufferLineTogglePin<CR>')

map('n', '<leader>sf', ':Telescope file_browser<CR>', { desc = '[S]earch [F]iles'})
map('n', '<leader>sg', ':Telescope grep_string<CR>', { desc = '[S]earch [G]rep'})
map('n', '<leader>gs', ':Telescope git_status<CR>', { desc = '[G]it [S]tatus'})

map('n', '<leader>R', ':so %<CR>', { desc = 'Reload Nvim' })

map('n', '<leader>z', '<CMD>lua require("FTerm").toggle()<CR>', { desc = 'Toggle Terminal' })
map('t', '<leader>z', '<C-\\><C-n><CMD>lua require("FTerm").toggle()<CR>', { desc = 'Toggle Terminal' })
