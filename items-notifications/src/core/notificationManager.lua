---@class NotificationManager
NotificationManager = {
    notifications = {}, ---@type NotificationData[]
}

local SAMPLE_ITEM_IDS = {
    23633,

    8022,
    8081,
    3411,
    8067,
    8080,
    2201,
    1386,
    17715,
    8023,
    8085,
    8027,
    8086,
    8076,
    8077,
    8078,
    8082,
    8084,
    8079,
    8083,

    8318,
    8320,
    17774,
    17775,
    17776,
    8319,
    16325,
    15632,

    8256,
    8337,
    8343,
    16327,

    32103,
    19450,
    19410,
    19411,
    19412,
    19448,
    19402,
    19403,
    19404,
    19449,
    19407,
    19408,
    19409,

    30898,
    30899,
    30900,
    30902,
    30903,
    30905,
}
local SAMPLE_REMOVE_REASONS = { 'CONSUMED', 'EXPIRED', 'DESTROYED', 'CONVERTED' } ---@type NotificationReason[]
local SAMPLE_MAX_COUNT = 20

---@param data NotificationAddData
local function appendNotification(data)
    ---@type NotificationData
    local notification = {
        sign = data.sign,
        itemName = data.itemName,
        itemId = data.itemId,
        itemGrade = data.itemGrade,
        countAll = data.countAll,
        color = data.color,
        reason = data.reason,
        count = data.count,
        iconPath = data.iconPath,
        overIconPath = data.overIconPath,
        gradeIconPath = data.gradeIconPath,
        isTest = data.isTest == true,
        combo = 1,
        remaining = Config.notifications.lifetimeMs,
        age = 0,
    }
    NotificationManager.notifications[#NotificationManager.notifications + 1] = notification
    Events.Emit('notification:added', notification)
end

---@param data NotificationPreviewData
function NotificationManager.AddPreview(data)
    local item = Inventory.GetItemByType(data.itemId)
    local notification = item and Inventory.Describe(item) or {
        itemId = data.itemId,
        itemName = Localization.GetStr(LocalizationKeys.settings.notificationWindow.preview.sampleItem),
        countAll = 0,
    }
    notification.sign = data.sign
    notification.color = data.color
    notification.reason = data.reason
    notification.count = data.count
    notification.isTest = true

    appendNotification(notification)
end

---@param data NotificationAddData
function NotificationManager.Add(data)
    if not Config.notifications.merge then
        return appendNotification(data)
    end

    local isTest = data.isTest == true
    for _, v in ipairs(NotificationManager.GetAll()) do
        if v.itemId == data.itemId
            and v.itemGrade == data.itemGrade
            and v.sign == data.sign
            and v.reason == data.reason
            and v.isTest == isTest then
            v.combo = v.combo + 1
            v.count = v.count + data.count
            v.countAll = data.countAll

            if Config.notifications.resetLifetimeOnMerge then
                v.remaining = Config.notifications.lifetimeMs
            end

            Events.Emit('notification:merged', v)
            return
        end
    end

    return appendNotification(data)
end

---@param index number
---@return NotificationData?
function NotificationManager.GetAt(index)
    return NotificationManager.notifications[index]
end

---@return NotificationData[]
function NotificationManager.GetAll()
    return NotificationManager.notifications
end

function NotificationManager.Clear()
    NotificationManager.notifications = {}
end

function NotificationManager.ClearSamples()
    local list = NotificationManager.notifications
    local idx = 1

    for _, notification in ipairs(list) do
        if not notification.isTest then
            list[idx] = notification
            idx = idx + 1
        end
    end

    for i = #list, idx, -1 do
        list[i] = nil
    end
end

function NotificationManager.AddSamples()
    for i = 1, math.min(Config.notificationWindow.maxRows, #SAMPLE_ITEM_IDS) do
        local j = math.random(i, #SAMPLE_ITEM_IDS)
        SAMPLE_ITEM_IDS[i], SAMPLE_ITEM_IDS[j] = SAMPLE_ITEM_IDS[j], SAMPLE_ITEM_IDS[i]

        local isAdd = math.random(2) == 1
        NotificationManager.AddPreview({
            itemId = SAMPLE_ITEM_IDS[i],
            reason = isAdd and 'ADD' or SAMPLE_REMOVE_REASONS[math.random(#SAMPLE_REMOVE_REASONS)],
            sign = isAdd and '+' or '-',
            color = isAdd and COLORS.GREEN or COLORS.RED,
            count = math.random(SAMPLE_MAX_COUNT),
        })
    end
end

---@param deltaTime number
---@param visibleCount number
function NotificationManager.Tick(deltaTime, visibleCount)
    local dt = math.max(0, deltaTime or 0)
    local list = NotificationManager.notifications

    for i = 1, math.min(visibleCount, #list) do
        local notification = list[i]
        notification.age = notification.age + dt
        notification.remaining = notification.remaining - dt
    end

    for i = #list, 1, -1 do
        if list[i].remaining <= 0 then
            local removed = table.remove(list, i)
            Events.Emit('notification:removed', removed)
        end
    end
end
