local keys = LocalizationKeys.settings.general

---@return LanguageOption[]
local function getLanguageOptions()
    local codes = {}
    for code, _ in pairs(localizations) do
        codes[#codes + 1] = code
    end
    table.sort(codes)

    local auto = localizations[Localization.GetLanguageCode('auto')]
    local options = {
        { code = 'auto', text = string.format('Auto (%s)', auto.general.nameNative) },
    }

    for _, code in ipairs(codes) do
        local general = localizations[code].general
        local text = general.nameNative
        if general.nameEnglish ~= general.nameNative then
            text = string.format('%s (%s)', general.nameNative, general.nameEnglish)
        end
        options[#options + 1] = { code = code, text = text }
    end

    return options
end

---@param language LocalizationLanguageType
---@return string
local function getTranslationInfo(language)
    local info = keys.translationInfo
    local code = Localization.GetLanguageCode(language)
    local translation = localizations[code] and localizations[code].general.translation
    if not translation then
        return ''
    end

    local authors = {}
    for i, author in ipairs(translation.authors) do
        authors[i] = author.source == 'native'
            and string.format('%s (%s)', author.name, Localization.GetStr(info.native))
            or author.name
    end

    local lines = {
        string.format('%s: %s', Localization.GetStr(info.authors), table.concat(authors, ', ')),
    }
    local reviewed = translation.reviewed and info.yes or info.no
    lines[#lines + 1] = string.format('%s: %s', Localization.GetStr(info.reviewed), Localization.GetStr(reviewed))

    return table.concat(lines, '\n')
end

---@param parent Widget
---@return SectionFrame
function SettingsWindow.sections.general(parent)
    local frame = UIHelper.CreateSection('settingsGeneralFrame', parent, Localization.GetStr(keys.title))
    local contentFrame = frame.contentFrame ---@type EmptyWidget

    --> Combobox : Language
    local options = getLanguageOptions()
    local comboboxLanguage = UIHelper.CreateSettingsCombobox('language', contentFrame, UIHelper.editbox.width, UIHelper.editbox.height, #options)
    comboboxLanguage.textbox = UIHelper.CreateTextbox(comboboxLanguage, Localization.GetStr(keys.language))

    local texts = {}
    local itemTooltips = {}
    local selectedIndex = 1
    for i, option in ipairs(options) do
        texts[i] = option.text
        comboboxLanguage.dropdown:AppendItemByTable({
            text = option.text,
            value = i,
            enable = true,
        })
        itemTooltips[i] = { text = option.text, tooltip = getTranslationInfo(option.code) }

        if option.code == Config.language then
            selectedIndex = i
        end
    end
    comboboxLanguage.dropdown:Select(selectedIndex - 1)
    UIHelper.FitComboboxDropdownWidth(comboboxLanguage, texts)
    UIHelper.AttachDropdownItemTooltips(comboboxLanguage, parent, itemTooltips)

    local labelTooltip = UIHelper.CreateTooltip(comboboxLanguage.textbox, comboboxLanguage.textbox, SettingsTooltipText.WithDefault(getTranslationInfo(Config.language), 'language'), nil, false)
    UIHelper.AnchorTooltipToLabel(labelTooltip, comboboxLanguage)

    comboboxLanguage:SetHandler('OnContentUpdated', function(self, action, index)
        if action ~= 'ChangedValue' then
            return
        end

        local option = options[index]
        if option then
            Settings.Set('language', option.code)
        end
    end)

    --> Button : Reset settings
    local resetTitle = Localization.GetStr(keys.reset.title)
    local resetConfirm = Localization.GetStr(keys.reset.confirm)
    local buttonReset = UIHelper.CreateTextButton('resetSettings', contentFrame, resetTitle, UIHelper.editbox.width)

    local confirming = false
    local resetTooltip = UIHelper.CreateTooltip(buttonReset, buttonReset, Localization.GetStr(keys.reset.tooltip), nil, false)
    buttonReset:SetHandler('OnLeave', function()
        resetTooltip:Show(false)
        confirming = false
        buttonReset:SetText(resetTitle)
        buttonReset:SetWidth(UIHelper.editbox.width)
    end)
    buttonReset:SetHandler('OnClick', function(self, mouseButton)
        if mouseButton ~= 'LeftButton' then
            return
        end

        if not confirming then
            confirming = true
            buttonReset:SetText(resetConfirm)
            buttonReset:SetWidth(UIHelper.editbox.width)
            return
        end

        Settings.Reset()
    end)

    UIHelper.StackSection(frame, {
        comboboxLanguage,
        buttonReset,
    })

    return frame
end
