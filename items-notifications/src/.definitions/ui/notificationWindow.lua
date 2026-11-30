---@class NotificationWindow
---@field root NotificationWindowRoot?
---@field rows NotificationRow[]

---@class NotificationWindowRoot : Window
---@field background ColorDrawable
---@field dragHandle Window

---@class NotificationRow
---@field icon IconDrawable
---@field overIcon IconDrawable
---@field gradeIcon IconDrawable
---@field text Label
---@field data NotificationData?
---@field str string?
---@field alpha number?
---@field color number[]?
---@field paths table<string, string?>
