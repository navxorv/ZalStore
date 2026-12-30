local genv = (type(getgenv) == "function" and getgenv()) or _G
if genv.__ZAL_PRE_UNLOAD then
    pcall(genv.__ZAL_PRE_UNLOAD)
end

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local ref = cloneref or function(x) return x end
local uis = ref(game:GetService("UserInputService"))
local gs = ref(game:GetService("GuiService"))
local okTenFoot, isTenFoot = pcall(gs.IsTenFootInterface, gs)
local isMobile = not (okTenFoot and isTenFoot) and uis.TouchEnabled and not uis.KeyboardEnabled

local wrap = type(newcclosure) == "function" and newcclosure or function(f) return f end
local threads, hooks = {}, {}
local origGcinfo

genv.__ZAL_PRE_UNLOAD = function()
    for _, th in pairs(threads) do
        pcall(task.cancel, th)
    end
    for target, orig in pairs(hooks) do
        if type(hookfunction) == "function" then
            pcall(hookfunction, target, orig)
        end
    end
    if origGcinfo and type(getrenv) == "function" then
        local renv = getrenv()
        if type(renv) == "table" then
            renv.gcinfo = origGcinfo
        end
    end
    table.clear(threads)
    table.clear(hooks)
    genv.__ZAL_PRE_UNLOAD = nil
end

if isMobile then
    pcall(function()
        if type(filtergc) ~= "function" or type(hookfunction) ~= "function" then
            return
        end
        local c0 = filtergc("function", { StartLine = 4284, IgnoreExecutor = true }, true)
            or filtergc("function", { StartLine = 2582, IgnoreExecutor = true }, true)
        local c1 = filtergc("function", { StartLine = 1063, IgnoreExecutor = true }, true)
            or filtergc("function", { StartLine = 1503, IgnoreExecutor = true }, true)

        if type(c0) == "function" then
            local ok, orig = pcall(hookfunction, c0, wrap(function()
                return "Cancel"
            end))
            if ok and type(orig) == "function" then
                hooks[c0] = orig
            end
        end

        if type(c1) == "function" then
            table.insert(threads, task.spawn(function()
                while task.wait() do
                    c1()
                end
            end))
        end
    end)
else
    pcall(function()
        if type(getrenv) ~= "function" then
            return
        end
        local renv = getrenv()
        if type(renv) ~= "table" or type(renv.gcinfo) ~= "function" then
            return
        end
        local realGcinfo = renv.gcinfo
        origGcinfo = realGcinfo
        local rng = Random.new()
        local base = math.clamp(realGcinfo(), 4000, 18000)
        local fakeGC = base
        local minGC, maxGC = math.max(1024, base - 500), base + 2500

        renv.gcinfo = wrap(function()
            if checkcaller and checkcaller() then
                return realGcinfo()
            end
            return fakeGC
        end)

        table.insert(threads, task.spawn(function()
            while task.wait(1) do
                fakeGC = math.clamp(fakeGC + rng:NextInteger(-120, 150), minGC, maxGC)
            end
        end))
    end)
end
