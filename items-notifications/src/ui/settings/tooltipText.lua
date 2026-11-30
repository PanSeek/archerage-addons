SettingsTooltipText = {}

---@param path SettingsPath
---@param display (fun(value: any): string)?
---@return string
function SettingsTooltipText.FormatDefault(path, display)
    local keys = LocalizationKeys.settings.defaultValue
    local value = Settings.GetDefault(path)
    if display then
        value = display(value)
    elseif type(value) == 'boolean' then
        value = Localization.GetStr(value and keys.enabled or keys.disabled)
    elseif value == 'auto' then
        value = 'Auto'
    end
    return string.format('%s: %s', Localization.GetStr(keys.title), tostring(value))
end

---@param tooltip string?
---@param path SettingsPath
---@param display (fun(value: any): string)?
---@return string
function SettingsTooltipText.WithDefault(tooltip, path, display)
    if not tooltip or tooltip == '' then
        return SettingsTooltipText.FormatDefault(path, display)
    end
    return tooltip .. '\n\n' .. SettingsTooltipText.FormatDefault(path, display)
end
