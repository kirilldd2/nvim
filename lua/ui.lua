local UI = {}
local fn = vim.fn

UI.statusline = {
    modules = {
        file = function()
            local icon = " 󰈚 "
            local path = fn.expand("%:.")
            local name = (path == "" and "Empty ") or path

            if name ~= "Empty " then
                local devicons_present, devicons = pcall(require, "nvim-web-devicons")

                if devicons_present then
                    local ft_icon = devicons.get_icon(name)
                    icon = (ft_icon ~= nil and ft_icon) or icon
                end

                name = " " .. name .. " "
            end

            return "%#St_file_info#" .. icon .. name .. "%#St_file_sep#"
        end,
    },
}

return UI
