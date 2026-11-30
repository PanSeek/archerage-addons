---@param size NotificationSize
---@return string
local function getSizeName(size)
    local presets = LocalizationKeys.settings.notificationWindow.size.presets
    return Localization.GetStr(presets[size] or size)
end

---@param parent Widget
---@return SectionFrame
function SettingsWindow.sections.notificationWindow(parent)
    local keys = LocalizationKeys.settings.notificationWindow
    local frame = UIHelper.CreateSection('settingsNotificationWindowFrame', parent, Localization.GetStr(keys.title), Localization.GetStr(keys.tooltip), false)
    local contentFrame = frame.contentFrame ---@type EmptyWidget

    --> CheckButton : Show background
    local checkButtonShowBackground = UIHelper.CreateCheckButtonWithTextbox('showBackground', contentFrame, Localization.GetStr(keys.showBackground), function(changed)
        Settings.Set('notificationWindow.showBackground', changed)
    end)
    checkButtonShowBackground:SetChecked(Config.notificationWindow.showBackground, true)
    UIHelper.AttachLabelTooltip(checkButtonShowBackground, SettingsTooltipText.FormatDefault('notificationWindow.showBackground'))

    --> CheckButton : Locked
    local checkButtonLocked = UIHelper.CreateCheckButtonWithTextbox('locked', contentFrame, Localization.GetStr(keys.locked.title), function(changed)
        Settings.Set('notificationWindow.locked', changed)
    end)
    checkButtonLocked:SetChecked(Config.notificationWindow.locked, true)
    UIHelper.AttachLabelTooltip(checkButtonLocked, SettingsTooltipText.WithDefault(Localization.GetStr(keys.locked.tooltip), 'notificationWindow.locked'))

    --> Editbox : Width
    local widthLimit = CONFIG_LIMITS['notificationWindow.width']
    local editboxWidth = UIHelper.CreateEditboxWithTextbox('width', contentFrame, Localization.GetStr(keys.width.title), function(editbox)
        local num = tonumber(editbox:GetText())
        if num and num >= widthLimit.min then
            Settings.Set('notificationWindow.width', num)
        end
    end)
    UIHelper.EnableIntegerInput(editboxWidth, widthLimit.max)
    editboxWidth:SetText(tostring(Config.notificationWindow.width))
    UIHelper.AttachSettingArrows(editboxWidth, 'notificationWindow.width', 10)
    UIHelper.AttachLabelTooltip(editboxWidth, SettingsTooltipText.WithDefault(Localization.GetStr(keys.width.tooltip), 'notificationWindow.width'))

    --> Editbox : Max rows
    local editboxMaxRows = UIHelper.CreateEditboxWithTextbox('maxRows', contentFrame, Localization.GetStr(keys.maxRows.title), function(editbox)
        local num = tonumber(editbox:GetText())
        if not num then
            editbox:SetText(tostring(Config.notificationWindow.maxRows))
            return
        end

        local value = Settings.Set('notificationWindow.maxRows', num)
        if value ~= num then
            editbox:SetText(tostring(value))
        end
    end)
    UIHelper.EnableIntegerInput(editboxMaxRows, CONFIG_LIMITS['notificationWindow.maxRows'].max)
    editboxMaxRows:SetText(tostring(Config.notificationWindow.maxRows))
    editboxMaxRows:SetDigitEmpty(false)
    UIHelper.AttachSettingArrows(editboxMaxRows, 'notificationWindow.maxRows', 1)
    UIHelper.AttachLabelTooltip(editboxMaxRows, SettingsTooltipText.WithDefault(Localization.GetStr(keys.maxRows.tooltip), 'notificationWindow.maxRows'))

    --> Editbox : Fade in
    local fadeInLimit = CONFIG_LIMITS['notificationWindow.fadeInMs']
    local editboxFadeIn = UIHelper.CreateEditboxWithTextbox('fadeInMs', contentFrame, Localization.GetStr(keys.fadeIn.title), function(editbox)
        Settings.Set('notificationWindow.fadeInMs', tonumber(editbox:GetText()) or 0)
    end)
    UIHelper.EnableIntegerInput(editboxFadeIn, fadeInLimit.max)
    UIHelper.AttachClearButton(editboxFadeIn)
    editboxFadeIn:SetGuideText(string.format('%d - %d', fadeInLimit.min, fadeInLimit.max))
    editboxFadeIn:SetText(tostring(Config.notificationWindow.fadeInMs))
    UIHelper.AttachSettingArrows(editboxFadeIn, 'notificationWindow.fadeInMs', 50)
    UIHelper.AttachLabelTooltip(editboxFadeIn, SettingsTooltipText.WithDefault(Localization.GetStr(keys.fadeIn.tooltip), 'notificationWindow.fadeInMs'))

    --> Editbox : Fade out
    local fadeOutLimit = CONFIG_LIMITS['notificationWindow.fadeOutMs']
    local editboxFadeOut = UIHelper.CreateEditboxWithTextbox('fadeOutMs', contentFrame, Localization.GetStr(keys.fadeOut.title), function(editbox)
        Settings.Set('notificationWindow.fadeOutMs', tonumber(editbox:GetText()) or 0)
    end)
    UIHelper.EnableIntegerInput(editboxFadeOut, fadeOutLimit.max)
    UIHelper.AttachClearButton(editboxFadeOut)
    editboxFadeOut:SetGuideText(string.format('%d - %d', fadeOutLimit.min, fadeOutLimit.max))
    editboxFadeOut:SetText(tostring(Config.notificationWindow.fadeOutMs))
    UIHelper.AttachSettingArrows(editboxFadeOut, 'notificationWindow.fadeOutMs', 50)
    UIHelper.AttachLabelTooltip(editboxFadeOut, SettingsTooltipText.WithDefault(Localization.GetStr(keys.fadeOut.tooltip), 'notificationWindow.fadeOutMs'))

    --> Combobox : Size
    local comboboxSize = UIHelper.CreateSettingsCombobox('size', contentFrame, UIHelper.editbox.width, UIHelper.editbox.height, #NOTIFICATION_SIZE_ORDER)
    comboboxSize.textbox = UIHelper.CreateTextbox(comboboxSize, Localization.GetStr(keys.size.title))

    local sizeNames = {}
    local sizeTooltips = {}
    local selectedSize = 1
    for i, size in ipairs(NOTIFICATION_SIZE_ORDER) do
        sizeNames[i] = getSizeName(size)
        comboboxSize.dropdown:AppendItemByTable({
            text = sizeNames[i],
            value = i,
            enable = true,
        })

        local preset = NOTIFICATION_SIZES[size]
        sizeTooltips[i] = {
            text = sizeNames[i],
            tooltip = table.concat({
                string.format('%s: %d', Localization.GetStr(keys.size.details.fontSize), preset.fontSize),
                string.format('%s: %d', Localization.GetStr(keys.size.details.iconSize), preset.iconSize),
                string.format('%s: %d', Localization.GetStr(keys.size.details.rowHeight), preset.rowHeight),
            }, '\n'),
        }

        if size == Config.notificationWindow.size then
            selectedSize = i
        end
    end
    comboboxSize.dropdown:Select(selectedSize - 1)
    UIHelper.FitComboboxDropdownWidth(comboboxSize, sizeNames)
    UIHelper.AttachDropdownItemTooltips(comboboxSize, parent, sizeTooltips)
    UIHelper.AttachLabelTooltip(comboboxSize, SettingsTooltipText.WithDefault(Localization.GetStr(keys.size.tooltip), 'notificationWindow.size', getSizeName))

    comboboxSize:SetHandler('OnContentUpdated', function(self, action, index)
        if action ~= 'ChangedValue' then
            return
        end

        local size = NOTIFICATION_SIZE_ORDER[index]
        if size then
            Settings.Set('notificationWindow.size', size)
        end
    end)

    --> Button : Preview
    local buttonPreview = UIHelper.CreateTextButton('preview', contentFrame, Localization.GetStr(keys.preview.title), UIHelper.editbox.width)
    local previewTooltip = UIHelper.CreateTooltip(buttonPreview, buttonPreview, Localization.GetStr(keys.preview.tooltip), nil, false)
    buttonPreview:SetHandler('OnClick', function(self, mouseButton)
        if mouseButton ~= 'LeftButton' then
            return
        end
        NotificationManager.AddSamples()
    end)

    local buttonClearSamples = contentFrame:CreateChildWidget('button', 'clearSamples', 0, true)
    buttonClearSamples:SetExtent(20, 20)
    UIHelper.CreateTextureButtonBackground(buttonClearSamples, BUTTON_TEXTURE_PATH.COMMON_RESET, 'reset')
    buttonClearSamples:AddAnchor('LEFT', buttonPreview, 'RIGHT', UIHelper.common.spacing, 0)
    UIHelper.CreateTooltip(buttonClearSamples, buttonClearSamples, Localization.GetStr(keys.preview.clear), nil, false)
    previewTooltip:RemoveAllAnchors()
    previewTooltip:AddAnchor('LEFT', buttonClearSamples, 'RIGHT', UIHelper.common.spacing, 0)
    buttonClearSamples:SetHandler('OnClick', function(self, mouseButton)
        if mouseButton ~= 'LeftButton' then
            return
        end

        NotificationManager.ClearSamples()
        NotificationWindow.Update()
    end)

    UIHelper.StackSection(frame, {
        checkButtonShowBackground,
        checkButtonLocked,
        editboxWidth,
        editboxMaxRows,
        editboxFadeIn,
        editboxFadeOut,
        comboboxSize,
        buttonPreview,
    })

    return frame
end
