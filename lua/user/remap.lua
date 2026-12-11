vim.g.mapleader = ' ';

--vim.keymap.set('n', "<leader><leader>",vim.cmd.Ex);

vim.keymap.set('n', "<leader>n", vim.cmd.NERDTreeToggle);

vim.api.nvim_set_keymap("n", "<leader>D", ":call delete(expand('%')) | bd!<CR>", { noremap = true, silent = true })
vim.keymap.set('n', '<leader>c', require('osc52').copy_operator, { expr = true })
vim.keymap.set('n', '<leader>cc', '<leader>c_', { remap = true })
vim.keymap.set('v', '<leader>c', require('osc52').copy_visual)
vim.keymap.set('n', '<leader>R', ':source $MYVIMRC<CR>')

local builtin = require('telescope.builtin')

vim.keymap.set('n', '<leader>ff', function()
  builtin.find_files({ hidden = true })
end, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

vim.keymap.set("n", "<leader>p", ":w<CR>", {
  noremap = true,
  silent = true,
  desc = "Save file"
})

vim.keymap.set("n", "<leader>f", ":call CocActionAsync('format')<CR>", { silent = true })


-- Vertical split
vim.keymap.set("n", "<leader>v", ":vsplit<CR>", { silent = true, noremap = true })

-- Horizontal split
vim.keymap.set("n", "<leader>s", ":split<CR>", { silent = true, noremap = true })


-- Open terminal with Ctrl+t
vim.keymap.set("n", "<C-t>", ":terminal<CR>", { noremap = true, silent = true })

-- <leader>t → open new tab
vim.keymap.set("n", "<leader>t", ":tabnew<CR>", { noremap = true, silent = true })

-- <leader>. → next tab
vim.keymap.set("n", "<leader>.", ":tabnext<CR>", { noremap = true, silent = true })

-- <leader>, → previous tab
vim.keymap.set("n", "<leader>,", ":tabprevious<CR>", { noremap = true, silent = true })

-- Exit terminal mode safely
vim.keymap.set("t", "<C-q>", "<C-\\><C-n>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>nf", ":NERDTreeFind ")
vim.keymap.set("n", "<leader>nn", ":NERDTreeFocus<CR>")

-- HURL keymaps

-- Use Alt + Arrow keys to jump windows instead (Bypasses Windows Win+L completely!)
vim.keymap.set("n", "<A-Left>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<A-Down>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<A-Up>", "<C-w>k", { desc = "Move to upper window" })
vim.keymap.set("n", "<A-Right>", "<C-w>l", { desc = "Move to right window" })


-- HURL keymaps
vim.keymap.set('n', '<leader>hy', '<cmd>HurlYank<CR>',
  { desc = 'Run hurl file in buffer and yank contents to the register "*"' })
vim.keymap.set('n', '<leader>hr', '<cmd>HurlRun<CR>',
  { desc = 'Run hurl file in buffer and paste it\'s content into a split window' })
vim.keymap.set('n', '<leader>hv', '<cmd>HurlRunVerbose<CR>',
  { desc = 'Run hurl file and get additional meta info along with it' })
vim.keymap.set('n', '<leader>hh', '<cmd>CurlGoFromCursor<CR>',
  { desc = 'Run a curl request from the url under the cursor' })
