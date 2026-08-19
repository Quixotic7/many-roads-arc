-- many-roads for arc iii - based on grid version by boreal ground, adapted by Michael P Jones
print("many-roads arc v1.1")
local exclude_files = {'many-roads.lua', 'init.lua', 'lib.lua', 'rake_data.lua'}
local sel_i = 1
local led_b = 6
local led_s = 15
local led_offset = 40
local arc_size = 64

arc_res(1, 6)

local exclude_lookup = {}
for i = 1, #exclude_files do
    exclude_lookup[exclude_files[i]] = true
end
local filtered_list = {}
for _, i in ipairs(fs_list_files()) do
    if i:match("%.lua$") and not exclude_lookup[i] and not i:match("^pset_") then
        if #filtered_list <= arc_size then
            table.insert(filtered_list, i)
        end
    end
end
local scripts = filtered_list
print('-------')
print('installed iii scripts:')
for i = 1, #scripts do
    print(i .. ': ' .. scripts[i])
end
function draw_sel()
    arc_led_all(0)

    for i = 1, #scripts do
        local l = (i + led_offset) % arc_size
        local b = (i == sel_i) and led_s or led_b 
        arc_led(1, i + led_offset, b)
    end
    arc_refresh()
end
draw_sel()

function event_arc(n,d)
    if #scripts < 1 then return end
    sel_i = ((sel_i -1 + d) % #scripts) + 1
    draw_sel()
    print('selected ' .. sel_i .. ': ' .. scripts[sel_i])
end

function is_valid()
    if #scripts < 1 then return false end
    if z == 0 then return false end
    return true
end

function load_print()
    print('loading ' .. sel_i .. ': ' .. scripts[sel_i])
end

function event_arc_key(z)
    if not is_valid() then return end
    
    load_print()
    
    local n = scripts[sel_i]
    draw_sel = nil
    event_arc = nil
    is_valid = nil
    load_print = nil
    exclude_files = nil
    scripts = nil
    collectgarbage()
    require(n)
end