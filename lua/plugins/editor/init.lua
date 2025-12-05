-- ╭─────────────────────────────────────────────────────────╮
-- │ Editor Plugins Module                                  │
-- │ Combines all editor-related plugin configurations      │
-- ╰─────────────────────────────────────────────────────────╯

local M = {}

-- Combine all editor plugin specs into a single table
vim.list_extend(M, require("plugins.editor.completion"))
vim.list_extend(M, require("plugins.editor.navigation"))
vim.list_extend(M, require("plugins.editor.file-explorer"))
vim.list_extend(M, require("plugins.editor.text-editing"))
vim.list_extend(M, require("plugins.editor.text-objects"))
vim.list_extend(M, require("plugins.editor.git"))
vim.list_extend(M, require("plugins.editor.session"))
vim.list_extend(M, require("plugins.editor.utilities"))
vim.list_extend(M, require("plugins.editor.visual-aids"))

return M
