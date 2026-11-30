local function onEnteredWorld()
    NotificationWindow.Create()
    NotificationWindow.Show(true)
    SettingsWindow.Create()
end

UIParent:SetEventHandler('ENTERED_WORLD', onEnteredWorld)
onEnteredWorld()

--> Window settings
ADDON:RegisterContentTriggerFunc(UIC_SIN, SettingsWindow.Show)
ADDON:AddEscMenuButton(5, UIC_SIN, 'optimizer', Localization.GetStr('addon.name'))

--> Add & Delete items
UIParent:SetEventHandler('ADDED_ITEM', ItemAdded)
UIParent:SetEventHandler('EXPIRED_ITEM', ItemExpired)
UIParent:SetEventHandler('REMOVED_ITEM', ItemRemoved)

--> Copyright
X2Chat:DispatchChatMessage(CMF_SYSTEM, string.format('Addon "%s" v%s loaded! By %s', ADDON_NAME, ADDON_VERSION, ADDON_AUTHOR))
