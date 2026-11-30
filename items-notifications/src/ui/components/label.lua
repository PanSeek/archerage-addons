---@param parent Widget
---@param name string
---@param width number
---@param height number
---@param fontSize number
---@param anchor string
---@param relativeTo Widget|string
---@param x number
---@param y number
---@param align number?
---@return Label
function UIHelper.CreateLabel(parent, name, width, height, fontSize, anchor, relativeTo, x, y, align)
    local label = parent:CreateChildWidget('label', name, 0, true)
    label:SetExtent(width, height)
    label.style:SetFontSize(fontSize)
    label.style:SetAlign(align or ALIGN_LEFT)
    label:AddAnchor(anchor, relativeTo, x, y)
    label:Clickable(false)
    label:EnablePick(false)
    label:Show(true)
    label.style:SetShadow(true)
    label.style:SetEllipsis(true)
    return label
end
