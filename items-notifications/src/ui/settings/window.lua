---@type SettingsWindow
SettingsWindow = {
    root = nil, ---@type SettingsWindowRoot?
    settings = {
        width = 520,
        contentTop = 55,
        contentBottom = 20,
        contentSide = 20,
        footerTop = 8,
        footerLineHeight = 18,
    },
    sections = {}, ---@type table<string, SettingsSectionConstructor>
}

local SECTION_ORDER = {
    'general',
    'notificationWindow',
    'notifications',
}

--> Components SettingsWindow

---@param root SettingsWindowRoot
local function createTitleBar(root)
    local titleBar = root:CreateChildWidget('window', 'titleBar', 0, true)
    titleBar.titleStyle:SetAlign(ALIGN_CENTER)
    titleBar.titleStyle:SetSnap(true)
    titleBar.titleStyle:SetFont(FONT_PATH.SUB, FONT_SIZE.XLARGE)
    titleBar.titleStyle:SetColorByKey('title')
    titleBar:AddAnchor('TOPLEFT', root, 0, 0)
    titleBar:AddAnchor('TOPRIGHT', root, 0, 0)
    titleBar:SetTitleText(Localization.GetStr('addon.name'))
    titleBar:EnableDrag(true)
    titleBar:SetHeight(45)
    titleBar:SetHandler('OnDragStart', function(self)
        root:StartMoving()
    end)
    titleBar:SetHandler('OnDragStop', function(self)
        root:StopMovingOrSizing()
    end)

    local decoration = root:CreateDrawable(TEXTURE_PATH.DEFAULT, 'main_bg_deco', 'background')
    decoration:AddAnchor('TOPLEFT', root, 0, -5)
    decoration:AddAnchor('TOPRIGHT', root, 0, -5)

    root.titleBar = titleBar
end

---@param root SettingsWindowRoot
local function createCloseButton(root)
    local closeButton = root.titleBar:CreateChildWidget('button', 'closeButton', 0, true)
    closeButton:AddAnchor('TOPRIGHT', root.titleBar, 3, -3)
    closeButton:SetStyle('btn_close_default')
    closeButton:SetHandler('OnClick', function()
        root:Show(false)
    end)
end

---@param root SettingsWindowRoot
local function createContentHost(root)
    local s = SettingsWindow.settings
    local contentHost = root:CreateChildWidget('emptywidget', 'contentHost', 0, true)
    contentHost:AddAnchor('TOPLEFT', root, s.contentSide, s.contentTop)
    contentHost:AddAnchor('BOTTOMRIGHT', root, -s.contentSide, -s.contentBottom)

    root.contentHost = contentHost
end

---@param contentHost EmptyWidget
---@return number height, Widget? last
local function createSections(contentHost)
    local margin = UIHelper.common.margin
    local height = 0
    local previous = nil

    for _, name in ipairs(SECTION_ORDER) do
        local create = SettingsWindow.sections[name]
        if not create then
            error(string.format('Unknown settings section: %s', name))
        end

        local frame = create(contentHost)
        if previous then
            frame:AddAnchor('TOPLEFT', previous, 'BOTTOMLEFT', 0, margin)
            frame:AddAnchor('TOPRIGHT', previous, 'BOTTOMRIGHT', 0, margin)
            height = height + margin
        else
            frame:AddAnchor('TOPLEFT', contentHost, 0, 0)
            frame:AddAnchor('TOPRIGHT', contentHost, 0, 0)
        end

        height = height + frame:GetHeight()
        previous = frame
    end

    return height, previous
end

---@param contentHost EmptyWidget
---@param previous Widget?
---@return number height
local function createFooter(contentHost, previous)
    local keys = LocalizationKeys.addon
    local parts = {
        string.format('v%s', ADDON_VERSION),
        string.format('%s: %s', Localization.GetStr(keys.author), ADDON_AUTHOR),
    }
    if #ADDON_THANKS > 0 then
        parts[#parts + 1] = string.format('%s: %s', Localization.GetStr(keys.thanks), table.concat(ADDON_THANKS, ', '))
    end

    local s = SettingsWindow.settings
    local textbox = contentHost:CreateChildWidget('textbox', 'footer', 0, true)
    textbox.style:SetAlign(ALIGN_CENTER)
    textbox.style:SetFontSize(FONT_SIZE.SMALL)
    textbox.style:SetColor(unpack(UIHelper.textColors.GRAY))
    textbox:SetAutoWordwrap(false)
    textbox:SetHeight(s.footerLineHeight)
    if previous then
        textbox:AddAnchor('TOPLEFT', previous, 'BOTTOMLEFT', 0, s.footerTop)
        textbox:AddAnchor('TOPRIGHT', previous, 'BOTTOMRIGHT', 0, s.footerTop)
    else
        textbox:AddAnchor('TOPLEFT', contentHost, 0, s.footerTop)
        textbox:AddAnchor('TOPRIGHT', contentHost, 0, s.footerTop)
    end
    textbox:SetText(table.concat(parts, '  -  '))

    return s.footerTop + s.footerLineHeight
end

--> API SettingsWindow

---@param x number?
---@param y number?
function SettingsWindow.Create(x, y)
    if SettingsWindow.root then
        return
    end

    local root = UIParent:CreateWidget('window', ADDON_NAME .. 'settings', 'UIParent') ---@type SettingsWindowRoot
    if not root then
        return
    end
    SettingsWindow.root = root

    --> Window
    local isXY = x and y
    root:AddAnchor(isXY and 'TOPLEFT' or 'CENTER', 'UIParent', isXY and x or 0, isXY and y or 0)
    root:SetWidth(SettingsWindow.settings.width)
    root:SetCloseOnEscape(true)
    root:SetUILayer('normal')
    root:SetDeletedHandler(function()
        if SettingsWindow.root == root then
            SettingsWindow.root = nil
        end
    end)
    root:SetHandler('OnHide', function()
        UIHelper.HideTooltips()
        Settings.Save()
    end)

    --> Background
    local windowBackground = root:CreateDrawable(TEXTURE_PATH.DEFAULT, 'main_bg', 'background')
    windowBackground:AddAnchor('TOPLEFT', root, -5, -5)
    windowBackground:AddAnchor('BOTTOMRIGHT', root, 5, 5)

    createTitleBar(root)
    createCloseButton(root)
    createContentHost(root)

    local sectionsHeight, lastSection = createSections(root.contentHost)
    local footerHeight = createFooter(root.contentHost, lastSection)
    root:SetHeight(SettingsWindow.settings.contentTop + sectionsHeight + footerHeight + SettingsWindow.settings.contentBottom)
end

function SettingsWindow.Recreate()
    local old = SettingsWindow.root
    if not old then
        return
    end

    local visible = old:IsVisible()
    local x, y = old:GetOffset()

    SettingsWindow.root = nil
    old:SetHandler('OnHide', function() end)
    UIHelper.HideTooltips()
    old:Show(false)

    SettingsWindow.Create(x, y)
    if SettingsWindow.root then
        SettingsWindow.root:Show(visible)
    end
end

---@param show boolean?
function SettingsWindow.Show(show)
    if show == nil then
        show = not SettingsWindow.root or not SettingsWindow.root:IsVisible()
    end

    if show and not SettingsWindow.root then
        SettingsWindow.Create()
    end

    if SettingsWindow.root then
        SettingsWindow.root:Show(show)
    end
end

Events.On('settings:changed', function(path)
    if path == 'language' and not Settings.IsResetting() then
        SettingsWindow.Recreate()
    end
end)

Events.On('settings:reset', function()
    SettingsWindow.Recreate()
end)
