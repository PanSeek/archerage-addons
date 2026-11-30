---@type ConfigData
ConfigDefault = {
    language = 'auto',
    notificationWindow = {
        posX = 0,
        posY = 0,
        width = 300,
        size = 'medium',
        maxRows = 4,
        showBackground = true,
        locked = false,
        fadeInMs = 200,
        fadeOutMs = 400,
    },
    notifications = {
        lifetimeMs = 5000,
        format = '[x@combo] @sign@count (@countAll) (@action)',
        merge = true,
        resetLifetimeOnMerge = true,
        soundOnAdd = false,
        soundOnRemove = false,
    },
}

---@type table<SettingsPath, SettingsNumberRule>
CONFIG_LIMITS = {
    ['notificationWindow.width']     = { min = 150, max = 800, integer = true },
    ['notificationWindow.maxRows']   = { min = 1, max = 20, integer = true },
    ['notificationWindow.fadeInMs']  = { min = 0, max = 1000, integer = true },
    ['notificationWindow.fadeOutMs'] = { min = 0, max = 1000, integer = true },
    ['notifications.lifetimeMs']     = { min = 500, max = 60 * 1000, integer = true },
}

Config = nil ---@type ConfigData
