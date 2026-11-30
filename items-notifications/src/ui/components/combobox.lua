---@param id string
---@param parent EmptyWidget
---@param width number
---@param height number
---@param visibleItems number? Default: 5
---@return Combobox
function UIHelper.CreateSettingsCombobox(id, parent, width, height, visibleItems)
    visibleItems = visibleItems or 5

    local combobox = parent:CreateChildWidget('combobox', id, 0, true)
    combobox:SetExtent(width, height)
    combobox.background = UIHelper.CreateTextureBackground(combobox, TEXTURE_PATH.DEFAULT, 'editbox_df')

    combobox:SetDropdownVisibleLimit(visibleItems)

    local inset = UIHelper.combobox.dropdownInset
    combobox.dropdown:SetInset(unpack(inset))
    combobox.dropdown:SetExtent(width, inset[2] + UIHelper.combobox.itemHeight * visibleItems + inset[4])
    combobox.dropdown.background = UIHelper.CreateTextureBackground(combobox.dropdown, TEXTURE_PATH.DEFAULT, 'editbox_df')
    combobox.dropdown:SetDefaultItemTextColor(unpack(UIHelper.textColors.DEFAULT))
    combobox.dropdown:SetOveredItemTextColor(unpack(UIHelper.textColors.BLUE))
    combobox.dropdown:SetSelectedItemTextColor(unpack(UIHelper.textColors.BLUE))
    combobox.dropdown:SetOveredItemColor(unpack(UIHelper.combobox.overedItemColor))
    combobox.dropdown:SetSelectedItemColor(unpack(UIHelper.combobox.selectedItemColor))
    combobox.dropdown:SetDisableItemTextColor(unpack(UIHelper.textColors.GRAY))

    local selector = combobox.selector
    selector:SetInset(unpack(UIHelper.editbox.insetWithButton))

    local selectorButton = combobox.selectorBtn
    selectorButton:RemoveAllAnchors()
    selectorButton:AddAnchor('TOPLEFT', combobox, 0, 0)
    selectorButton:AddAnchor('BOTTOMRIGHT', combobox, 0, 0)
    selectorButton.style:SetAlign(ALIGN_LEFT)
    selectorButton.style:SetEllipsis(true)
    selectorButton:SetInset(unpack(UIHelper.editbox.insetWithButton))
    selectorButton:SetTextColor(unpack(UIHelper.textColors.DEFAULT))
    selectorButton:SetHighlightTextColor(unpack(UIHelper.textColors.DEFAULT))
    selectorButton:SetPushedTextColor(unpack(UIHelper.textColors.DEFAULT))
    selectorButton:SetDisabledTextColor(unpack(UIHelper.textColors.GRAY))

    combobox.toggle:RemoveAllAnchors()
    combobox.toggle:AddAnchor('RIGHT', combobox, -2, 0)
    combobox.toggle:SetStyle('grid_folder_down_arrow')

    return combobox
end

---@param combobox Combobox
---@param texts string[]
---@param extra number? Default: 0
function UIHelper.FitComboboxDropdownWidth(combobox, texts, extra)
    extra = extra or 0

    local style = combobox.selectorBtn.style
    local width = combobox:GetWidth()
    for _, text in ipairs(texts) do
        width = math.max(width, style:GetTextWidth(text) + UIHelper.combobox.dropdownPadding + extra)
    end
    combobox.dropdown:SetWidth(width)
end

---@param itemTooltips table<string, Window>
local function hideItemTooltips(itemTooltips)
    for _, itemTooltip in pairs(itemTooltips) do
        itemTooltip:Show(false)
    end
end

---@param combobox Combobox
---@param parent Widget
---@param items { text: string, tooltip: string }[]
function UIHelper.AttachDropdownItemTooltips(combobox, parent, items)
    local dropdown = combobox.dropdown
    local inset = UIHelper.combobox.dropdownInset
    local itemTooltips = {}
    for i, item in ipairs(items) do
        local itemTooltip = UIHelper.CreateTooltipFrame(parent, item.tooltip, nil, false)
        itemTooltip:AddAnchor('TOPLEFT', dropdown, 'TOPRIGHT', UIHelper.common.spacing, inset[2] + (i - 1) * UIHelper.combobox.itemHeight)
        itemTooltips[item.text] = itemTooltip
    end

    dropdown:ShowTooltip(true)
    dropdown:SetHandler('OnTooltip', function(self, text, posX, posY, off)
        hideItemTooltips(itemTooltips)
        local itemTooltip = text and itemTooltips[text]
        if itemTooltip and not off then
            itemTooltip:Show(true)
            itemTooltip:Raise()
        end
    end)
    dropdown:SetHandler('OnHide', function()
        hideItemTooltips(itemTooltips)
    end)
end
