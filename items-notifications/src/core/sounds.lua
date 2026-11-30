local SOUND_ADD = 'event_item_added'
local SOUND_REMOVE = 'event_trade_item_tookdown'

local function playAddSound()
    if Config.notifications.soundOnAdd then
        X2Sound:PlayUISound(SOUND_ADD)
    end
end

Events.On('notification:added', playAddSound)
Events.On('notification:merged', playAddSound)

Events.On('notification:removed', function()
    if Config.notifications.soundOnRemove then
        X2Sound:PlayUISound(SOUND_REMOVE)
    end
end)
