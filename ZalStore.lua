local genv = (type(getgenv) == "function" and getgenv()) or _G

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local uis = game:GetService("UserInputService")
local gs = game:GetService("GuiService")
local okTenFoot, isTenFoot = pcall(gs.IsTenFootInterface, gs)
local isMobile = not (okTenFoot and isTenFoot) and uis.TouchEnabled and not uis.KeyboardEnabled

local wrap = type(newcclosure) == "function" and newcclosure or function(f) return f end

if isMobile then
    if not genv.__ZAL_MOBILE_INIT then
        genv.__ZAL_MOBILE_INIT = true
        pcall(function()
            if type(filtergc) ~= "function" or type(hookfunction) ~= "function" then
                return
            end
            local Closure_0 = filtergc("function", {
                StartLine = 4284,
                IgnoreExecutor = true,
            }, true)
            local Closure_1 = filtergc("function", {
                StartLine = 1063,
                IgnoreExecutor = true,
            }, true)
            if type(Closure_0) == "function" then
                hookfunction(Closure_0, wrap(function()
                    return "Cancel"
                end))
            end
            if type(Closure_1) == "function" then
                task.spawn(function()
                    while task.wait() do
                        Closure_1()
                    end
                end)
            end
        end)
    end
else
    if not genv.__ZAL_GC_INIT then
        genv.__ZAL_GC_INIT = true
        pcall(function()
            if type(getrenv) ~= "function" then
                return
            end
            local renv = getrenv()
            if type(renv) ~= "table" or type(renv.gcinfo) ~= "function" then
                return
            end
            local realGcinfo = renv.gcinfo
            local rng = Random.new()
            local fakeGC = rng:NextInteger(5000, 20000)
            renv.gcinfo = wrap(function()
                if checkcaller and checkcaller() then
                    return realGcinfo()
                end
                return fakeGC
            end)
            task.spawn(function()
                while task.wait(1) do
                    fakeGC = rng:NextInteger(5000, 20000)
                end
            end)
        end)
    end
end
