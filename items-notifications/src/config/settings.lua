local CONFIG_SAVE_KEY = 'items-notifications-config'

---@class Settings
Settings = {}

---@type table<SettingsPath, table>
local ENUM_RULES = {
    ['notificationWindow.size'] = NOTIFICATION_SIZES,
}

local dirty = false
local resetting = false

---@param root table
---@param path string
---@return table? parent, string? key
local function findParentAndKey(root, path)
    local parent, key = nil, nil
    local node = root

    for part in string.gmatch(path, '[^%.]+') do
        if type(node) ~= 'table' then
            return nil, nil
        end
        parent, key = node, part
        node = node[part]
    end

    return parent, key
end

---@param path string
---@param value any
---@param default any
---@return any
local function normalize(path, value, default)
    local defaultType = type(default)

    if defaultType == 'number' then
        value = tonumber(value)
        if value == nil then
            return nil
        end

        local rule = CONFIG_LIMITS[path]
        if rule then
            if rule.integer then
                value = math.floor(value)
            end
            value = math.clamp(value, rule.min, rule.max)
        end
        return value
    elseif defaultType == 'boolean' then
        if type(value) == 'boolean' then
            return value
        elseif value == 'true' then
            return true
        elseif value == 'false' then
            return false
        end
        return nil
    elseif type(value) == defaultType then
        if path == 'language' and value ~= 'auto' then
            return Localization.GetLanguageCode(value)
        end

        local enum = ENUM_RULES[path]
        if enum and enum[value] == nil then
            return nil
        end
        return value
    end

    return nil
end

---@param saved any
---@param defaults table
---@param prefix string
---@return table
local function build(saved, defaults, prefix)
    local result = {}

    for key, default in pairs(defaults) do
        local path = prefix == '' and key or (prefix .. '.' .. key)
        local value = nil
        if type(saved) == 'table' then
            value = saved[key]
        end

        if type(default) == 'table' then
            result[key] = build(value, default, path)
        else
            local normalized = normalize(path, value, default)
            if normalized == nil then
                normalized = default
            end
            result[key] = normalized
        end
    end

    return result
end

---@param defaults table
---@param prefix string?
local function restoreDefaults(defaults, prefix)
    prefix = prefix or ''
    for key, default in pairs(defaults) do
        local path = prefix == '' and key or string.format('%s.%s', prefix, key)
        if type(default) == 'table' then
            restoreDefaults(default, path)
        else
            Settings.Set(path, default)
        end
    end
end

---@param path SettingsPath
---@return any
function Settings.Get(path)
    local parent, key = findParentAndKey(Config, path)
    if not parent then
        return nil
    end
    return parent[key]
end

---@param path SettingsPath
---@param value any
---@return any stored, boolean changed
function Settings.Set(path, value)
    local parent, key = findParentAndKey(Config, path)
    local defaultParent, defaultKey = findParentAndKey(ConfigDefault, path)
    if not parent or not defaultParent or type(defaultParent[defaultKey]) == 'table' then
        error(string.format('Unknown setting: %s', tostring(path)), 2)
    end

    local normalized = normalize(path, value, defaultParent[defaultKey])
    if normalized == nil then
        return parent[key], false
    end

    if parent[key] == normalized then
        return normalized, false
    end

    parent[key] = normalized
    dirty = true
    Events.Emit('settings:changed', path, normalized)
    return normalized, true
end

function Settings.Reset()
    resetting = true
    restoreDefaults(ConfigDefault)
    resetting = false
    Events.Emit('settings:reset')
end

---@return boolean
function Settings.IsResetting()
    return resetting
end

---@param path SettingsPath
---@return any
function Settings.GetDefault(path)
    local parent, key = findParentAndKey(ConfigDefault, path)
    if not parent then
        return nil
    end
    return parent[key]
end

---@param path SettingsPath
---@return SettingsNumberRule?
function Settings.GetRule(path)
    return CONFIG_LIMITS[path]
end

function Settings.Save()
    if not dirty then
        return
    end

    Config.version = ADDON_VERSION
    ADDON:ClearData(CONFIG_SAVE_KEY)
    ADDON:SaveData(CONFIG_SAVE_KEY, Config)
    dirty = false
end

function Settings.Load()
    local saved = ADDON:LoadData(CONFIG_SAVE_KEY)

    Config = build(saved, ConfigDefault, '')
    Config.version = ADDON_VERSION
    dirty = false
end

Settings.Load()
