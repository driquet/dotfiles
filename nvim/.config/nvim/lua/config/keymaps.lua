-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Utils functions
local function map_text_object(key, target)
  vim.api.nvim_set_keymap("o", key, target, { noremap = true })
  vim.api.nvim_set_keymap("x", key, target, { noremap = true })
  return nil
end
local function map_visual(key, target)
  vim.api.nvim_set_keymap("v", key, target, { noremap = true })
  return nil
end
local function map_normal(key, target)
  vim.api.nvim_set_keymap("n", key, target, { noremap = true })
  return nil
end
local function map_command(key, target)
  vim.api.nvim_set_keymap("c", key, target, { noremap = true })
  return nil
end
local function map_all(key, target)
  map_normal(key, target)
  return map_text_object(key, target)
end

-- Write file
-- map_command("W", "w")
-- Not needed with lazyvim (^S)

-- Yank from the cursor to the end of the line
map_normal("Y", "y$")

-- Paste into system clipboard
-- map_visual("<leader>y", [["+y]])
-- Not needed with lazyvim

-- Substitute the word under the cursor
-- map_normal("<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-------------------------------
--        BÉPO mappings
-------------------------------
-- Basé principalement sur : https://bepo.fr/wiki/Vim
-- Également: https://github.com/cljoly/bepo.nvim/blob/main/lua/bepo.lua
-- Ce dernier propose des mappings différents

-- Movement
-- [HJKL] -> {CTSR}
map_all("c", "h") -- gauche
map_all("C", "H")
map_all("t", "j") -- bas
map_all("T", "J")
map_all("s", "k") -- haut
map_all("S", "K")
map_all("r", "l") -- droite
map_all("R", "L")
-- [HJKL] -> {CTSR}
map_all("h", "r") -- remplacer
map_all("H", "R")
map_all("j", "t") -- jusqu'à
map_all("J", "T")
map_all("k", "s") -- substitue
map_all("K", "S")
map_all("l", "c") -- modification
map_all("L", "c")
-- Autre
map_all("gt", "gj")
map_all("gs", "gk")
map_all("zT", "zt")
map_all("zt", "zj")
map_all("zk", "zs")
map_all("zs", "zk")

-- Tabs
map_normal("gb", "gT")
map_normal("gé", "gt")
map_normal("gB", ':execute "silent! tabfirst"<CR>')
map_normal("gÉ", ':execute "silent! tablast"<CR>')
map_normal("gT", "<C-]>")

-- Easy access
map_normal("«", "<")
map_normal("»", "»")
-- map_all("g,", "g;")
-- map_all("g;", "g,")
map_all("é", "w")
map_all("É", "W")
map_text_object("aé", "aw")
map_text_object("aÉ", "aW")
map_text_object("ié", "iw")
map_text_object("iÉ", "iW")
