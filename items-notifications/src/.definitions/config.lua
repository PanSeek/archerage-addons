---@class ConfigData
---@field version string?
---@field language LocalizationLanguageType
---@field notificationWindow ConfigNotificationWindow
---@field notifications ConfigNotifications

---@class ConfigNotificationWindow
---@field posX number
---@field posY number
---@field width number
---@field size NotificationSize
---@field maxRows number
---@field showBackground boolean
---@field locked boolean
---@field fadeInMs number
---@field fadeOutMs number

---@class ConfigNotifications
---@field lifetimeMs number
---@field format string
---@field merge boolean
---@field resetLifetimeOnMerge boolean
---@field soundOnAdd boolean
---@field soundOnRemove boolean

---@class SettingsNumberRule
---@field min number
---@field max number
---@field integer boolean?

---@alias SettingsPath
---| 'language'
---| 'notificationWindow.posX'
---| 'notificationWindow.posY'
---| 'notificationWindow.width'
---| 'notificationWindow.size'
---| 'notificationWindow.maxRows'
---| 'notificationWindow.showBackground'
---| 'notificationWindow.locked'
---| 'notificationWindow.fadeInMs'
---| 'notificationWindow.fadeOutMs'
---| 'notifications.lifetimeMs'
---| 'notifications.format'
---| 'notifications.merge'
---| 'notifications.resetLifetimeOnMerge'
---| 'notifications.soundOnAdd'
---| 'notifications.soundOnRemove'

---@alias NotificationSize 'xsmall' | 'small' | 'medium' | 'large' | 'xlarge'

---@class NotificationSizePreset
---@field rowHeight number
---@field iconSize number
---@field fontSize number
