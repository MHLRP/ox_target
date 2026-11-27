if not lib.checkDependency('qbx_core', '1.18.0', true) then return end

local QBX = exports.qbx_core
local utils = require 'client.utils'

---@diagnostic disable-next-line: duplicate-set-field
-- Primary job only: HasGroup also counts multijob entries, so jobs you are no longer working would show their target options.
function utils.hasPlayerGotGroup(filter)
    return QBX:HasPrimaryGroup(filter)
end
