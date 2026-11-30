---@param id string
---@param parent string|Widget
---@return Window
function UIHelper.CreateEmptyWindow(id, parent)
    local window = UIParent:CreateWidget('window', id, parent, '')
    window:Show(false)
    window.titleStyle:SetColorByKey('white')
    window.titleStyle:SetSnap(true)
    return window
end
