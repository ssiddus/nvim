return {

  {

    "folke/snacks.nvim",

    opts = {

      dashboard = {

        enabled = true,



        preset = {

          -- VERY IMPORTANT: force Telescope, not FzfLua

          pick = "telescope",

        },

      },

    },

  },

}
