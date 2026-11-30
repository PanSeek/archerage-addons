---@alias LocalizationLanguageType
---| 'auto'
---| 'de-de'
---| 'en-us'
---| 'id-id'
---| 'ja-jp'
---| 'ko-kr'
---| 'pl-pl'
---| 'ru-ru'
---| 'uk-ua'
---| 'zh-cn'
---| 'zh-tw'

---@alias LocalizationTranslationSource 'native' | 'human' | 'machine' | 'ai'

---@class LocalizationLanguage
---@field general LocalizationLanguage_General
---@field addon LocalizationLanguage_Addon
---@field settings LocalizationLanguage_Settings
---@field actions LocalizationLanguage_Actions
---@field formats LocalizationLanguage_Formats

---@class LocalizationLanguage_General
---@field translation LocalizationTranslation?
---@field nameNative string
---@field nameEnglish string

---@class LocalizationLanguage_Addon
---@field name string
---@field author string
---@field thanks string

---@class LocalizationLanguage_Actions
---@field ['ADD'] string
---@field ['CONSUMED'] string
---@field ['EXPIRED'] string
---@field ['DESTROYED'] string
---@field ['CONVERTED'] string

---@class LocalizationLanguage_Formats
---@field sign string
---@field count string
---@field countAll string
---@field name string
---@field action string
---@field id string
---@field combo string

---@class LocalizationTranslation
---@field authors LocalizationTranslationAuthor[]
---@field reviewed boolean

---@class LocalizationTranslationAuthor
---@field name string
---@field source LocalizationTranslationSource
