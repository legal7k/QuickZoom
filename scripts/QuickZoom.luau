-- QuickZoom 0.2 | VISE | 1.0.2.1
local DISTANCE, SECONDS = 30, 4
local ui = require("game_ui")
local n, input = vise.native, vise.input
local pulse = 0
local previous, active, blocked = nil, false, false
local left, check = 0, 0

local function setDistance(value)
    vise.events.emit("x3gps.quickzoom",value>0 and 1 or 0)
    pulse=.15
end
local function restore()
    if active then
        setDistance(0)
        active=false
        vise.log("[QuickZoom] automatic zoom restored")
    end
end
local function gameplay()
    return n.available() and not ui.is_menu_open()
        and vise.gameui.phone.is_open()==false
        and n.call("CAMERA::IS_SCREEN_FADED_IN","->b")
        and n.call("CAMERA::IS_GAMEPLAY_CAM_RENDERING","->b")
        and not n.call("CLOCK::_IS_CLOCK_PAUSED","->b")
end
local function tick(dt)
    if blocked then return end
    local down=input.pad_is_down("DPAD_DOWN")
    local tap=down and previous==false
    previous=down
    if not active and not tap then return end
    check=check-dt
    if tap or check<=0 then
        check=.08
        if not gameplay() then restore();return end
    end
    if tap then
        left=SECONDS
        active=true
        vise.log("[QuickZoom] Down, x3GPS percent "..DISTANCE)
    end
    left=left-dt
    if (left<=0 and not down) or not input.pad_connected() then restore();return end
    pulse=pulse-dt
    if tap or pulse<=0 then setDistance(DISTANCE) end
end
vise.on_tick(function(dt)
    local ok,err=pcall(tick,dt)
    if not ok then
        blocked=true
        pcall(restore)
        vise.log("[QuickZoom] disabled: "..tostring(err))
    end
end)
vise.on_unload(function() pcall(restore) end)
vise.log("[QuickZoom] 0.2 loaded")

