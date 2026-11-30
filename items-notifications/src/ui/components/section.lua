---@param id string
---@param parent Widget
---@param title string
---@param tooltip? string
---@param autoWrap? boolean
---@return SectionFrame frame, Window? tooltipFrame
function UIHelper.CreateSection(id, parent, title, tooltip, autoWrap)
    local frame = parent:CreateChildWidget('emptywidget', id, 0, true)

    frame.background = UIHelper.CreateTextureBackground(frame, TEXTURE_PATH.DEFAULT, 'type02_new', 'default')

    local titleTextbox = frame:CreateChildWidget('textbox', 'titleTextbox', 0, true)
    titleTextbox.style:SetColorByKey('title')
    titleTextbox.style:SetFontSize(FONT_SIZE.LARGE)
    titleTextbox.style:SetAlign(ALIGN_CENTER)
    titleTextbox.style:SetEllipsis(true)
    titleTextbox:SetAutoWordwrap(false)
    titleTextbox:SetHeight(UIHelper.section.titleHeight)
    titleTextbox:SetInset(UIHelper.common.margin, 0, UIHelper.common.margin, 0)
    titleTextbox:AddAnchor('TOPLEFT', frame, 0, 0)
    titleTextbox:AddAnchor('TOPRIGHT', frame, 0, 0)
    titleTextbox:SetText(title)

    local tooltipFrame
    if tooltip then
        local guide = titleTextbox:CreateChildWidget('emptywidget', 'guide', 0, true)
        guide.background = UIHelper.CreateTextureBackground(guide, TEXTURE_PATH.HUD, 'questionmark')
        guide:SetExtent(20, 20)
        guide:AddAnchor('RIGHT', titleTextbox, -UIHelper.common.margin, 0)

        tooltipFrame = UIHelper.CreateTooltip(parent, guide, tooltip, nil, autoWrap)
    end

    titleTextbox.background = UIHelper.CreateTextureBackground(titleTextbox, TEXTURE_PATH.DEFAULT, 'type02_new_half', 'default')

    local contentFrame = frame:CreateChildWidget('emptywidget', 'contentFrame', 0, true)
    contentFrame:AddAnchor('TOPLEFT', titleTextbox, 'BOTTOMLEFT', UIHelper.common.margin, UIHelper.common.spacing)
    contentFrame:AddAnchor('BOTTOMRIGHT', frame, 'BOTTOMRIGHT', -UIHelper.common.margin, -UIHelper.common.margin)

    return frame, tooltipFrame
end

---@param frame SectionFrame
---@param widgets Widget[]
---@return number height
function UIHelper.StackSection(frame, widgets)
    local spacing = UIHelper.common.spacing
    local contentHeight = 0
    local previous = nil

    for _, widget in ipairs(widgets) do
        if previous then
            widget:AddAnchor('TOPLEFT', previous, 'BOTTOMLEFT', 0, spacing)
            contentHeight = contentHeight + spacing
        else
            widget:AddAnchor('TOPLEFT', frame.contentFrame, 0, 0)
        end
        contentHeight = contentHeight + widget:GetHeight()
        previous = widget
    end

    local height = UIHelper.section.titleHeight + spacing + contentHeight + UIHelper.common.margin
    frame:SetHeight(height)
    return height
end
