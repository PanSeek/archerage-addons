---@return string
local function getFormatsStr()
    local result = {}
    for format, _ in pairs(localizations['en-us'].formats) do
        local loc = Localization.GetStr('formats.' .. format)
        if loc then
            result[#result + 1] = string.format('@%s - %s', format, loc)
        end
    end

    table.sort(result)
    return table.concat(result, '\n')
end

---@param parent Widget
---@return SectionFrame
function SettingsWindow.sections.notifications(parent)
    local keys = LocalizationKeys.settings.notifications
    local frame = UIHelper.CreateSection('settingsNotificationsFrame', parent, Localization.GetStr(keys.title))
    local contentFrame = frame.contentFrame ---@type EmptyWidget

    local checkButtonMergeResetLifetime ---@type CheckButtonWithTextbox

    --> CheckButton : Merge
    local checkButtonMerge = UIHelper.CreateCheckButtonWithTextbox('mergeNotifications', contentFrame, Localization.GetStr(keys.merge.title), function(changed)
        Settings.Set('notifications.merge', changed)
        if checkButtonMergeResetLifetime then
            UIHelper.SetCheckButtonEnabled(checkButtonMergeResetLifetime, changed)
        end
    end)
    checkButtonMerge:SetChecked(Config.notifications.merge, true)
    UIHelper.AttachLabelTooltip(checkButtonMerge, SettingsTooltipText.WithDefault(Localization.GetStr(keys.merge.tooltip), 'notifications.merge'))

    --> CheckButton : Merge reset lifetime with tooltip
    checkButtonMergeResetLifetime = UIHelper.CreateCheckButtonWithTextbox('mergeResetLifetime', contentFrame, Localization.GetStr(keys.mergeResetLifetime.title), function(changed)
        Settings.Set('notifications.resetLifetimeOnMerge', changed)
    end)
    checkButtonMergeResetLifetime:SetChecked(Config.notifications.resetLifetimeOnMerge, true)
    UIHelper.SetCheckButtonEnabled(checkButtonMergeResetLifetime, Config.notifications.merge)

    local tooltipMergeResetLifetime = UIHelper.CreateTooltip(checkButtonMergeResetLifetime.textbox, checkButtonMergeResetLifetime.textbox, SettingsTooltipText.WithDefault(Localization.GetStr(keys.mergeResetLifetime.tooltip), 'notifications.resetLifetimeOnMerge'), nil, true) --- width: labelFormat.style:GetTextWidth(formatLocText) * 2
    UIHelper.AnchorTooltipToLabel(tooltipMergeResetLifetime, checkButtonMergeResetLifetime)

    --> CheckButton : Sound on add
    local checkButtonSoundOnAdd = UIHelper.CreateCheckButtonWithTextbox('soundOnAdd', contentFrame, Localization.GetStr(keys.soundOnAdd.title), function(changed)
        Settings.Set('notifications.soundOnAdd', changed)
    end)
    checkButtonSoundOnAdd:SetChecked(Config.notifications.soundOnAdd, true)
    UIHelper.AttachLabelTooltip(checkButtonSoundOnAdd, SettingsTooltipText.WithDefault(Localization.GetStr(keys.soundOnAdd.tooltip), 'notifications.soundOnAdd'))

    --> CheckButton : Sound on remove
    local checkButtonSoundOnRemove = UIHelper.CreateCheckButtonWithTextbox('soundOnRemove', contentFrame, Localization.GetStr(keys.soundOnRemove.title), function(changed)
        Settings.Set('notifications.soundOnRemove', changed)
    end)
    checkButtonSoundOnRemove:SetChecked(Config.notifications.soundOnRemove, true)
    UIHelper.AttachLabelTooltip(checkButtonSoundOnRemove, SettingsTooltipText.WithDefault(Localization.GetStr(keys.soundOnRemove.tooltip), 'notifications.soundOnRemove'))

    --> Editbox : Lifetime
    local editboxLifetime = UIHelper.CreateEditboxWithTextbox('lifetime', contentFrame, Localization.GetStr(keys.lifetime.title), function(editbox)
        local num = tonumber(editbox:GetText())
        if not num then
            editbox:SetText(tostring(Config.notifications.lifetimeMs))
            return
        end

        local value = Settings.Set('notifications.lifetimeMs', num)
        if value ~= num then
            editbox:SetText(tostring(value))
        end
    end)
    UIHelper.EnableIntegerInput(editboxLifetime, CONFIG_LIMITS['notifications.lifetimeMs'].max)
    editboxLifetime:SetText(tostring(Config.notifications.lifetimeMs))
    editboxLifetime:SetDigitEmpty(false)
    UIHelper.AttachSettingArrows(editboxLifetime, 'notifications.lifetimeMs', 250)
    UIHelper.AttachLabelTooltip(editboxLifetime, SettingsTooltipText.WithDefault(Localization.GetStr(keys.lifetime.tooltip), 'notifications.lifetimeMs'))

    --> Editbox : Format notification with tooltip & Generate button with tooltip
    local formatLocText = Localization.GetStr(keys.format.title)
    local editboxFormat = UIHelper.CreateEditboxWithTextbox('formatNotifications', contentFrame, formatLocText, function(editbox)
        Settings.Set('notifications.format', editbox:GetText())
    end)
    editboxFormat:SetText(Config.notifications.format)

    local width = editboxFormat.textbox.style:GetTextWidth(formatLocText) * 2
    local tooltipStr = string.format('%s:\n%s\n\n%s', Localization.GetStr(keys.format.tooltipAvailableFormats), getFormatsStr(), SettingsTooltipText.FormatDefault('notifications.format'))
    local tooltipFrame = UIHelper.CreateTooltip(editboxFormat.textbox, editboxFormat.textbox, tooltipStr, width, true)

    local genButton = editboxFormat.textbox:CreateChildWidget('button', 'generationFormatButton', 0, true)
    genButton:SetExtent(20, 20)
    UIHelper.CreateTextureButtonBackground(genButton, BUTTON_TEXTURE_PATH.COMMON_RESET, 'reset')
    genButton:AddAnchor('RIGHT', editboxFormat.textbox, 20 + UIHelper.common.spacing, 0)

    local genButtonTooltipStr = string.format('%s: %s', Localization.GetStr(keys.format.tooltipGenerateFormat), GetFormatsCount())
    local genButtonTooltip = UIHelper.CreateTooltip(editboxFormat.textbox, genButton, genButtonTooltipStr, nil, false)
    tooltipFrame:RemoveAllAnchors()
    tooltipFrame:AddAnchor('LEFT', genButton, 'RIGHT', UIHelper.common.spacing, 0)
    genButton:SetHandler('OnClick', function(self, mouseButton, doubleClick, keyModifier)
        if mouseButton == 'RightButton' or doubleClick or keyModifier ~= 0 then
            return
        end

        editboxFormat:SetText(GetRandomFormat())
    end)

    UIHelper.StackSection(frame, {
        checkButtonMerge,
        checkButtonMergeResetLifetime,
        checkButtonSoundOnAdd,
        checkButtonSoundOnRemove,
        editboxLifetime,
        editboxFormat,
    })

    return frame
end
