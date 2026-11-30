---@param args table<string, any>
function DebugChat(args)
    if not DEBUG_MODE then
        return
    end

    local parts = {}
    for name, value in pairs(args) do
        parts[#parts + 1] = string.format('%s: %s', name, tostring(value) or 'nil')
    end

    X2Chat:DispatchChatMessage(CMF_SYSTEM, string.format('[%s:DEBUG] %s', ADDON_NAME or 'nil', table.concat(parts, ', ')))
end
