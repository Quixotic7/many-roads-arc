-- many-roads for arc iii - based on grid version by boreal ground, adapted by Michael P Jones and Alex Beels
-- Arc adaption by Michael P Jones
-- Morse code rendering by Alex Beels
MR = {}
MR.exclude_files = { 'many-roads.lua', 'many-roads-data.lua', 'init.lua', 'lib.lua', 'rake_data.lua' }
MR.sel_i = 1
MR.led_b = 6
MR.led_s = 15
MR.led_dit = 3
MR.led_dah = 15
MR.led_offset = 40
MR.arc_size = 64
MR.scripts = {}
MR.init = function()
    arc_res(1, 6)
    local exclude_lookup = {}
    for i = 1, #MR.exclude_files do
        exclude_lookup[MR.exclude_files[i]] = true
    end
    for _, i in ipairs(fs_list_files()) do
        if i:match("%.lua$") and not exclude_lookup[i] and not i:match("^pset_") then
            if #MR.scripts <= MR.arc_size then
                table.insert(MR.scripts, i)
            end
        end
    end
    print('-------')
    print('installed iii scripts:')
    for i = 1, #MR.scripts do
        print(i .. ': ' .. MR.scripts[i])
    end
    MR.draw_sel();
end
MR.morse = {
    a = '.-',
    b = '-...',
    c = '-.-.',
    d = '-..',
    e = '.',
    f = '..-.',
    g = '--.',
    h = '....',
    i = '..',
    j = '.---',
    k = '-.-',
    l = '.-..',
    m = '--',
    n = '-.',
    o = '---',
    p = '.--.',
    q = '--.-',
    r = '.-.',
    s = '...',
    t = '-',
    u = '..-',
    v = '...-',
    w = '.--',
    x = '-..-',
    y = '-.--',
    z = '--..'
}
MR.levels = {
    ['-'] = MR.led_dah,
    ['.'] = MR.led_dit
}
MR.renderChar = function(offset, size, c)
    -- print('rendering "' .. c .. '" at offset ' .. offset)
    local leds = MR.morse[c]
    if not leds then
        -- Consider printing a very dim placeholder
        -- print("No such character, skipping")
        return offset
    end
    if offset + #leds > size then
        -- print("Insufficient space, stopping")
        return -1
    end
    for i = 1, #leds do
        local ditdah = string.sub(leds, i, i)
        -- print(ditdah .. ": " .. MR.levels[ditdah])
        local position = (offset + i + 47) % 64 + 1
        arc_led(2, position, MR.levels[ditdah])
    end
    return offset + #leds
end
MR.render = function(f)
    local offset = 0
    local name = string.lower(f)
    -- print('preparing to render "' .. name .. '"')
    arc_led_ring(2, 0)
    for i = 1, #name do
        local c = string.sub(name, i, i)
        -- Render only the basename
        if c == '.' then
            return
        end
        offset = MR.renderChar(offset, MR.arc_size, c)
        if offset == -1 then
            -- out of room
            return
        end
        offset = offset + 1
        if offset > MR.arc_size then
            return
        end
    end
end
MR.draw_sel = function()
    arc_led_all(0)
    for i = 1, #MR.scripts do
        local l = (i + MR.led_offset) % MR.arc_size
        local b = (i == MR.sel_i) and MR.led_s or MR.led_b
        arc_led(1, i + MR.led_offset, b)
    end
    MR.render(MR.scripts[MR.sel_i])
    arc_refresh()
end
MR.is_valid = function()
    if #MR.scripts < 1 then return false end
    if z == 0 then return false end
    return true
end
MR.load_print = function()
    print('loading ' .. MR.sel_i .. ': ' .. MR.scripts[MR.sel_i])
end
MR.event_arc = function (n, d)
    if #MR.scripts < 1 then return end
    MR.sel_i = ((MR.sel_i - 1 + d) % #MR.scripts) + 1
    MR.draw_sel()
    -- print('selected ' .. MR.sel_i .. ': ' .. MR.scripts[MR.sel_i])
end