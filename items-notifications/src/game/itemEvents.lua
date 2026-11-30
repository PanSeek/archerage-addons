---@type table<NotificationReason, ItemReasonStyle>
local REASONS = {
    ADD       = { sign = '+', color = COLORS.GREEN },
    EXPIRED   = { sign = '-', color = COLORS.RED },
    CONSUMED  = { sign = '-', color = COLORS.RED },
    DESTROYED = { sign = '-', color = COLORS.RED },
    CONVERTED = { sign = '-', color = COLORS.RED },
}

---@type table<string, NotificationReason>
local REMOVED_STATES = {
    consume = 'CONSUMED',
    destroy = 'DESTROYED',
    conversion = 'CONVERTED',
}

---@param linkText string
---@param reason NotificationReason
---@param count number?
local function notify(linkText, reason, count)
    local item = Inventory.ItemFromLink(linkText)
    if not item then
        return
    end

    local data = Inventory.Describe(item) ---@cast data NotificationAddData
    data.reason = reason
    data.sign = REASONS[reason].sign
    data.color = REASONS[reason].color
    data.count = count or 1

    NotificationManager.Add(data)
end

---@param linkText string
---@param count number
function ItemAdded(linkText, count)
    notify(linkText, 'ADD', count)
end

---@param linkText string
function ItemExpired(linkText)
    notify(linkText, 'EXPIRED', 1)
end

---@param linkText string
---@param count number
---@param state 'destroy' | 'consume' | 'conversion'
function ItemRemoved(linkText, count, state)
    notify(linkText, REMOVED_STATES[state] or 'CONVERTED', count)
end
