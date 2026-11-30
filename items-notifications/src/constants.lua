ADDON_AUTHOR = 'PanSeek'
ADDON_THANKS = { 'Noviern (UI)' }
ADDON_NAME = 'items-notifications'
ADDON_NAME_SHORT = 'SIN'
ADDON_VERSION = '1.0.0'
UIC_SIN = 14201337
DEBUG_MODE = false

---@type table<NotificationPreviewColor, number[]>
COLORS = {
    GREEN = { 0.45, 1.00, 0.62, 1.00 },
    RED = { 1.00, 0.48, 0.48, 1.00 }
}

---@type NotificationSize[]
NOTIFICATION_SIZE_ORDER = { 'xsmall', 'small', 'medium', 'large', 'xlarge' }

---@type table<NotificationSize, NotificationSizePreset>
NOTIFICATION_SIZES = {
    xsmall = { rowHeight = 20, iconSize = 16, fontSize = 8 },
    small  = { rowHeight = 30, iconSize = 24, fontSize = 12 },
    medium = { rowHeight = 40, iconSize = 32, fontSize = 16 },
    large  = { rowHeight = 50, iconSize = 40, fontSize = 20 },
    xlarge = { rowHeight = 60, iconSize = 48, fontSize = 24 },
}
