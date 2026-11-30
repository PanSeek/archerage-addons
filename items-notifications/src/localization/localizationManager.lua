---@class Localization
Localization = {}

local FALLBACK_LANGUAGE = 'en-us'

---@type table<LOCALE_STR, LocalizationLanguageType>
local gameLocaleToAddonLocale = {
    ['de'] = 'de-de',
    ['en_sg'] = 'en-us', -- * Мало чем отличается или даже не отличается
    ['en_us'] = 'en-us',
    ['ind'] = 'id-id',
    ['ja'] = 'ja-jp',
    ['ko'] = 'ko-kr',
    ['ru'] = 'ru-ru',
    ['zh_cn'] = 'zh-cn',
    ['zh_tw'] = 'zh-tw',
}

local polishReplacements = {
    ['ą'] = 'a', ['ć'] = 'c', ['ę'] = 'e', ['ł'] = 'l', ['ń'] = 'n', ['ó'] = 'o', ['ś'] = 's', ['ź'] = 'z', ['ż'] = 'z',
    ['Ą'] = 'A', ['Ć'] = 'C', ['Ę'] = 'E', ['Ł'] = 'L', ['Ń'] = 'N', ['Ó'] = 'O', ['Ś'] = 'S', ['Ź'] = 'Z', ['Ż'] = 'Z',
}

---@param value any
---@return any
local function stripPolishDiacriticsFromValue(value)
    local typ = type(value)
    if typ == 'table' then
        for key, nestedValue in pairs(value) do
            value[key] = stripPolishDiacriticsFromValue(nestedValue)
        end
    elseif typ == 'string' then
        for char, replacement in pairs(polishReplacements) do
            value = value:gsub(char, replacement)
        end
    end

    return value
end

---@param locTable LocalizationLanguage?
---@return LocalizationLanguage
local function stripPolishDiacriticsFromLocale(locTable)
    return locTable and stripPolishDiacriticsFromValue(locTable) or {}
end

---@param locale LocalizationLanguage?
---@param key string
---@return string?
local function findTranslation(locale, key)
    local node = locale
    for part in string.gmatch(key, '[^%.]+') do
        if type(node) ~= 'table' then
            return nil
        end
        node = node[part]
    end

    if type(node) ~= 'string' then
        return nil
    end
    return node
end

---@param key string Example: 'addon.name' or LocalizationKeys
---@param language LocalizationLanguageType? Default: By settings
---@return string
function Localization.GetStr(key, language)
    language = Localization.GetLanguageCode(language or Config.language)
    return findTranslation(localizations[language], key)
        or findTranslation(localizations[FALLBACK_LANGUAGE], key)
        or key
end

---@param language LocalizationLanguageType
---@return LocalizationLanguageType
function Localization.GetLanguageCode(language)
    if language == 'auto' then
        language = gameLocaleToAddonLocale[X2Locale:GetLocale()]
    end

    if language and localizations[language] then
        return language
    end
    return FALLBACK_LANGUAGE
end

function Localization.Init()
    stripPolishDiacriticsFromLocale(localizations['pl-pl'])
end

Localization.Init()
