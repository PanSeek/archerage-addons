---@class SettingsWindow
---@field root SettingsWindowRoot?
---@field settings SettingsWindowLayout
---@field sections table<string, SettingsSectionConstructor>

---@class SettingsWindowLayout
---@field width number
---@field contentTop number
---@field contentBottom number
---@field contentSide number
---@field footerTop number
---@field footerLineHeight number

---@class SettingsWindowRoot : Window
---@field titleBar Window
---@field contentHost EmptyWidget

---@alias SettingsSectionConstructor fun(parent: Widget): SectionFrame

---@class LanguageOption
---@field code LocalizationLanguageType
---@field text string
