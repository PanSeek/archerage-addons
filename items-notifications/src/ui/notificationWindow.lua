---@type NotificationWindow
NotificationWindow = {
    root = nil, ---@type NotificationWindowRoot?
    rows = {}, ---@type NotificationRow[]
}

local FORMAT_FIELDS = {
    sign = 'sign',
    countAll = 'countAll',
    id = 'itemId',
    name = 'itemName',
}

local ICON_KEYS = {
    icon = 'iconPath',
    overIcon = 'overIconPath',
    gradeIcon = 'gradeIconPath',
}

---@param parent Widget
---@param size number
---@param x number
---@param y number
---@return IconDrawable
local function createItemIcon(parent, size, x, y)
    local icon = parent:CreateIconDrawable('artwork')
    icon:SetExtent(size, size)
    icon:AddAnchor('TOPLEFT', NotificationWindow.root, x, y)
    icon:Show(false)
    return icon
end

---@param widget IconDrawable?
---@param iconPath string?
local function setRowIcon(widget, iconPath)
    if not widget then
        return
    end

    widget:ClearAllTextures()

    if iconPath and iconPath ~= '' then
        widget:AddTexture(iconPath)
        widget:Show(true)
        return
    end
    widget:Show(false)
end

---@param data NotificationData
---@param token string
---@return string | number | nil
local function getFormatValue(data, token)
    if token == 'action' then
        return Localization.GetStr('actions.' .. data.reason)
    end

    if token == 'count' or token == 'combo' then
        return data[token] or 1
    end

    local field = FORMAT_FIELDS[token]
    return field and data[field]
end

---@param text string
---@param data NotificationData
---@return string
local function replaceTextFormats(text, data)
    local parts = {}
    local cursor = 1

    while true do
        local first, last = text:find('@[%a][%w_]*', cursor)
        if not first then
            parts[#parts + 1] = text:sub(cursor)
            return table.concat(parts)
        end

        parts[#parts + 1] = text:sub(cursor, first - 1)
        local token = text:sub(first + 1, last)
        local value = getFormatValue(data, token)
        parts[#parts + 1] = value == nil and text:sub(first, last) or tostring(value)
        cursor = last + 1
    end
end

---@param data NotificationData?
---@return string
local function itemDataToString(data)
    if not data then
        return ''
    end

    return replaceTextFormats(Config.notifications.format, data)
end

---@param data NotificationData
---@return number
local function getAlpha(data)
    local cfg = Config.notificationWindow

    local fadeIn = 1
    local fadeOut = 1

    if cfg.fadeInMs > 0 then
        fadeIn = math.clamp(data.age / cfg.fadeInMs, 0, 1)
    end

    if cfg.fadeOutMs > 0 then
        fadeOut = math.clamp(data.remaining / cfg.fadeOutMs, 0, 1)
    end

    return math.min(fadeIn, fadeOut)
end

---@return NotificationSizePreset
local function getSizePreset()
    return NOTIFICATION_SIZES[Config.notificationWindow.size] or NOTIFICATION_SIZES.medium
end

local function layoutRows()
    local root = NotificationWindow.root
    local cfg = Config.notificationWindow
    local preset = getSizePreset()
    local iconX = 7
    local textX = iconX + preset.iconSize + 8

    for i, row in ipairs(NotificationWindow.rows) do
        local y = 5 + (i - 1) * preset.rowHeight
        local iconY = y + (preset.rowHeight - preset.iconSize) / 2
        for widgetKey in pairs(ICON_KEYS) do
            local icon = row[widgetKey]
            icon:SetExtent(preset.iconSize, preset.iconSize)
            icon:RemoveAllAnchors()
            icon:AddAnchor('TOPLEFT', root, iconX, iconY)
        end

        row.text:SetExtent(cfg.width - textX - 5, preset.rowHeight - 2)
        row.text:RemoveAllAnchors()
        row.text:AddAnchor('TOPLEFT', root, textX, y + 1)
        row.text.style:SetFontSize(preset.fontSize)
    end
end

---@param row NotificationRow
local function clearRow(row)
    row.text:Show(false)
    for widgetKey in pairs(ICON_KEYS) do
        setRowIcon(row[widgetKey], nil)
    end

    row.data = nil
    row.str = nil
    row.alpha = nil
    row.color = nil
    row.paths = {}
end

---@param row NotificationRow
---@param data NotificationData?
local function updateRow(row, data)
    if not data then
        if row.data then
            clearRow(row)
        end
        return
    end

    if not row.data then
        row.text:Show(true)
    end
    row.data = data

    local str = data.text or itemDataToString(data)
    if str ~= row.str then
        row.str = str
        row.text:SetText(str)
    end

    for widgetKey, dataKey in pairs(ICON_KEYS) do
        local path = data[dataKey]
        if row.paths[widgetKey] ~= path then
            row.paths[widgetKey] = path
            setRowIcon(row[widgetKey], path)
        end
    end

    local alpha = getAlpha(data)
    if alpha ~= row.alpha or data.color ~= row.color then
        row.alpha = alpha
        row.color = data.color
        local color = data.color
        row.text.style:SetColor(color[1], color[2], color[3], alpha)
        for widgetKey in pairs(ICON_KEYS) do
            row[widgetKey]:SetColor(1, 1, 1, alpha)
        end
    end
end

--> API NotificationWindow

function NotificationWindow.Create()
    if NotificationWindow.root then
        return
    end

    local root = UIHelper.CreateEmptyWindow(ADDON_NAME .. 'window', 'UIParent')
    if not root then
        return
    end
    NotificationWindow.root = root
    root:Clickable(false)
    root:EnablePick(false)

    local cfg = Config.notificationWindow

    local bg = root:CreateColorDrawable(0.05, 0.05, 0.05, 0.5, 'background')
    bg:AddAnchor('TOPLEFT', root, 0, 0)
    bg:AddAnchor('BOTTOMRIGHT', root, 0, 0)
    root.background = bg

    local preset = getSizePreset()
    for i = 1, CONFIG_LIMITS['notificationWindow.maxRows'].max do
        local row = {}
        row.icon = createItemIcon(root, preset.iconSize, 0, 0)
        row.overIcon = createItemIcon(root, preset.iconSize, 0, 0)
        row.gradeIcon = createItemIcon(root, preset.iconSize, 0, 0)
        row.text = UIHelper.CreateLabel(root, ADDON_NAME .. 'text' .. i, cfg.width, preset.rowHeight, preset.fontSize, 'TOPLEFT', root, 0, 0, ALIGN_LEFT)
        clearRow(row)
        NotificationWindow.rows[i] = row
    end

    local dragHandle = root:CreateChildWidget('window', 'dragHandle', 0, true)
    dragHandle:AddAnchor('TOPLEFT', root, 0, 0)
    dragHandle:AddAnchor('BOTTOMRIGHT', root, 0, 0)
    dragHandle:EnableDrag(true)
    dragHandle:Clickable(true)
    dragHandle:Show(true)
    dragHandle:SetHandler('OnEnter', function()
        root.background:Show(true)
    end)
    dragHandle:SetHandler('OnLeave', function()
        root.background:Show(Config.notificationWindow.showBackground)
    end)
    dragHandle:SetHandler('OnDragStart', function()
        root:StartMoving()
    end)
    dragHandle:SetHandler('OnDragStop', function()
        root:StopMovingOrSizing()

        local x, y = root:GetOffset()
        local scale = UIParent:GetUIScale() or 1
        Settings.Set('notificationWindow.posX', x * scale)
        Settings.Set('notificationWindow.posY', y * scale)
        Settings.Save()
    end)
    dragHandle:Raise()
    root.dragHandle = dragHandle

    root:SetDeletedHandler(function()
        NotificationWindow.root = nil
        NotificationWindow.rows = {}
    end)

    NotificationWindow.Apply()
end

function NotificationWindow.Apply()
    local root = NotificationWindow.root
    if not root then
        return
    end

    local cfg = Config.notificationWindow

    root:SetExtent(cfg.width, getSizePreset().rowHeight * cfg.maxRows + 10)
    layoutRows()

    local uiScale = UIParent:GetUIScale() or 1
    root:RemoveAllAnchors()
    root:AddAnchor('TOPLEFT', 'UIParent', cfg.posX / uiScale, cfg.posY / uiScale)

    root.background:Show(cfg.showBackground)
    root.dragHandle:Show(not cfg.locked)

    for i = cfg.maxRows + 1, CONFIG_LIMITS['notificationWindow.maxRows'].max do
        clearRow(NotificationWindow.rows[i])
    end
end

---@param show boolean?
function NotificationWindow.Show(show)
    if show == nil then
        show = not NotificationWindow.root or not NotificationWindow.root:IsVisible()
    end

    if show and not NotificationWindow.root then
        NotificationWindow.Create()
    end

    if NotificationWindow.root then
        NotificationWindow.root:Show(show)
    end
end

function NotificationWindow.Update()
    if not NotificationWindow.root then
        return
    end

    for i = 1, Config.notificationWindow.maxRows do
        updateRow(NotificationWindow.rows[i], NotificationManager.GetAt(i))
    end
end

--> Events

---@param notification NotificationData
local function cacheText(notification)
    notification.text = itemDataToString(notification)
end

Events.On('notification:added', cacheText)
Events.On('notification:merged', cacheText)

Events.On('settings:changed', function(path)
    if string.find(path, '^notificationWindow%.') then
        NotificationWindow.Apply()
    elseif path == 'notifications.format' or path == 'language' then
        for _, notification in ipairs(NotificationManager.GetAll()) do
            cacheText(notification)
        end
    end
end)
