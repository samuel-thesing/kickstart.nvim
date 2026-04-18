-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

---@module 'lazy'
---@type LazySpec
return {
    {
        "mfussenegger/nvim-dap",
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = { "mfussenegger/nvim-dap" },
    },
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = true,
    },
    {
        "Civitasv/cmake-tools.nvim",
        config = function()
            local osys = require("cmake-tools.osys")
            require("cmake-tools").setup({
                cmake_build_directory = function()
                    if osys.iswin32 then
                        return "cmake-build\\${variant:buildyType}"
                    end
                    return "cmake-build/${variant:buildType}"
                end,
                cmake_executor = {
                    name = "toggleterm",
                },
                cmake_runner = {
                    name = "toggleterm",
                },
            })
        end,
    },
}
