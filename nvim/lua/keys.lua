-- which-key bindings (called from plugin/setup.lua after VimEnter)
local wk = require("which-key")
local crates = require("crates");

wk.add({
    -- Global Mappings
    { '<space>qla', vim.diagnostic.setloclist, desc = "Set Loclist (all)", },
    {
        '<space>qle',
        function()
            vim.diagnostic.setloclist({ severity = vim.diagnostic.severity.ERROR })
        end,
        desc = "Set Loclist (error)",
    },
    { "<space>qqa", vim.diagnostic.setqflist,  desc = "Set Quickfixlist (all)", },
    {
        "<space>qqe",
        function()
            vim.diagnostic.setqflist({ severity = vim.diagnostic.severity.ERROR })
        end,
        desc = "Set Quickfixlist (error)",
    },
    { "-",         "<CMD>Oil<CR>",   desc = "Open parent directory", },
    -- LSP Group
    -- { "<leader>a", group = "Avante" },
    { "<leader>A", group = "Atlas" },
    { "<leader>b", group = "Buffers" },
    -- Crates Group
    {
        "<leader>c",
        name = "Crates",
        group = "Crates",
        { "<leader>ct", crates.toggle,                             desc = "Crates Toggle" },
        { "<leader>cr", crates.reload,                             desc = "Crates Reload" },
        { "<leader>cv", crates.show_versions_popup,                desc = "Show Versions Popup" },
        { "<leader>cf", crates.show_features_popup,                desc = "Show Features Popup" },

        { "<leader>cu", crates.update_crate,                       desc = "Update Crate" },
        { "<leader>cs", crates.update_crates,                      desc = "Update Crates" },
        { "<leader>ca", crates.update_all_crates,                  desc = "Update All Crates" },
        { "<leader>cU", crates.upgrade_crate,                      desc = "Upgrade Crate" },
        { "<leader>cS", crates.upgrade_crates,                     desc = "Upgrade Crates" },
        { "<leader>cA", crates.upgrade_all_crates,                 desc = "Upgrade All Crates" },

        { "<leader>cx", crates.expand_plain_crate_to_inline_table, desc = "Expand crate to inline table" },
        { "<leader>cX", crates.extract_crate_into_table,           desc = "Extract crate into table" },

        { "<leader>cH", crates.open_homepage,                      desc = "Open Homepage" },
        { "<leader>cG", crates.open_repository,                    desc = "Open Repository" },
        { "<leader>cD", crates.open_documentation,                 desc = "Open Documentation" },
        { "<leader>cC", crates.open_crates_io,                     desc = "Open Crates IO" },
    },
    { "<leader>f", group = "Find" },
    { "<leader>g", group = "Git" },
    { "<leader>j", group = "Molten" },
    {
        "<leader>l",
        name = "LSP",
        group = "LSP",
        { "<leader>ll", vim.lsp.codelens.run, desc = "CodeLens Action", },
        --Debugger Group
        {
            "<leader>lD",
            name = "Debugger",
            group = "Debugger",
            { "<leader>lDb", "<cmd>DapToggleBreakpoint<cr>", desc = "Toggle breakpoint", },
            {
                "<leader>lDB",
                function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end,
                desc = "Conditional breakpoint",
            },
            { "<leader>lDc", function() require("dap").continue() end,      desc = "Continue / Start", },
            { "<leader>lDn", function() require("dap").step_over() end,     desc = "Step over", },
            { "<leader>lDi", function() require("dap").step_into() end,     desc = "Step into", },
            { "<leader>lDo", function() require("dap").step_out() end,      desc = "Step out", },
            { "<leader>lDC", function() require("dap").run_to_cursor() end, desc = "Run to cursor", },
            { "<leader>lDp", function() require("dap").pause() end,         desc = "Pause", },
            { "<leader>lDl", function() require("dap").run_last() end,      desc = "Run last", },
            { "<leader>lDt", function() require("dap").terminate() end,     desc = "Terminate", },
            { "<leader>lDu", require("dap-view").toggle,                    desc = "Toggle Debugger UI", },
        },
    },
    {
        "<leader>T",
        group = "Neotest",
        { "<leader>Tt", function() require("neotest").run.run() end,                     desc = "Run nearest", },
        { "<leader>Tf", function() require("neotest").run.run(vim.fn.expand("%")) end,   desc = "Run file", },
        { "<leader>Ta", function() require("neotest").run.run(vim.uv.cwd()) end,         desc = "Run all", },
        { "<leader>Td", function() require("neotest").run.run({ strategy = "dap" }) end, desc = "Debug nearest", },
        { "<leader>Tl", function() require("neotest").run.run_last() end,                desc = "Run last", },
        { "<leader>Tx", function() require("neotest").run.stop() end,                    desc = "Stop", },
        { "<leader>Ts", function() require("neotest").summary.toggle() end,              desc = "Toggle summary", },
        {
            "<leader>To",
            function() require("neotest").output.open({ enter = true, auto_close = true }) end,
            desc = "Show output",
        },
        { "<leader>TO", function() require("neotest").output_panel.toggle() end,         desc = "Toggle output panel", },
        { "<leader>Tw", function() require("neotest").watch.toggle(vim.fn.expand("%")) end, desc = "Toggle watch (file)", },
    },
    { "<leader>o", group = "Trouble" },
    { "<leader>q", group = "Quickfix" },
    { "<leader>r", group = "Refactor" },
    { "<leader>s", group = "Search (Picker)" },
    { "<leader>u", group = "Opts" },
    { "<leader>w", group = "Workspaces" },
    { "<leader>/", group = "Search" },
    { "[p",        "<cmd>tabnext<cr>",       desc = "Next Tab Page", },
    { "[P",        "<cmd>tabprevious<cr>",   desc = "Previous Tab Page", },
    { "]P",        "<cmd>tabnext<cr>",       desc = "Next Tab Page", },
    {
        "<leader>t",
        name = "Tabs",
        group = "Tabs",
        { "<leader>ta",  "<cmd>$tabnew<CR>",  desc = "New Tab", },
        { "<leader>tc",  "<cmd>tabclose<CR>", desc = "Close Tab", },
        { "<leader>to",  "<cmd>tabonly<CR>",  desc = "Close Other Tabs", },
        { "<leader>tn",  "<cmd>tabn<CR>",     desc = "Next Tab", },
        { "<leader>tp",  "<cmd>tabp<CR>",     desc = "Previous Tab", },
        { "<leader>tmp", "<cmd>-tabmove<CR>", desc = "Move Tab Left", },
        { "<leader>tmn", "<cmd>+tabmove<CR>", desc = "Move Tab Right", },
    }
})

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
--
local util = require("util")

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd("LspAttach", {
    -- group = vim.api.nvim_create_augroup("UserLspConfig", {}),
    callback = function(ev)
        -- Enable completion triggered by <c-x><c-o>
        vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf, silent = true }
        -- vim.keymap.set("n", "gD", vim.lsp.buf.declaration, util.with_description(opts, "Go to Declaration"))
        -- vim.keymap.set("n", "K", vim.lsp.buf.hover, util.with_description(opts, "LSP hover"))
        -- vim.keymap.set("n", "gd", vim.lsp.buf.definition, util.with_description(opts, "Go to Definition"))
        vim.keymap.set("n", "gK", vim.lsp.buf.signature_help, util.with_description(opts, "Signature Help"))
        vim.keymap.set("n", "gx", vim.lsp.buf.incoming_calls, util.with_description(opts, "Go to incoming calls"))
        vim.keymap.set("n", "gX", vim.lsp.buf.outgoing_calls, util.with_description(opts, "Go to outgoing calls"))
        vim.keymap.set(
            "n",
            "<space>wa",
            vim.lsp.buf.add_workspace_folder,
            util.with_description(opts, "Add workspace folder")
        )
        vim.keymap.set(
            "n",
            "<space>wr",
            vim.lsp.buf.remove_workspace_folder,
            util.with_description(opts, "Remove workspace folder")
        )
        vim.keymap.set("n", "<space>wl", function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, util.with_description(opts, "List workspace folders"))
        vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, util.with_description(opts, "Type definition"))

        -- local exec_code_action = function()
        --     if vim.bo.filetype == 'rust' then
        --         vim.cmd.RustLsp('codeAction')
        --     else
        --         vim.lsp.buf.code_action()
        --     end
        -- end

        --vim.keymap.set({ "n", "v" }, "<space>la", exec_code_action, util.with_description(opts, "Code Action"))
        vim.keymap.set('v', '<M-K>', function() require('dap-view').hover() end, util.with_description(opts, "DAP Eval Expression"))
    end,
})
