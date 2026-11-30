---@alias NotificationReason 'CONSUMED' | 'DESTROYED' | 'CONVERTED' | 'EXPIRED' | 'ADD'
---@alias NotificationPreviewColor 'GREEN' | 'RED'
---@alias NotificationSign '+' | '-'

---@class NotificationManager
---@field notifications NotificationData[]

---@class NotificationData
---@field sign NotificationSign
---@field itemId number
---@field itemGrade number?
---@field itemName string
---@field countAll number
---@field color number[]
---@field combo number?
---@field count number
---@field reason NotificationReason
---@field iconPath string?
---@field gradeIconPath string?
---@field overIconPath string?
---@field text string?
---@field isTest boolean
---@field remaining number
---@field age number

---@class NotificationPreviewData
---@field sign NotificationSign
---@field color number[]
---@field count number
---@field reason NotificationReason
---@field itemId number

---@class NotificationAddData : InventoryItemFields
---@field isTest boolean?
---@field sign NotificationSign
---@field color number[]
---@field count number
---@field reason NotificationReason
