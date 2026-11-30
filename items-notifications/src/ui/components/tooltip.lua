local tooltipFrames = {} ---@type Window[]

---@param gametooltip GameTooltip
---@param frame Window
---@param tooltip string
---@param autoWrap boolean
local function overrideTooltipAddLine(gametooltip, frame, tooltip, autoWrap)
    local originalAddLine = gametooltip.AddLine

    gametooltip.AddLine = function(self, ...)
        originalAddLine(self, ...)
        if not autoWrap then
            local width = 0
            for line in string.gmatch(tooltip, '[^\n]+') do
                width = math.max(width, gametooltip.style:GetTextWidth(line))
            end
            local inset = UIHelper.tooltip.inset
            frame:SetWidth(width + inset[1] + inset[3])
        end
        frame:SetHeight(gametooltip:GetHeight())
    end
end

function UIHelper.HideTooltips()
    for _, frame in ipairs(tooltipFrames) do
        frame:Show(false)
    end
end

---@param parent Widget
---@param tooltip string
---@param customWidth? number
---@param autoWrap? boolean
---@return Window
---@nodiscard
function UIHelper.CreateTooltipFrame(parent, tooltip, customWidth, autoWrap)
    local index = #tooltipFrames + 1
    local frame = UIParent:CreateWidget('window', ADDON_NAME .. 'Tooltip' .. index, 'UIParent')
    tooltipFrames[index] = frame
    frame:SetUILayer('tooltip')
    frame:Show(false)

    local gametooltip = frame:CreateChildWidget('gametooltip', 'gametooltip', 0, true)
    gametooltip.style:SetAlign(ALIGN_TOP_LEFT)
    gametooltip.style:SetColorByKey('soft_brown')
    gametooltip:SetInset(unpack(UIHelper.tooltip.inset))

    autoWrap = autoWrap ~= false
    local align = ALIGN_TOP_LEFT

    gametooltip:SetAutoWordwrap(autoWrap)
    if autoWrap then
        local width = customWidth or parent:GetWidth()
        frame:SetWidth(width)
    end

    gametooltip:AddAnchor('TOPLEFT', frame, 0, 0)
    gametooltip:AddAnchor('TOPRIGHT', frame, 0, 0)

    overrideTooltipAddLine(gametooltip, frame, tooltip, autoWrap)
    gametooltip:AddLine(tooltip, FONT_PATH.DEFAULT, FONT_SIZE.DEFAULT, 'left', align, 0)

    local background = frame:CreateDrawable(TEXTURE_PATH.HUD, 'tooltip_bg', 'background')
    background:AddAnchor('TOPLEFT', frame, -2, 0)
    background:AddAnchor('BOTTOMRIGHT', frame, 0, 0)

    return frame
end

---@param parent Widget
---@param guide Widget
---@param tooltip string
---@param customWidth? number
---@param autoWrap? boolean
---@return Window
---@nodiscard
function UIHelper.CreateTooltip(parent, guide, tooltip, customWidth, autoWrap)
    local frame = UIHelper.CreateTooltipFrame(parent, tooltip, customWidth, autoWrap)
    frame:AddAnchor('LEFT', guide, 'RIGHT', UIHelper.common.spacing, 0)

    guide:SetHandler('OnEnter', function()
        frame:Show(true)
        frame:Raise()
    end)

    guide:SetHandler('OnLeave', function()
        frame:Show(false)
    end)

    return frame
end

---@param frame Window
---@param widget Widget Widget with `textbox` label
function UIHelper.AnchorTooltipToLabel(frame, widget)
    local textbox = widget.textbox
    local textWidth = textbox.style:GetTextWidth(textbox.labelText or '')
    frame:RemoveAllAnchors()
    frame:AddAnchor('LEFT', widget, 'RIGHT', UIHelper.common.spacing * 2 + textWidth + UIHelper.common.spacing, 0)
end

---@param widget Widget Widget with `textbox` label
---@param tooltip string
---@return Window
function UIHelper.AttachLabelTooltip(widget, tooltip)
    local frame = UIHelper.CreateTooltip(widget.textbox, widget.textbox, tooltip, nil, false)
    UIHelper.AnchorTooltipToLabel(frame, widget)
    return frame
end
