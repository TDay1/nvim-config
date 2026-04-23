return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
    ---@module 'neo-tree'
    ---@type neotree.Config

	  keys = {
	    {
	      "<leader>e",
	      "<cmd>Neotree filesystem reveal toggle<cr>",
	      desc = "Toggle Neo-tree",
	    },
	  },

		opts = {
      -- options go here
			close_if_last_window = true,
			enable_git_status = true,
 		  window = {
  	  	mappings = {
					["l"] = "open",
      		["h"] = "close_node",
     		 ["<space>"] = "none",
      		["Y"] = {
      	  	function(state)
      	    	local node = state.tree:get_node()
      	    	local path = node:get_id()
      	    	vim.fn.setreg("+", path, "c")
      	  	end,
      	  	desc = "Copy Path to Clipboard",
      		},
      		["O"] = {
      	  	function(state)
      	    	require("lazy.util").open(state.tree:get_node().path, { system = true })
      	  	end,
      	  	desc = "Open with System Application",
      		},
      		["P"] = { "toggle_preview", config = { use_float = false } },
    		},
  		},
    }
	}
}
