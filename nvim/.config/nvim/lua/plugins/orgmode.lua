return {
  "nvim-orgmode/orgmode",
  dependencies = {
    "nvim-orgmode/org-bullets.nvim",
  },
  -- Load before filetype detection so the org ftplugin and Tree-sitter
  -- highlighting are installed on the first read of an Org file.
  event = {
    "VeryLazy",
    "BufReadPre *.org",
    "BufReadPre *.org_archive",
    "BufNewFile *.org",
    "BufNewFile *.org_archive",
  },
  config = function()
    require("orgmode").setup({
      org_agenda_files = "~/orgfiles/**/*",
      org_default_notes_file = "~/orgfiles/refile.org",
      org_hide_leading_stars = true,
      org_hide_emphasis_markers = true,
    })

    -- Dependencies are loaded before this plugin. Initialize them here so
    -- their setup runs after orgmode has installed its Org parser and hooks.
    require("org-bullets").setup()

    -- Experimental LSP support
    vim.lsp.enable("org")
  end,
}
