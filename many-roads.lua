-- many-roads for arc iii - based on grid version by boreal ground, adapted by Michael P Jones and Alex Beels
-- Arc adaption by Michael P Jones
-- Morse code rendering by Alex Beels
-- print("many-roads arc v1.3")
fs_run_file("many-roads-data.lua")
function event_arc(n, d)
    MR.event_arc(n,d)
end

-- Forces OOM error to reset device
local function oom_nuke()
    for ch = 1,16 do midi_cc(123, 0, ch) end
    local nuke = {}
    while true do nuke[#nuke + 1] = string.rep("\0", 1000000) end
end

function event_arc_key(z)
    if not MR or not MR.is_valid() then return end
    local sfn = event_arc_key
    MR.load_print()
    local n = MR.scripts[MR.sel_i]
    MR = nil
    event_arc = nil
    collectgarbage()
    require(n)

    -- This will wrap the event_arc_key from the script, detect 3 button presses and restart device when detected
    -- Comment out if you don't want this
    local script_key = (event_arc_key ~= sfn) and event_arc_key or nil
    local prev, iii = 0, 0
    event_arc_key = function(a, b, ...)
        local zz = b or a
        if zz == 1 then
            local t = get_time()
            iii = (t - prev <= 0.5) and iii + 1 or 1
            prev = t
            if iii >= 3 then oom_nuke() end
        end
        if script_key then return script_key(a, b, ...) end
    end
end

MR.init()