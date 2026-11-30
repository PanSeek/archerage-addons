---@class Events
Events = {}

local listeners = {} ---@type table<EventName, fun(...)[]>

---@overload fun(name: 'settings:changed', fn: EventSettingsChangedHandler)
---@overload fun(name: 'settings:reset', fn: EventSettingsResetHandler)
---@overload fun(name: 'notification:added', fn: EventNotificationAddedHandler)
---@overload fun(name: 'notification:merged', fn: EventNotificationMergedHandler)
---@overload fun(name: 'notification:removed', fn: EventNotificationRemovedHandler)
---@param name EventName
---@param fn fun(...)
function Events.On(name, fn)
    listeners[name] = listeners[name] or {}
    table.insert(listeners[name], fn)
end

---@overload fun(name: 'settings:changed', fn: EventSettingsChangedHandler)
---@overload fun(name: 'settings:reset', fn: EventSettingsResetHandler)
---@overload fun(name: 'notification:added', fn: EventNotificationAddedHandler)
---@overload fun(name: 'notification:merged', fn: EventNotificationMergedHandler)
---@overload fun(name: 'notification:removed', fn: EventNotificationRemovedHandler)
---@param name EventName
---@param fn fun(...)
function Events.Off(name, fn)
    local list = listeners[name]
    if not list then
        return
    end

    for i = #list, 1, -1 do
        if list[i] == fn then
            table.remove(list, i)
        end
    end
end

---@overload fun(name: 'settings:changed', path: SettingsPath, value: any)
---@overload fun(name: 'settings:reset')
---@overload fun(name: 'notification:added', notification: NotificationData)
---@overload fun(name: 'notification:merged', notification: NotificationData)
---@overload fun(name: 'notification:removed', notification: NotificationData)
---@param name EventName
---@param ... any
function Events.Emit(name, ...)
    local list = listeners[name]
    if not list then
        return
    end

    for _, fn in ipairs(list) do
        fn(...)
    end
end
