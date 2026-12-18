-- Each formatter runs only in a repo that holds its config file. Mason puts
-- `oxfmt` on $PATH, so without this check `stop_after_first` always picks
-- oxfmt and never reaches biome or prettier.
local function has_config(markers)
  return function(_, ctx)
    return vim.fs.find(markers, { path = ctx.filename, upward = true })[1] ~= nil
  end
end

local function from_node_modules(name)
  return function(self, ctx)
    return require("conform.util").from_node_modules(name)(self, ctx)
  end
end

local js = { "oxfmt", "biome", "prettier", stop_after_first = true }

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        -- Prefer the repo-local binaries over the mason ones on $PATH so the
        -- editor formats with the same version as `pnpm format` / CI.
        oxfmt = {
          command = from_node_modules("oxfmt"),
          condition = has_config({ ".oxfmtrc.json", ".oxfmtrc.jsonc", "oxfmt.config.ts" }),
        },
        biome = {
          command = from_node_modules("biome"),
          condition = has_config({ "biome.json", "biome.jsonc" }),
        },
      },

      formatters_by_ft = {
        javascript = js,
        typescript = js,
        javascriptreact = js,
        typescriptreact = js,
        vue = js,
        svelte = js,
        astro = { "prettier" },
      },
    },
  },
}
