---@type UIHelper
UIHelper = {}

---@type UIHelperTextColors
UIHelper.textColors = {
    DEFAULT = UIParent:GetFontColor('default'),
    BLUE    = UIParent:GetFontColor('blue'),
    GRAY    = UIParent:GetFontColor('gray'),
}

---@type UIHelperEditboxSettings
UIHelper.editbox = {
    width = 200,
    height = 25,
    insetWithButton = { 5, 5, 20, 5 },
    inset = { 5, 5, 5, 5 },
    insetGuide = { 7, 5, 5, 5 },
    arrowsWidth = 16,
    arrowSize = { 18, 12 }
}

---@type UIHelperComboboxSettings
UIHelper.combobox = {
    dropdownPadding = 30,
    itemHeight = 25,
    dropdownInset = { 5, 5, 5, 5 },
    overedItemColor = { 0.08, 0.34, 0.62, 0.5 }, -- TODO: Change to game color
    selectedItemColor = { 0, 0.3, 0.5, 0.3 }, -- TODO: Change to game color
}

---@type UIHelperTextboxSettings
UIHelper.textbox = {
    height = 30,
}

---@type UIHelperTooltipSettings
UIHelper.tooltip = {
    inset = { 10, 10, 10, 10 },
}

---@type UIHelperSectionSettings
UIHelper.section = {
    titleHeight = 45,
}

---@type UIHelperCommonSettings
UIHelper.common = {
    spacing = 5,
    margin = 20,
}
