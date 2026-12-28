local M = {}

M.setup = function()
    -- Install servers with :MasonInstall clangd lua-language-server
    -- (rust_analyzer needs no entry here: rustaceanvim configures it)

    vim.lsp.config('lua_ls', {
        settings = {
            Lua = {
                completion = {
                    callSnippet = 'Replace',
                },
            },
        },
    })

    vim.lsp.enable { 'clangd', 'lua_ls' }
end

return M
