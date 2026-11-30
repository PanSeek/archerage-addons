---@type FormatGroup[]
local FORMATS = {
    { formats = { '@sign@count', '@count' }, chance = 100 },
    { formats = { '@name', '(@name)' }, chance = 15 },
    { formats = { '@countAll', '(@countAll)' }, chance = 90 },
    { formats = { '@action', '(@action)' }, chance = 30 },
    { formats = { '@id' }, chance = 5 },
    { formats = { '@combo', '[@combo]', '(@combo)', 'x@combo', '[x@combo]', '(x@combo)' }, chance = 40 },
}

---@param n number
---@return number
local function getFactorial(n)
    local count = 1
    for i = 2, n do
        count = count * i
    end
    return count
end

---@param index number
---@param selected number
---@param combinations number
---@return number
local function calculateFormatsCount(index, selected, combinations)
    if index > #FORMATS then
        return combinations * getFactorial(selected)
    end

    local group = FORMATS[index]
    local count = 0

    if group.chance < 100 then
        count = count + calculateFormatsCount(index + 1, selected, combinations)
    end

    count = count + calculateFormatsCount(index + 1, selected + 1, combinations * #group.formats)

    return count
end

---@return number
function GetFormatsCount()
    return calculateFormatsCount(1, 0, 1)
end

-- function GetFormatsCount()
--     local count = 1
--     for _, group in ipairs(FORMATS) do
--         local variants = #group.formats
--         if group.chance < 100 then
--             variants = variants + 1
--         end

--         count = count * variants
--     end

--     return count
-- end

---@return string
function GetRandomFormat()
    local result = {}

    for _, group in ipairs(FORMATS) do
        if group.chance >= 100 or math.random(100) <= group.chance then
            local formats = group.formats
            result[#result + 1] = formats[math.random(#formats)]
        end
    end

    for i = #result, 2, -1 do
        local j = math.random(i)
        result[i], result[j] = result[j], result[i]
    end

    return table.concat(result, ' ')
end
