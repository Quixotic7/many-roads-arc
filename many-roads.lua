-- many-roads for arc iii - based on grid version by boreal ground, adapted by Michael P Jones and Alex Beels
-- Arc adaption by Michael P Jones
-- Morse code rendering by Alex Beels
-- print("many-roads arc v1.2")
fs_run_file("many-roads-data.lua")
function event_arc(n, d)
    MR.event_arc(n,d)
end

function event_arc_key(z)
    if not MR or not MR.is_valid() then return end
    MR.load_print()
    local n = MR.scripts[MR.sel_i]
    MR = nil
    event_arc = nil
    collectgarbage()
    require(n)
end

MR.init()