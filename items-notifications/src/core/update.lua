local elapsedMs = 0
local wasEmpty = true

local updater = UIHelper.CreateEmptyWindow(ADDON_NAME .. 'Updater', 'UIParent')
updater:Show(true)

---@param deltaTime number
function updater:OnUpdate(deltaTime)
    local dt = tonumber(deltaTime)
    elapsedMs = elapsedMs + (dt or 0)

    NotificationManager.Tick(dt, Config.notificationWindow.maxRows)

    if elapsedMs >= 16 then
        local isEmpty = #NotificationManager.GetAll() == 0
        if not (isEmpty and wasEmpty) then
            NotificationWindow.Update()
        end
        wasEmpty = isEmpty
        elapsedMs = 0
    end
end
updater:SetHandler('OnUpdate', updater.OnUpdate)
