local textureKeys = {
    enabled  = 'editbox_df',
    disabled = 'editbox_dis',
}

---@param editbox X2Editbox
---@param enabled boolean
local function setViewOfBackground(editbox, enabled)
    local textureKey = enabled and textureKeys.enabled or textureKeys.disabled
    editbox.background:SetTextureInfo(textureKey)

    local color = enabled and UIHelper.textColors.DEFAULT or UIHelper.textColors.GRAY
    editbox.style:SetColor(unpack(color))
end

---@param id string
---@param parent EmptyWidget
---@param fn fun(editbox: X2Editbox)?
---@return X2Editbox
---@nodiscard
function UIHelper.CreateEditbox(id, parent, fn)
    local editbox = parent:CreateChildWidget('x2editbox', id, 0, true)

    editbox.style:SetSnap(true)
    editbox.style:SetShadow(false)
    editbox.guideTextStyle:SetColorByKey('guide_text_in_editbox')
    editbox:SetExtent(UIHelper.editbox.width, UIHelper.editbox.height)
    editbox:SetCursorColorByColorKey('editbox_cursor_default')

    editbox.background = UIHelper.CreateTextureBackground(editbox, TEXTURE_PATH.DEFAULT, textureKeys.enabled)
    setViewOfBackground(editbox, true)

    editbox.style:SetAlign(ALIGN_LEFT)
    editbox.style:SetColorByKey('title')
    editbox.guideTextStyle:SetAlign(ALIGN_LEFT)
    editbox:SetInset(unpack(UIHelper.editbox.inset))
    editbox:SetGuideTextInset(UIHelper.editbox.insetGuide)
    editbox:UseSelectAllWhenFocused(true)

    editbox:SetHandler('OnEnableChanged', function(self, enabled)
        setViewOfBackground(self, enabled)
    end)

    editbox:SetHandler('OnTextChanged', function(self)
        local cancelButton = self.cancelButton
        if cancelButton then
            cancelButton:Show(self:GetText() ~= '')
            if type(self.OnTextChanged) == 'function' then
                self:OnTextChanged()
            end
        end

        if fn then
            fn(self)
        end
    end)

    return editbox
end

---@param id string
---@param parent EmptyWidget
---@param text string
---@param fn fun(editbox: X2Editbox)?
---@return X2Editbox
---@nodiscard
function UIHelper.CreateEditboxWithTextbox(id, parent, text, fn)
    local editbox = UIHelper.CreateEditbox(id, parent, fn)
    local textbox = UIHelper.CreateTextbox(editbox, text)
    return editbox
end

---@param editbox X2Editbox
---@param numMax number? Default: 100
function UIHelper.EnableIntegerInput(editbox, numMax)
    numMax = numMax or 100
    editbox:SetDigit(true)
    editbox:SetDigitEmpty(true)
    editbox:SetDigitMax(numMax)
    editbox:SetMaxTextLength(tostring(numMax):len())
    editbox:SetWidth(100)
end

---@param editbox X2Editbox
function UIHelper.AttachClearButton(editbox)
    editbox:SetInset(unpack(UIHelper.editbox.insetWithButton))

    local cancelButton = editbox:CreateChildWidget('button', 'cancelButton', 0, true)
    cancelButton:Show(editbox:GetText() ~= '')
    cancelButton:SetStyle('cancel_search_in_inventory')
    cancelButton:AddAnchor('RIGHT', editbox, 'RIGHT', -6, 0)
    editbox.cancelButton = cancelButton

    cancelButton:SetHandler('OnClick', function ()
        editbox:SetText('')
        cancelButton:Show(false)
        editbox:ClearFocus()
    end)
end

---@param editbox X2Editbox
---@param path SettingsPath
---@param rule SettingsNumberRule
---@param delta number
local function stepBy(editbox, path, rule, delta)
    local value = tonumber(editbox:GetText()) or Settings.Get(path) or rule.min
    value = math.clamp(value + delta, rule.min, rule.max)
    editbox:SetText(tostring(value))
    editbox:ClearFocus()
end

---@param editbox X2Editbox
---@param path SettingsPath
---@param step number
function UIHelper.AttachSettingArrows(editbox, path, step)
    local rule = Settings.GetRule(path) or { min = 0, max = 0 }
    local arrowsWidth = UIHelper.editbox.arrowsWidth
    local l, t, r, b = unpack(editbox.cancelButton and UIHelper.editbox.insetWithButton or UIHelper.editbox.inset)
    editbox:SetInset(l, t, r + arrowsWidth, b)

    local upButton = editbox:CreateChildWidget('button', 'upButton', 0, true)
    upButton:SetStyle('grid_folder_up_arrow')
    upButton:SetExtent(unpack(UIHelper.editbox.arrowSize))
    upButton:AddAnchor('TOPRIGHT', editbox, 0, 2)

    local downButton = editbox:CreateChildWidget('button', 'downButton', 0, true)
    downButton:SetStyle('grid_folder_down_arrow')
    downButton:SetExtent(unpack(UIHelper.editbox.arrowSize))
    downButton:AddAnchor('BOTTOMRIGHT', editbox, 0, -2)

    if editbox.cancelButton then
        editbox.cancelButton:RemoveAllAnchors()
        editbox.cancelButton:AddAnchor('RIGHT', editbox, 'RIGHT', -2 - arrowsWidth, 0)
    end

    upButton:SetHandler('OnClick', function() stepBy(editbox, path, rule, step) end)
    downButton:SetHandler('OnClick', function() stepBy(editbox, path, rule, -step) end)
    editbox:SetHandler('OnWheelUp', function() stepBy(editbox, path, rule, step) end)
    editbox:SetHandler('OnWheelDown', function() stepBy(editbox, path, rule, -step) end)
    editbox:SetHandler('OnEnterPressed', function()
        editbox:SetText(tostring(Settings.Get(path)))
        editbox:ClearFocus()
    end)
end
