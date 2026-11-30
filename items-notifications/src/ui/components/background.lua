---@param widget Widget
---@param texturePath string
---@param textureKey string
---@param colorKey string?
---@return DrawableDDS
---@nodiscard
function UIHelper.CreateTextureBackground(widget, texturePath, textureKey, colorKey)
    local background = widget:CreateDrawable(texturePath, textureKey, 'background')
    background:AddAnchor('TOPLEFT', widget, 0, 0)
    background:AddAnchor('BOTTOMRIGHT', widget, 0, 0)

    if colorKey then
        background:SetTextureColor(colorKey)
    end

    return background
end

---@param button Button
---@param texturePath string
---@param textureKey string
function UIHelper.CreateTextureButtonBackground(button, texturePath, textureKey)
    button.normalBackground = UIHelper.CreateTextureBackground(button, texturePath, textureKey .. '_df')
    button:SetNormalBackground(button.normalBackground)

    button.highlightBackground = UIHelper.CreateTextureBackground(button, texturePath, textureKey .. '_ov')
    button:SetHighlightBackground(button.highlightBackground)

    button.pushedBackground = UIHelper.CreateTextureBackground(button, texturePath, textureKey .. '_on')
    button:SetPushedBackground(button.pushedBackground)

    button.disabledBackground = UIHelper.CreateTextureBackground(button, texturePath, textureKey .. '_dis')
    button:SetDisabledBackground(button.disabledBackground)
end

---@param checkButton CheckButton
---@param texturePath string
---@param textureKey string
function UIHelper.CreateTextureCheckButtonBackground(checkButton, texturePath, textureKey)
    UIHelper.CreateTextureButtonBackground(checkButton, texturePath, textureKey)

    checkButton.checkedBackground = UIHelper.CreateTextureBackground(checkButton, texturePath, textureKey .. '_chk_df')
    checkButton:SetCheckedBackground(checkButton.checkedBackground)

    checkButton.disabledCheckedBackground = UIHelper.CreateTextureBackground(checkButton, texturePath, textureKey .. '_chk_dis')
    checkButton:SetDisabledCheckedBackground(checkButton.disabledCheckedBackground)
end
