---@param id string
---@param parent Widget
---@param fn fun(changed: boolean)?
---@return CheckButton
---@nodiscard
function UIHelper.CreateCheckButton(id, parent, fn)
    local checkButton = parent:CreateChildWidget('checkbutton', id, 0, true)
    checkButton:SetExtent(20, 20)

    checkButton:SetHandler('OnCheckChanged', function(self)
        if fn then
            fn(self:GetChecked())
        end
    end)

    UIHelper.CreateTextureCheckButtonBackground(checkButton, TEXTURE_PATH.CHECK_BTN, 'btn')

    return checkButton
end

---@param id string
---@param parent Widget
---@param text string
---@param fn fun(changed: boolean)?
---@return CheckButtonWithTextbox
---@nodiscard
function UIHelper.CreateCheckButtonWithTextbox(id, parent, text, fn)
    local checkButton = UIHelper.CreateCheckButton(id, parent, function(changed)
        if fn then
            fn(changed)
        end
    end)
    local textbox = UIHelper.CreateTextbox(checkButton, text)

    textbox:SetHandler('OnClick', function(self, mouseButton, doubleClick, keyModifier)
        if not checkButton:IsEnabled() then
            return
        end
        checkButton:SetChecked(not checkButton:GetChecked(), true)
    end)

    return checkButton
end

---@param checkButton CheckButtonWithTextbox
---@param enabled boolean
function UIHelper.SetCheckButtonEnabled(checkButton, enabled)
    checkButton:Enable(enabled)
    checkButton.textbox.style:SetColor(unpack(enabled and UIHelper.textColors.DEFAULT or UIHelper.textColors.GRAY))
end

---@param id string
---@param parent Widget
---@param text string
---@param width number? Default: by text
---@return Button
---@nodiscard
function UIHelper.CreateTextButton(id, parent, text, width)
    local button = parent:CreateChildWidget('button', id, 0, true)
    button:SetStyle('text_default')
    button:SetAutoResize(false)
    button:SetText(text)
    button:SetExtent(width or (button.style:GetTextWidth(text) + UIHelper.common.margin * 2), UIHelper.editbox.height)
    return button
end
