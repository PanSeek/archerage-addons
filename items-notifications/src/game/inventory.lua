---@class Inventory
Inventory = {}

local BAG_ID = 1
local DEFAULT_CAPACITY = 150

---@return number
local function getCapacity()
    local capacity = X2Bag:Capacity()
    if type(capacity) == 'number' and capacity > 0 then
        return capacity
    end
    return DEFAULT_CAPACITY
end

---@param slot number
---@return ItemInfo?
function Inventory.GetSlotItem(slot)
    return X2Bag:GetBagItemInfo(BAG_ID, slot)
end

---@param itemId number
---@param itemGrade number?
---@return number
function Inventory.CountByItemIdAndGrade(itemId, itemGrade)
    local result = 0
    for slot = 1, getCapacity() do
        local info = Inventory.GetSlotItem(slot)
        if info and info.itemType == itemId and info.itemGrade == itemGrade and info.name then
            result = result + (X2Bag:ItemStack(slot) or 1)
        end
    end
    return result
end

---@param itemId number
---@return ItemInfo?
function Inventory.GetItemByType(itemId)
    if type(X2Item.GetItemInfoByType) ~= 'function' then
        return nil
    end

    local item = X2Item:GetItemInfoByType(itemId)
    if type(item) ~= 'table' then
        return nil
    end
    return item
end

---@param linkText string
---@return ItemInfo?
function Inventory.ItemFromLink(linkText)
    return X2Item:InfoFromLink(linkText)
end

---@param item ItemInfo
---@return InventoryItemFields
function Inventory.Describe(item)
    return {
        itemId = item.itemType,
        itemGrade = item.itemGrade,
        itemName = item.name,
        countAll = Inventory.CountByItemIdAndGrade(item.itemType, item.itemGrade),
        iconPath = item.icon,
        gradeIconPath = item.gradeIcon,
        overIconPath = item.overIcon,
    }
end
