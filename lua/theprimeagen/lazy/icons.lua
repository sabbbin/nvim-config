return {
    "echasnovski/mini.icons",
    version = false,
    lazy = false,
    config = function()
        require("mini.icons").setup()
        -- Telescope and Trouble ask for nvim-web-devicons; give them these icons
        MiniIcons.mock_nvim_web_devicons()
    end,
}
