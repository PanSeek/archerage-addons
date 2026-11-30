---@param button Button
---@param text string
---@return LabelTextbox
---@nodiscard
function UIHelper.CreateTextbox(button, text)
    local textbox = button:CreateChildWidget('textbox', 'textbox', 0, true)
    textbox.style:SetAlign(ALIGN_LEFT)
    textbox.style:SetColorByKey('default')
    textbox.style:SetEllipsis(true)
    textbox:SetAutoResize(true)
    textbox:SetAutoWordwrap(false)
    textbox:SetHeight(UIHelper.textbox.height)
    textbox:AddAnchor('LEFT', button, 'RIGHT', UIHelper.common.spacing, 0)
    textbox:SetText(text)
    textbox.labelText = text

    return textbox
end
