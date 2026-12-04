return { -- MCP client to integrate MCP servers
  'ravitemer/mcphub.nvim',
  event = 'VeryLazy',
  dependencies = {
    'nvim-lua/plenary.nvim',
  },
  build = 'npm install -g mcp-hub@latest', -- Installs `mcp-hub` node binary globally
  ---@class MCPHub.Config
  opts = {
    ui = {
      window = {
        border = 'rounded',
      },
    },
    extensions = {
      avante = {
        make_slash_commands = true, -- make /slash commands from MCP server prompts
      },
    },
    workspace = {
      enabled = true, -- Enables workspace-specific hubs
      look_for = { '.mcp.json', '.mcphub/servers.json' }, -- Files to search for (in order)
    },
  },
}
