local state = {}

local isActive = false

---@return boolean
function state.isActive()
    return isActive
end

---@param value boolean
function state.setActive(value)
    local wasActive = isActive
    isActive = value

    if value then
        SendNuiMessage('{"event": "visible", "state": true}')
    elseif wasActive then
        -- Hide before the scan loop wakes from its Wait, so the eye does not linger.
        -- Focus stays with the loop exit / select callback. Clearing it here runs
        -- after onSelect and steals the cursor from the menu that option just opened.
        SendNuiMessage('{"event": "visible", "state": false}')
    end
end

local nuiFocus = false

---@return boolean
function state.isNuiFocused()
    return nuiFocus
end

---@param value boolean
function state.setNuiFocus(value, cursor)
    if value then SetCursorLocation(0.5, 0.5) end

    nuiFocus = value
    SetNuiFocus(value, cursor or false)
    SetNuiFocusKeepInput(value)
end

local isDisabled = false

---@return boolean
function state.isDisabled()
    return isDisabled
end

---@param value boolean
function state.setDisabled(value)
    isDisabled = value
end

return state
