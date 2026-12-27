-- Deobfuscated by Fischer Deobf

if
    (function()
        if game ~= nil then
            if game.ClassName ~= "DataModel" then
                return false, 155578009
            end

            if typeof and typeof(game.Players) ~= "Instance" then
                return false, 155578009
            end
            return (type and pcall and rawget and rawset) ~= nil, 155578009
        end

        return false, 155578009
    end)()
then
    local n = 117490804

    local function fn()
        local RunService = game:GetService("RunService")
        local ok, result = pcall(game.GetService, game, "TweenService")
        local index = { Speed = 1, Lite = false, Native = ok and result ~= nil }
        index.__index = index

        local function fn2(arg, out, inOut)
            return { In = arg, Out = out, InOut = inOut }, 26619506
        end

        local function fn3(arg)
            return 1 - math.cos(arg * 3.1415926535897931 / 2)
        end

        local n2 = 300571418

        local function fn4(arg)
            local sin = math.sin
            local n3 = arg * 3.1415926535897931

            if n2 ~= 410008029 then
                n2 = bit32.bxor(n2, 3097073831)
            end

            return sin(n3 / 2)
        end

        local function fn5(arg)
            return -(math.cos(3.1415926535897931 * arg) - 1) / 2
        end

        n2 = 410008029

        local easing = {
            Linear = function(arg)
                return arg
            end,
            Quad = fn2(function(arg)
                return arg * arg
            end, function(arg)
                return 1 - (1 - arg) * (1 - arg)
            end, function(arg)
                if arg < 0.5 then
                    local n3 = 2 * arg * arg
                    if n3 then
                        return n3
                    end
                end

                return 1 - (-2 * arg + 2) ^ 2 / 2
            end),
            Cubic = fn2(function(arg)
                return arg ^ 3
            end, function(arg)
                return 1 - (1 - arg) ^ 3
            end, function(arg)
                if arg < 0.5 then
                    local n3 = 4 * arg ^ 3
                    if n3 then
                        return n3
                    end
                end

                return 1 - (-2 * arg + 2) ^ 3 / 2
            end),
            Quart = fn2(function(arg)
                return arg ^ 4
            end, function(arg)
                return 1 - (1 - arg) ^ 4
            end, function(arg)
                if arg < 0.5 then
                    local n3 = 8 * arg ^ 4
                    if n3 then
                        return n3
                    end
                end

                return 1 - (-2 * arg + 2) ^ 4 / 2
            end),
            Quint = fn2(function(arg)
                return arg ^ 5
            end, function(arg)
                return 1 - (1 - arg) ^ 5
            end, function(arg)
                if arg < 0.5 then
                    local n3 = 16 * arg ^ 5
                    if n3 then
                        return n3
                    end
                end

                return 1 - (-2 * arg + 2) ^ 5 / 2
            end),
            Sine = fn2(fn3, fn4, fn5),
        }

        local function fn6(arg)
            if arg ~= 0 then
                return 2 ^ (10 * (arg - 1))
            end
            return 0
        end

        local function fn7(arg)
            if arg ~= 1 then
                return 1 - 2 ^ (-10 * arg)
            end
            return 1
        end

        local n3 = 395170287

        easing.Expo = fn2(fn6, fn7, function(arg)
            local flag = arg == 0

            if bit32.bxor(n3, 396077483) ~= 1472580 then
                n3 = bit32.bxor(n3, 3043079459)
            end

            if flag then
                return 0
            end

            if arg ~= 1 then
                if arg < 0.5 then
                    local n4 = 2 ^ (20 * arg - 10) / 2
                    if n4 then
                        return n4
                    end
                end

                return (2 - 2 ^ (-20 * arg + 10)) / 2
            end

            return 1
        end)

        easing.Back = fn2(function(arg)
            return 2.70158 * arg ^ 3 - 1.70158 * arg * arg
        end, function(arg)
            return 1 + 2.70158 * (arg - 1) ^ 3 + 1.70158 * (arg - 1) ^ 2
        end, function(arg)
            if arg < 0.5 then
                local n4 = (2 * arg) ^ 2 * (7.189819 * arg - 2.5949095) / 2
                if n4 then
                    return n4
                end
            end

            return ((2 * arg - 2) ^ 2 * (3.5949095 * (2 * arg - 2) + 2.5949095) + 2) / 2
        end)

        local function fn8(arg)
            if arg ~= 0 then
                if arg ~= 1 then
                    return -2 ^ (10 * (arg - 1)) * math.sin((arg - 1 - 0.1) * 6.2831853071795862 / 0.4)
                end
                return 1
            end

            return 0
        end

        easing.Elastic = fn2(fn8, function(arg)
            if arg == 0 then
                return 0
            end

            if arg ~= 1 then
                return 2 ^ (-10 * arg) * math.sin((arg - 0.1) * 6.2831853071795862 / 0.4) + 1
            end
            return 1
        end, function(arg)
            if arg == 0 then
                return 0
            end

            if arg ~= 1 then
                if arg < 0.5 then
                    local n4 = -(2 ^ (20 * arg - 10) * math.sin((20 * arg - 10 - 0.1) * 6.2831853071795862 / 0.4)) / 2
                    if n4 then
                        return n4
                    end
                end

                return 2 ^ (-20 * arg + 10) * math.sin((20 * arg - 10 - 0.1) * 6.2831853071795862 / 0.4) / 2 + 1
            end

            return 1
        end)

        easing.Bounce = fn2(function(arg)
            return 1 - easing.Bounce.Out(1 - arg)
        end, function(arg)
            if not (arg < 0.36363636363636365) then
                if not (arg < 0.72727272727272729) then
                    if not (arg < 0.90909090909090906) then
                        return 7.5625 * (arg - 0.95454545454545459) ^ 2 + 0.984375
                    end
                    return 7.5625 * (arg - 0.81818181818181823) ^ 2 + 0.9375
                end

                return 7.5625 * (arg - 0.54545454545454541) ^ 2 + 0.75
            end

            return 7.5625 * arg * arg
        end, function(arg)
            if arg < 0.5 then
                local n4 = (1 - easing.Bounce.Out(1 - 2 * arg)) / 2
                if n4 then
                    return n4
                end
            end

            return (1 + easing.Bounce.Out(2 * arg - 1)) / 2
        end)

        index.Easing = easing

        local function fn9(arg)
            if type(arg) ~= "function" then
                if typeof(arg) ~= "EnumItem" then
                    if type(arg) == "string" then
                        local match, v = arg:match("^([%a]+)[%.%s]?([%a]*)$")
                        local v2 = easing[match]

                        if type(v2) == "table" then
                            local out = v2[v]

                            if not out then
                                out = v2.Out
                                if not out then
                                    return easing.Linear
                                end
                            end

                            return out
                        end

                        if type(v2) == "function" then
                            return v2
                        end
                    end

                    return easing.Quad.Out
                end

                if arg.EnumType ~= Enum.EasingStyle then
                    if arg.EnumType ~= Enum.EasingDirection then
                        return easing.Quad.Out
                    end
                    local v = easing.Quad[arg.Name]
                    if v then
                        return v
                    end
                    return easing.Quad.Out
                end

                local v = easing[arg.Name]

                if type(v) == "table" then
                    local out = v.Out

                    if not out then
                        out = easing.Linear
                        if not out then
                            return easing.Linear
                        end
                    end

                    return out
                end

                return easing.Linear
            end

            return arg
        end

        local tbl = {
            Linear = "Linear",
            Quad = "Quad",
            Cubic = "Cubic",
            Quart = "Quart",
            Quint = "Quint",
            Sine = "Sine",
            Expo = "Exponential",
            Exponential = "Exponential",
            Back = "Back",
            Elastic = "Elastic",
            Bounce = "Bounce",
            Circ = "Circular",
            Circular = "Circular",
        }

        local function fn10(arg)
            if type(arg) ~= "function" then
                if typeof(arg) ~= "EnumItem" then
                    if type(arg) ~= "string" then
                        return Enum.EasingStyle.Quad, Enum.EasingDirection.Out
                    end
                    local match, str = arg:match("^([%a]+)[%.%s]?([%a]*)$")

                    if match then
                        local v = tbl[match]

                        if v then
                            if str ~= "In" and str ~= "Out" and str ~= "InOut" then
                                str = "Out"
                            end

                            return Enum.EasingStyle[v], Enum.EasingDirection[str]
                        end
                    end

                    return Enum.EasingStyle.Quad, Enum.EasingDirection.Out
                end

                if arg.EnumType ~= Enum.EasingStyle then
                    if arg.EnumType ~= Enum.EasingDirection then
                        return Enum.EasingStyle.Quad, Enum.EasingDirection.Out
                    end
                    return Enum.EasingStyle.Quad, arg
                end

                return arg, Enum.EasingDirection.Out
            end

            return nil
        end

        local tbl2 = {
            number = true,
            Color3 = true,
            UDim2 = true,
            UDim = true,
            Vector2 = true,
            Vector3 = true,
            CFrame = true,
            Rect = true,
        }

        local tbl3 = { Color3 = true, UDim2 = true, Vector2 = true, Vector3 = true, CFrame = true }

        local function fn11(arg, arg2, arg3)
            local kind = typeof(arg)

            if kind ~= "number" or typeof(arg2) ~= "number" then
                if tbl3[kind] and typeof(arg2) == kind then
                    local ok2, result2 = pcall(arg.Lerp, arg, arg2, arg3)
                    if ok2 then
                        return result2
                    end
                end

                return arg2
            end

            return arg + (arg2 - arg) * arg3
        end

        local function fn12(arg, key, arg2)
            arg[key] = arg2
        end

        local function fn13(arg, key)
            return arg[key]
        end

        local index2 = {}
        index2.__index = index2

        index2.new = function()
            return setmetatable({ _callbacks = {}, _done = false, _cancelled = false }, index2)
        end

        index2.Then = function(arg, arg2)
            if type(arg2) ~= "function" then
                return arg
            end

            if arg._done then
                if arg._cancelled then
                    return arg
                end
                task.spawn(arg2)
                return arg
            end

            table.insert(arg._callbacks, arg2)
            return arg
        end

        index2.IsPlaying = function(arg)
            return not arg._done
        end

        local function fire(arg)
            if arg._done then
                return
            end
            arg._done = true
            local callbacks = arg._callbacks
            arg._callbacks = {}

            for _, callback in ipairs(callbacks) do
                task.spawn(callback)
            end
        end

        index2._fire = fire

        index2._part = function(arg, arg2)
            arg._pending = arg._pending - 1

            if not arg2 then
                arg._lost = arg._lost + 1
            end

            if arg._pending > 0 then
                return
            end

            if arg._done then
                return
            end

            if not (arg._total <= arg._lost) then
                arg:_fire()
                return
            end
            arg:Cancel()
        end

        index2.Cancel = function(arg)
            if arg._done then
                return
            end
            arg._cancelled = true
            arg._done = true
            arg._callbacks = {}

            if arg._onCancel then
                arg._onCancel()
            end
        end

        local list = {}
        local tbl4 = {}
        local obj = setmetatable({}, { __mode = "k" })

        local function fn14(arg)
            arg.alive = false

            if arg.kind ~= "native" then
                for i = #list, 1, -1 do
                    if list[i] == arg then
                        table.remove(list, i)
                        break
                    end
                end
            elseif arg.conn then
                arg.conn:Disconnect()
            end

            local v = obj[arg.target]

            if v then
                local v2, v3, v4 = pairs(arg.props)

                for k in v2, v3, v4 do
                    if v[k] == arg then
                        v[k] = nil
                    end
                end
            end
        end

        local function fn15(key, list2, arg)
            local v = obj[key]

            if v then
                for k in pairs(list2) do
                    local v2 = v[k]

                    if v2 and v2 ~= arg then
                        v[k] = nil

                        if v2.kind ~= "native" then
                            v2.props[k] = nil

                            if v2.from then
                                v2.from[k] = nil
                            end

                            if v2.state then
                                v2.state[k] = nil
                            end

                            if next(v2.props) == nil then
                                v2.handle:Cancel()
                            end
                        else
                            fn14(v2)
                            pcall(v2.tween.Cancel, v2.tween)
                            v2.handle:_part(false)
                        end
                    end
                end
            end
        end

        local connection
        local fn16

        local function fn17(arg)
            fn15(arg.target, arg.props, arg)
            arg.alive = true
            table.insert(list, arg)

            if not connection then
                connection = RunService.RenderStepped:Connect(function(deltaTime)
                    fn16(deltaTime)
                end)
            end

            local tbl5 = obj[arg.target]

            if not tbl5 then
                tbl5 = {}
                obj[arg.target] = tbl5
            end

            local v, v2, v3 = pairs(arg.props)

            for k in v, v2, v3 do
                tbl5[k] = arg
            end
        end

        local function fn18(target, list2, arg)
            local tbl5 = {}
            local tbl6 = {}

            for k, value in pairs(list2) do
                local ok2, result2 = pcall(fn13, target, k)

                if ok2 then
                    tbl5[k] = value

                    if arg then
                        tbl6[k] = result2
                    end
                end
            end

            return tbl5, tbl6
        end

        local function fn19(arg, arg2)
            arg.elapsed = arg.elapsed + arg2
            local n4 = math.clamp(arg.elapsed / arg.duration, 0, 1)
            local v = arg.easing(n4)
            local target = arg.target

            for k, prop in pairs(arg.props) do
                local v2 = pcall
                local v3

                if n4 >= 1 then
                    v3 = prop or fn11(arg.from[k], prop, v)
                else
                    v3 = fn11(arg.from[k], prop, v)
                    v2(fn12, target, k, v3)
                    continue
                end

                v2(fn12, target, k, v3)
            end

            return n4 >= 1
        end

        local function fn20(arg, arg2)
            local n4 = math.max(1, math.ceil(arg2 / 0.0083333333333333332))
            local n5 = arg2 / n4

            for i = 1, n4 do
                for _, value in pairs(arg.state) do
                    if value.mode ~= "value" then
                        value.velocity = value.velocity
                            + ((1 - value.alpha) * arg.stiffness - value.velocity * arg.damping) * n5
                        value.alpha = value.alpha + value.velocity * n5
                    else
                        value.velocity = value.velocity
                            + ((value.goal - value.value) * arg.stiffness - value.velocity * arg.damping) * n5
                        value.value = value.value + value.velocity * n5
                    end
                end
            end

            local flag = true

            for k, value in pairs(arg.state) do
                if value.mode ~= "value" then
                    if math.abs(1 - value.alpha) > 0.001 or math.abs(value.velocity) > 0.001 then
                        pcall(fn12, arg.target, k, fn11(value.from, value.goal, math.clamp(value.alpha, -0.6, 1.6)))
                        flag = false
                    else
                        pcall(fn12, arg.target, k, value.goal)
                    end
                else
                    if not (math.abs(value.goal - value.value) > 0.001) then
                        if not (math.abs(value.velocity) > 0.001) then
                            value.value = value.goal
                            value.velocity = 0
                        else
                            flag = false
                        end
                    else
                        flag = false
                    end

                    pcall(fn12, arg.target, k, value.value)
                end
            end

            return flag
        end

        local function fn21(arg, arg2)
            if arg.kind ~= "tween" then
                return fn20(arg, arg2)
            end
            return fn19(arg, arg2)
        end

        fn16 = function(arg)
            local n4 = math.min(arg, 0.1) * index.Speed
            table.clear(tbl4)
            local v = list

            for i = 1, #v do
                tbl4[i] = list[i]
            end

            for i = 1, #tbl4 do
                local v2 = tbl4[i]

                if v2.alive then
                    local ok2, result2 = pcall(fn21, v2, n4)
                    local flag = not ok2

                    if ok2 then
                        if not result2 then
                            continue
                        end
                    elseif not flag then
                        continue
                    end

                    fn14(v2)

                    if ok2 then
                        v2.handle:_fire()
                    end
                end
            end

            if #list ~= 0 or not connection then
                return
            end
            connection:Disconnect()
            connection = nil
        end

        local function fn22(handle, target, props, from, num, arg, arg2)
            local tbl5 = {}
            local tbl6 = {}
            local v, v2, v3 = pairs(props)

            for k, value in v, v2, v3 do
                local kind = typeof(value)

                if kind ~= typeof(from[k]) then
                    tbl6[k] = value
                elseif tbl2[kind] then
                    tbl5[k] = value
                else
                    tbl6[k] = value
                end
            end

            fn15(target, props, nil)
            local v4, v5, v6 = pairs(tbl6)

            for k, value in v4, v5, v6 do
                pcall(fn12, target, k, value)
            end

            local tweenInfo = TweenInfo.new(num / math.max(index.Speed, 0.05), arg, arg2)
            local tbl7 = obj[target]

            if not tbl7 then
                tbl7 = {}
                obj[target] = tbl7
            end

            handle._jobs = {}
            handle._pending = 0
            handle._lost = 0
            handle._total = 0
            local v7, v8, v9 = pairs(tbl5)

            for k, value in v7, v8, v9 do
                local ok2, tween = pcall(result.Create, result, target, tweenInfo, { [k] = value })

                if ok2 and tween then
                    local tbl8 = {
                        kind = "native",
                        target = target,
                        props = { [k] = value },
                        handle = handle,
                        tween = tween,
                        alive = true,
                    }

                    tbl8.conn = tween.Completed:Connect(function(playbackState)
                        if tbl8.alive then
                            fn14(tbl8)
                            handle:_part(playbackState == Enum.PlaybackState.Completed)
                        end
                    end)

                    tbl7[k] = tbl8
                    handle._pending = handle._pending + 1
                    handle._total = handle._total + 1
                    table.insert(handle._jobs, tbl8)
                else
                    pcall(fn12, target, k, value)
                end
            end

            if handle._total ~= 0 then
                handle._onCancel = function()
                    for _, job in ipairs(handle._jobs) do
                        if job.alive then
                            fn14(job)
                            pcall(job.tween.Cancel, job.tween)
                        end
                    end
                end

                local v10, v11, v12 = ipairs(handle._jobs)

                for _, value in v10, v11, v12 do
                    value.tween:Play()
                end

                return handle
            end

            handle:_fire()
            return handle
        end

        index.Tween = function(target, arg, arg2, arg3, arg4)
            local handle = index2.new()

            if arg4 then
                handle:Then(arg4)
            end

            if target then
                if arg then
                    local num = tonumber(arg2)

                    if num then
                        if num <= 0 then
                            fn15(target, arg, nil)
                            local v, v2, v3 = pairs(arg)

                            for k, value in v, v2, v3 do
                                pcall(fn12, target, k, value)
                            end

                            handle:_fire()
                            return handle
                        end
                    else
                        num = 0.25
                    end

                    if index.Lite then
                        fn15(target, arg, nil)
                        local v, v2, v3 = pairs(arg)

                        for k, value in v, v2, v3 do
                            pcall(fn12, target, k, value)
                        end

                        handle:_fire()
                        return handle
                    end

                    local props, from = fn18(target, arg, true)
                    if next(props) == nil then
                        handle:_fire()
                        return handle
                    end

                    if index.Native and typeof(target) == "Instance" then
                        local v, v2 = fn10(arg3)
                        if v then
                            return fn22(handle, target, props, from, num, v, v2)
                        end
                    end

                    local tbl5 = {
                        kind = "tween",
                        target = target,
                        props = props,
                        from = from,
                        duration = num,
                        easing = fn9(arg3),
                        elapsed = 0,
                        handle = handle,
                    }

                    handle._onCancel = function()
                        fn14(tbl5)
                    end

                    fn17(tbl5)
                    return handle
                end

                handle:_fire()
                return handle
            end

            handle:_fire()
            return handle
        end

        index.Spring = function(target, arg, arg2, arg3, arg4)
            local handle = index2.new()

            if arg4 then
                handle:Then(arg4)
            end

            if target then
                if arg then
                    if index.Lite then
                        fn15(target, arg, nil)
                        local v, v2, v3 = pairs(arg)

                        for k, value in v, v2, v3 do
                            pcall(fn12, target, k, value)
                        end

                        handle:_fire()
                        return handle
                    end

                    local props, v = fn18(target, arg, true)

                    if next(props) ~= nil then
                        local state = {}
                        local v2, v3, v4 = pairs(props)

                        for k, goal in v2, v3, v4 do
                            local v5 = v[k]

                            if type(v5) == "number" and type(goal) == "number" then
                                state[k] = { mode = "value", value = v5, velocity = 0, goal = goal }
                            else
                                state[k] = { mode = "alpha", alpha = 0, velocity = 0, from = v5, goal = goal }
                            end
                        end

                        local tbl5 = { kind = "spring", target = target, props = props, state = state }
                        tbl5.stiffness = tonumber(arg2) or 170
                        tbl5.damping = tonumber(arg3) or 14
                        tbl5.handle = handle

                        handle._onCancel = function()
                            fn14(tbl5)
                        end

                        fn17(tbl5)
                        return handle
                    end

                    handle:_fire()
                    return handle
                end

                handle:_fire()
                return handle
            end

            handle:_fire()
            return handle
        end

        index.Set = function(arg, arg2)
            if arg and arg2 then
                fn15(arg, arg2, nil)

                for k, value in pairs(arg2) do
                    pcall(fn12, arg, k, value)
                end
            end
        end

        local function fn23(k2)
            if k2.alive then
                for k, prop in pairs(k2.props) do
                    pcall(fn12, k2.target, k, prop)
                end

                fn14(k2)
                if k2.kind ~= "native" then
                    k2.handle:_fire()
                    return
                end
                pcall(k2.tween.Cancel, k2.tween)
                k2.handle:_part(true)
            end
        end

        index.Finish = function(arg)
            if arg then
                local tbl5 = {}

                for k, value in pairs(obj) do
                    local flag = k == arg

                    if flag or typeof(k) ~= "Instance" or typeof(arg) ~= "Instance" then
                        if not flag then
                            continue
                        end
                    else
                        local result2
                        flag, result2 = pcall(k.IsDescendantOf, k, arg)
                        if not flag then
                            continue
                        end

                        if result2 ~= true then
                            continue
                        end
                    end

                    for _, value2 in pairs(value) do
                        tbl5[value2] = true
                    end
                end

                for k in pairs(tbl5) do
                    fn23(k)
                end
            end
        end

        index.CancelAll = function(key)
            local v = obj[key]

            if v then
                local tbl5 = {}

                for _, value in pairs(v) do
                    tbl5[#tbl5 + 1] = value
                end

                for _, item in ipairs(tbl5) do
                    item.handle:Cancel()
                end
            end
        end

        index.IsTweening = function(key, arg)
            local v = obj[key]

            if v then
                if arg then
                    return v[arg] ~= nil
                end
                return next(v) ~= nil
            end

            return false
        end

        index.Group = function()
            local list2 = {}

            local function fn24(arg)
                if #list2 >= 32 then
                    for i = #list2, 1, -1 do
                        if not list2[i]:IsPlaying() then
                            table.remove(list2, i)
                        end
                    end
                end

                table.insert(list2, arg)
                return arg
            end

            return {
                Play = function(arg, arg2, arg3, arg4, arg5, arg6)
                    return fn24(index.Tween(arg2, arg3, arg4, arg5, arg6))
                end,
                Spring = function(arg, arg2, arg3, arg4, arg5, arg6)
                    return fn24(index.Spring(arg2, arg3, arg4, arg5, arg6))
                end,
                Cancel = function()
                    local v, v2, v3 = ipairs(list2)

                    for _, value in v, v2, v3 do
                        value:Cancel()
                    end

                    table.clear(list2)
                end,
            }
        end

        n = 117490805
        return 513017526, index
    end

    local motor = table.pack(fn())[2]
    local n2 = 236727458

    local function fn2()
        local function fn3(arg, arg2, arg3)
            return 407637518, Color3.fromRGB(arg, arg2, arg3)
        end

        local object = {
            Base = {
                "Body",
                "Card",
                "Tile",
                "Line",
                "Track",
                "Accent",
                "AccentLight",
                "AccentDark",
                "Text",
                "SubText",
                "Mute",
                "Good",
                "Warn",
                "Bad",
            },
            Derived = { "OnAccent", "BodyLit", "CardLit", "HeroLit", "AccentMid", "AccentSoft", "AccentDeep", "Well" },
            Roles = {},
        }

        local v, v2, v3 = ipairs(object.Base)

        for _, value in v, v2, v3 do
            table.insert(object.Roles, value)
        end

        local v4, v5, v6 = ipairs(object.Derived)

        for _, value in v4, v5, v6 do
            table.insert(object.Roles, value)
        end

        object.Fonts = {
            Hero = Enum.Font.GothamBlack,
            Title = Enum.Font.GothamBold,
            Body = Enum.Font.GothamMedium,
            Light = Enum.Font.Gotham,
        }

        object.Radius = { Window = 16, Card = 12, Tile = 10, Chip = 8, Small = 6 }

        object.mix = function(arg, arg2, arg3)
            return Color3.new(
                arg.R + (arg2.R - arg.R) * arg3,
                arg.G + (arg2.G - arg.G) * arg3,
                arg.B + (arg2.B - arg.B) * arg3
            )
        end

        local function fn4(arg)
            if not (arg <= 0.03928) then
                return ((arg + 0.055) / 1.055) ^ 2.4
            end
            return arg / 12.92
        end

        object.luminance = function(arg)
            return 0.2126 * fn4(arg.R) + 0.7152 * fn4(arg.G) + 0.0722 * fn4(arg.B)
        end

        object.contrast = function(arg, arg2)
            local v7 = object.luminance(arg)
            local v8 = object.luminance(arg2)

            if not (v7 < v8) then
                v8, v7 = v7, v8
            end

            return (v8 + 0.05) / (v7 + 0.05)
        end

        object.onColor = function(arg, arg2)
            if not (object.contrast(Color3.fromRGB(253, 252, 255), arg) >= 3) then
                return arg2
            end
            return Color3.fromRGB(253, 252, 255)
        end

        local function fn5(displayName, arg)
            local tbl = { DisplayName = displayName }
            local v7, v8, v9 = ipairs(object.Base)

            for _, value in v7, v8, v9 do
                local v10 = arg[value]
                tbl[value] = table.pack(fn3(v10[1], v10[2], v10[3]))[2]
            end

            local v10, tile

            if arg.Well then
                v10 = table.pack(fn3(arg.Well[1], arg.Well[2], arg.Well[3]))[2]
                    or object.mix(tbl.Body, Color3.new(0, 0, 0), 0.06)
            else
                v10 = object.mix(tbl.Body, Color3.new(0, 0, 0), 0.06)
                tbl.Well = v10
                tbl.BodyLit = object.mix(tbl.Body, tbl.Accent, 0.1)
                tbl.CardLit = object.mix(tbl.Card, tbl.Accent, 0.08)
                tbl.HeroLit = object.mix(tbl.Card, tbl.Accent, 0.3)
                tbl.AccentMid = object.mix(tbl.Accent, tbl.AccentDark, 0.5)
                tbl.AccentSoft = object.mix(tbl.Card, tbl.Accent, 0.26)
                tbl.AccentDeep = object.mix(tbl.Card, tbl.Accent, 0.55)
                tbl.OnAccent = object.onColor(tbl.Accent, object.mix(tbl.Body, Color3.new(0, 0, 0), 0.4))
                tile = tbl.Tile
                tbl.Primary = tbl.Card
                tbl.Secondary = tile
                tbl.Lit = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, tbl.AccentLight),
                    ColorSequenceKeypoint.new(1, tbl.AccentDark),
                })
                tbl.PreviewColors = { tbl.Accent, tbl.AccentDark, tbl.AccentLight }
                return tbl
            end

            tbl.Well = v10
            tbl.BodyLit = object.mix(tbl.Body, tbl.Accent, 0.1)
            tbl.CardLit = object.mix(tbl.Card, tbl.Accent, 0.08)
            tbl.HeroLit = object.mix(tbl.Card, tbl.Accent, 0.3)
            tbl.AccentMid = object.mix(tbl.Accent, tbl.AccentDark, 0.5)
            tbl.AccentSoft = object.mix(tbl.Card, tbl.Accent, 0.26)
            tbl.AccentDeep = object.mix(tbl.Card, tbl.Accent, 0.55)
            tbl.OnAccent = object.onColor(tbl.Accent, object.mix(tbl.Body, Color3.new(0, 0, 0), 0.4))
            tile = tbl.Tile
            tbl.Primary = tbl.Card
            tbl.Secondary = tile
            tbl.Lit = ColorSequence.new({
                ColorSequenceKeypoint.new(0, tbl.AccentLight),
                ColorSequenceKeypoint.new(1, tbl.AccentDark),
            })
            tbl.PreviewColors = { tbl.Accent, tbl.AccentDark, tbl.AccentLight }
            return tbl
        end

        local tbl = { Good = { 72, 218, 142 }, Warn = { 239, 204, 97 }, Bad = { 255, 92, 120 } }

        local function fn6(arg)
            for k, value in pairs(tbl) do
                arg[k] = value
            end

            return arg
        end

        local themes = {}

        local v7 = fn6({
            Body = { 21, 21, 21 },
            Card = { 11, 11, 11 },
            Tile = { 26, 25, 31 },
            Line = { 60, 45, 78 },
            Track = { 10, 10, 16 },
            Well = { 12, 12, 17 },
            Accent = { 135, 111, 163 },
            AccentLight = { 192, 132, 252 },
            AccentDark = { 90, 60, 159 },
            Text = { 220, 220, 228 },
            SubText = { 144, 129, 174 },
            Mute = { 135, 135, 135 },
        })

        themes["Default Quantum"] = fn5("Default Quantum", v7)

        local v8 = fn6({
            Body = { 11, 8, 24 },
            Card = { 19, 14, 37 },
            Tile = { 25, 19, 47 },
            Line = { 46, 35, 88 },
            Track = { 40, 31, 72 },
            Accent = { 104, 32, 250 },
            AccentLight = { 150, 96, 255 },
            AccentDark = { 58, 8, 168 },
            Text = { 250, 247, 255 },
            SubText = { 196, 178, 245 },
            Mute = { 150, 134, 196 },
        })

        themes.Purple = fn5("Purple", v8)

        local v9 = fn6({
            Body = { 24, 9, 13 },
            Card = { 37, 15, 21 },
            Tile = { 46, 19, 27 },
            Line = { 92, 36, 50 },
            Track = { 74, 30, 42 },
            Accent = { 238, 38, 86 },
            AccentLight = { 255, 112, 142 },
            AccentDark = { 150, 14, 52 },
            Text = { 255, 246, 248 },
            SubText = { 246, 180, 194 },
            Mute = { 194, 136, 148 },
        })

        themes.Crimson = fn5("Crimson", v9)

        local v10 = fn6({
            Body = { 7, 13, 25 },
            Card = { 13, 22, 41 },
            Tile = { 17, 28, 52 },
            Line = { 34, 60, 104 },
            Track = { 30, 50, 88 },
            Accent = { 30, 126, 255 },
            AccentLight = { 104, 178, 255 },
            AccentDark = { 12, 74, 186 },
            Text = { 244, 249, 255 },
            SubText = { 172, 202, 246 },
            Mute = { 122, 148, 192 },
        })

        themes.Ocean = fn5("Ocean", v10)

        local v11 = fn6({
            Body = { 6, 19, 15 },
            Card = { 11, 31, 25 },
            Tile = { 15, 38, 31 },
            Line = { 30, 76, 62 },
            Track = { 26, 64, 52 },
            Accent = { 16, 196, 118 },
            AccentLight = { 84, 232, 165 },
            AccentDark = { 8, 122, 76 },
            Text = { 244, 255, 249 },
            SubText = { 172, 236, 210 },
            Mute = { 118, 172, 148 },
        })

        themes.Emerald = fn5("Emerald", v11)

        local v12 = fn6({
            Body = { 24, 13, 8 },
            Card = { 38, 23, 14 },
            Tile = { 47, 29, 18 },
            Line = { 96, 58, 34 },
            Track = { 78, 48, 30 },
            Accent = { 255, 122, 32 },
            AccentLight = { 255, 176, 98 },
            AccentDark = { 190, 76, 12 },
            Text = { 255, 249, 244 },
            SubText = { 246, 208, 172 },
            Mute = { 192, 152, 122 },
        })

        themes.Sunset = fn5("Sunset", v12)

        local v13 = fn6({
            Body = { 8, 22, 16 },
            Card = { 15, 39, 27 },
            Tile = { 22, 53, 35 },
            Line = { 53, 101, 67 },
            Track = { 35, 75, 48 },
            Well = { 9, 29, 19 },
            Accent = { 205, 43, 65 },
            AccentLight = { 255, 211, 91 },
            AccentDark = { 137, 22, 39 },
            Text = { 255, 251, 235 },
            SubText = { 218, 235, 193 },
            Mute = { 151, 178, 146 },
        })

        themes.Christmas = fn5("Christmas", v13)
        object.Themes = themes
        local christmas = object.Themes.Christmas
        christmas.Good = table.pack(fn3(72, 202, 113))[2]
        christmas.Warn = table.pack(fn3(255, 205, 87))[2]
        christmas.Bad = table.pack(fn3(255, 78, 88))[2]
        christmas.PreviewColors = { christmas.Accent, table.pack(fn3(31, 145, 78))[2], christmas.AccentLight }

        local function fn7(arg)
            return math.floor(arg.R * 255 + 0.5) * 65536
                + math.floor(arg.G * 255 + 0.5) * 256
                + math.floor(arg.B * 255 + 0.5)
        end

        object.roleMap = function(arg, arg2)
            local tbl2 = {}

            for _, role in ipairs(object.Roles) do
                local v14 = fn7(arg[role])

                if tbl2[v14] == nil then
                    tbl2[v14] = arg2[role]
                end
            end

            return tbl2
        end

        local tbl2 = {
            { "GuiObject", "BackgroundColor3" },
            { "TextLabel", "TextColor3" },
            { "TextButton", "TextColor3" },
            { "TextBox", "TextColor3" },
            { "TextBox", "PlaceholderColor3" },
            { "ImageLabel", "ImageColor3" },
            { "ImageButton", "ImageColor3" },
            { "UIStroke", "Color" },
            { "ScrollingFrame", "ScrollBarImageColor3" },
        }

        local tbl3 = {}

        local function fn8(arg)
            local v14 = tbl3[arg.ClassName]
            if v14 then
                return v14
            end
            local tbl4 = {}

            for _, item in ipairs(tbl2) do
                if arg:IsA(item[1]) then
                    tbl4[#tbl4 + 1] = item[2]
                end
            end

            tbl3[arg.ClassName] = tbl4
            return tbl4
        end

        object.remap = function(arg, arg2, arg3)
            local v14 = object.roleMap(arg2, arg3)
            local count = 0

            local function fn9(arg4)
                local v15, v16, v17 = ipairs(fn8(arg4))

                for _, value in v15, v16, v17 do
                    local v18 = v14[fn7(arg4[value])]

                    if v18 then
                        arg4[value] = v18
                        count += 1
                    end
                end

                if arg4:IsA("UIGradient") and arg4.Name == "Tone" then
                    local tbl4 = {}
                    local v18, v19, v20 = ipairs(arg4.Color.Keypoints)
                    local flag = false

                    for k, value in v18, v19, v20 do
                        local v21 = v14[fn7(value.Value)]

                        if v21 then
                            flag = true
                        end

                        tbl4[k] = ColorSequenceKeypoint.new(value.Time, v21 or value.Value)
                    end

                    if flag then
                        arg4.Color = ColorSequence.new(tbl4)
                        count += 1
                    end
                end

                return 55326873
            end

            fn9(arg)

            for _, descendant in ipairs(arg:GetDescendants()) do
                fn9(descendant)
            end

            return count
        end

        n2 = 236727459
        return 152638036, object
    end

    local v = table.pack(fn2())[2]
    local n3 = 118130129

    local function fn3()
        local object = {}
        local TextService = game:GetService("TextService")
        local purple = v.Themes.Crimson

        local function c(num, num2, num3)
            return Color3.fromRGB(num, num2, num3)
        end

        object.C = c
        object.KeepFont = setmetatable({}, { __mode = "k" })

        object.Hex = function(arg, arg2)
            local accentLight = arg2 or purple.AccentLight

            if typeof(arg) ~= "Color3" then
                if type(arg) ~= "string" then
                    return accentLight
                end
                local str = arg:gsub("#", ""):gsub("%s+", "")

                if #str == 6 then
                    local num = tonumber(str:sub(1, 2), 16)
                    local num2 = tonumber(str:sub(3, 4), 16)
                    local num3 = tonumber(str:sub(5, 6), 16)
                    if num and num2 and num3 then
                        return c(num, num2, num3)
                    end
                end

                return accentLight
            end

            return arg
        end

        object.ToHex = function(arg)
            return string.format(
                "#%02X%02X%02X",
                math.clamp(math.floor(arg.R * 255 + 0.5), 0, 255),
                math.clamp(math.floor(arg.G * 255 + 0.5), 0, 255),
                math.clamp(math.floor(arg.B * 255 + 0.5), 0, 255)
            )
        end

        local tbl = {
            Frame = true,
            TextLabel = true,
            TextButton = true,
            TextBox = true,
            ImageLabel = true,
            ImageButton = true,
            ScrollingFrame = true,
            ViewportFrame = true,
            CanvasGroup = true,
            VideoFrame = true,
        }

        local function fn4(arg, key, arg2)
            arg[key] = arg2
        end

        local function fn5(arg, list)
            for k, value in pairs(list) do
                if k ~= "Children" and k ~= "Parent" then
                    arg[k] = value
                end
            end
        end

        object.h = function(className, guiObject, arg)
            local instance = Instance.new(className)
            guiObject = guiObject or {}

            if tbl[className] and guiObject.BorderSizePixel == nil then
                instance.BorderSizePixel = 0
            end

            if not pcall(fn5, instance, guiObject) then
                for k, value in pairs(guiObject) do
                    if k ~= "Children" and k ~= "Parent" then
                        pcall(fn4, instance, k, value)
                    end
                end
            end

            if guiObject.Children then
                for _, child in ipairs(guiObject.Children) do
                    child.Parent = instance
                end
            end

            instance.Parent = guiObject.Parent or arg
            return instance
        end

        object.corner = function(arg, arg2)
            local h = object.h
            local tbl2 = {}
            local udim = UDim.new

            if arg2 then
                arg = arg or 6
            else
                arg2 = 0

                if not arg then
                    arg = 6
                    tbl2.CornerRadius = udim(arg2, arg)
                    return h("UICorner", tbl2)
                end
            end

            tbl2.CornerRadius = udim(arg2, arg)
            return h("UICorner", tbl2)
        end

        object.stroke = function(arg, arg2, arg3)
            return object.h("UIStroke", {
                Color = arg or purple.Accent,
                Transparency = arg2 or 0.7,
                Thickness = arg3 or 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            })
        end

        object.gradient = function(list, arg)
            local tbl2 = {}

            for i, item in ipairs(list) do
                tbl2[i] = ColorSequenceKeypoint.new((i - 1) / math.max(#list - 1, 1), item)
            end

            return object.h("UIGradient", { Color = ColorSequence.new(tbl2), Rotation = arg or 90 })
        end

        object.padding = function(arg, arg2, arg3, arg4)
            return object.h("UIPadding", {
                PaddingTop = UDim.new(0, arg or 0),
                PaddingRight = UDim.new(0, arg2 or 0),
                PaddingBottom = UDim.new(0, arg3 or 0),
                PaddingLeft = UDim.new(0, arg4 or 0),
            })
        end

        object.listLayout = function(arg, arg2, horizontalAlignment)
            local h = object.h
            local tbl2 = { Padding = UDim.new(0, arg or 4) }
            local horizontal

            if arg2 then
                horizontal = Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
            else
                horizontal = Enum.FillDirection.Vertical
            end

            tbl2.FillDirection = horizontal
            tbl2.HorizontalAlignment = horizontalAlignment or Enum.HorizontalAlignment.Center
            tbl2.SortOrder = Enum.SortOrder.LayoutOrder
            return h("UIListLayout", tbl2)
        end

        local tbl2 = {
            Font = true,
            TextSize = true,
            Color = true,
            Align = true,
            VAlign = true,
            Wrapped = true,
            Rich = true,
            Size = true,
            Position = true,
            Anchor = true,
            ZIndex = true,
            Truncate = true,
            Children = true,
            Parent = true,
        }

        object.label = function(arg, arg2)
            local guiObject = arg2 or {}

            local guiObject2 = {
                BackgroundTransparency = 1,
                Text = arg or "",
                Font = guiObject.Font or Enum.Font.Gotham,
                TextSize = guiObject.TextSize or 13,
                TextColor3 = guiObject.Color or purple.Text,
                TextXAlignment = guiObject.Align or Enum.TextXAlignment.Left,
                TextYAlignment = guiObject.VAlign or Enum.TextYAlignment.Center,
                TextWrapped = guiObject.Wrapped or false,
                RichText = guiObject.Rich or false,
            }

            if guiObject.Size then
                guiObject2.Size = guiObject.Size
            end

            if guiObject.Position then
                guiObject2.Position = guiObject.Position
            end

            if guiObject.Anchor then
                guiObject2.AnchorPoint = guiObject.Anchor
            end

            if guiObject.ZIndex then
                guiObject2.ZIndex = guiObject.ZIndex
            end

            if guiObject.Truncate then
                guiObject2.TextTruncate = Enum.TextTruncate.AtEnd
            end

            if guiObject.Children then
                guiObject2.Children = guiObject.Children
            end

            for k, value in pairs(guiObject) do
                if not tbl2[k] then
                    guiObject2[k] = value
                end
            end

            return object.h("TextLabel", guiObject2, guiObject.Parent)
        end

        object.Trim = function(arg)
            if type(arg) ~= "string" then
                return ""
            end
            return (arg:gsub("^%s+", ""):gsub("%s+$", ""))
        end

        object.TextHeight = function(arg, arg2, arg3, arg4)
            if arg then
                if arg ~= "" then
                    return TextService:GetTextSize(
                        arg,
                        arg3 or 11,
                        arg2 or Enum.Font.Gotham,
                        Vector2.new(arg4 or 150, 10000)
                    ).Y
                end
                return 0
            end

            return 0
        end

        local str = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

        object.RandomName = function(arg)
            local n4 = arg or 16
            local tbl3 = {}

            for i = 1, n4 do
                local n5 = math.random(1, #str)
                tbl3[i] = ("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"):sub(n5, n5)
            end

            return table.concat(tbl3)
        end

        object.Protect = function(arg, parent)
            local genv

            if getgenv then
                genv = getgenv() or _G
            else
                genv = _G
            end

            if genv.HIDEUI then
                arg.Parent = genv.HIDEUI
                return
            end

            if gethui then
                arg.Parent = gethui()
                return
            end

            if syn then
                if syn.protect_gui then
                    pcall(syn.protect_gui, arg)
                    arg.Parent = parent
                    return
                end

                arg.Parent = parent
                return
            end

            arg.Parent = parent
        end

        object.MakeDraggable = function(arg, arg2, guiObject, arg3, arg4)
            arg3 = arg3 or function(arg5, arg6)
                return arg5:Connect(arg6)
            end

            local flag = false
            local v2
            local vector2
            local position
            local flag2 = false
            local n4

            if guiObject.TouchEnabled then
                if guiObject.KeyboardEnabled then
                    n4 = 6
                else
                    n4 = 12
                end
            else
                n4 = 6
            end

            local function fn6()
                flag = false
                v2 = nil
                vector2 = nil
                position = nil
                flag2 = false
            end

            local function fn7(input)
                if flag then
                    return
                end

                if
                    input.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end

                if arg2 and arg2.Parent then
                    flag = true
                    v2 = input
                    vector2 = Vector2.new(input.Position.X, input.Position.Y)
                    position = arg2.Position
                    flag2 = false

                    input.Changed:Connect(function()
                        if input.UserInputState ~= Enum.UserInputState.End then
                            if input.UserInputState ~= Enum.UserInputState.Cancel then
                                return
                            end
                            fn6()
                            return
                        end

                        fn6()
                    end)
                end
            end

            local function fn8(child)
                if child and child:IsA("GuiObject") then
                    if child:IsA("TextButton") then
                        return
                    end

                    if child:IsA("ImageButton") then
                        return
                    end

                    if child:IsA("TextBox") then
                        return
                    end
                    child.InputBegan:Connect(fn7)
                end
            end

            if arg then
                fn8(arg)

                for _, child in ipairs(arg:GetChildren()) do
                    fn8(child)
                end

                arg.ChildAdded:Connect(fn8)
            end

            arg3(guiObject.InputChanged, function(input)
                if flag and arg2 and arg2.Parent and vector2 and position then
                    if v2 and v2.UserInputType == Enum.UserInputType.MouseButton1 then
                        local ok, result = pcall(function()
                            return guiObject:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
                        end)

                        if ok and result == false then
                            fn6()
                            return
                        end
                    end

                    if
                        input == v2
                        or v2 and v2.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
                        or input.UserInputType == Enum.UserInputType.Touch
                    then
                        local n5 = Vector2.new(input.Position.X, input.Position.Y) - vector2

                        if not flag2 and n4 <= n5.Magnitude then
                            flag2 = true
                        end

                        if flag2 then
                            arg2.Position = UDim2.new(
                                position.X.Scale,
                                position.X.Offset + n5.X,
                                position.Y.Scale,
                                position.Y.Offset + n5.Y
                            )

                            if arg4 then
                                arg4()
                            end
                        end
                    end
                end
            end)

            arg3(guiObject.InputEnded, function(input)
                if flag then
                    if input ~= v2 then
                        if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                            if input.UserInputType ~= Enum.UserInputType.Touch then
                                return
                            end
                            fn6()
                            return
                        end

                        fn6()
                        return
                    end

                    fn6()
                end
            end)
        end

        n3 = 118130128
        return 149783223, object
    end

    local v2 = table.pack(fn3())[2]

    local function fn4(arg)
        local str = tostring(arg or "")
        if #str ~= 2 then
            return nil
        end

        if str:match("^%a%a$") then
            local v3 = string.upper(str)
            local tbl = {}

            for i = 1, 2 do
                tbl[i] = utf8.char(127462 + (string.byte(v3, i) - 65))
            end

            return table.concat(tbl)
        end

        return nil
    end

    local n4 = 211316271

    local function fn5()
        local UserInputService = game:GetService("UserInputService")
        local h = v2.h
        local corner = v2.corner
        local stroke = v2.stroke
        local radius = v.Radius
        local fonts = v.Fonts
        local color = Color3.new(1, 1, 1)
        local object

        object = {
            Icons = {
                home = "rbxassetid://10723407389",
                crown = "rbxassetid://10709818626",
                rocket = "rbxassetid://10734934585",
                wifi = "rbxassetid://10747382504",
                globe = "rbxassetid://10723404337",
                cpu = "rbxassetid://10709813383",
                clock = "rbxassetid://10709805144",
                play = "rbxassetid://10734923549",
                shield = "rbxassetid://10734951367",
                star = "rbxassetid://10734966248",
                trash = "rbxassetid://10747362241",
                search = "rbxassetid://10734943674",
                settings = "rbxassetid://10734950309",
                user = "rbxassetid://10747373176",
                link = "rbxassetid://10723426722",
                copy = "rbxassetid://10709812159",
                right = "rbxassetid://10709791437",
                down = "rbxassetid://10709790948",
                close = "rbxassetid://10747384394",
                minus = "rbxassetid://10734896206",
                maximize = "rbxassetid://10734886735",
                palette = "rbxassetid://10734910430",
                layers = "rbxassetid://10723424505",
                activity = "rbxassetid://10709752035",
                check = "rbxassetid://10709790644",
                arrow = "rbxassetid://10709768347",
                chat = "rbxassetid://10734888000",
                music = "rbxassetid://10734900215",
                users = "rbxassetid://10747373426",
                gauge = "rbxassetid://10723395708",
                server = "rbxassetid://10734949856",
                power = "rbxassetid://10734930466",
                sliders = "rbxassetid://10734963191",
                info = "rbxassetid://10723415903",
                save = "rbxassetid://10734941499",
                key = "rbxassetid://10723416652",
                lock = "rbxassetid://10723434711",
                pin = "rbxassetid://10734922324",
                dashboard = "rbxassetid://10723424646",
                verified = "rbxassetid://10747374131",
                pointer = "rbxassetid://10734898355",
                bell = "rbxassetid://10709775704",
                alert = "rbxassetid://10709753149",
                checkCircle = "rbxassetid://10709790387",
                xCircle = "rbxassetid://10747383819",
                list = "rbxassetid://10723433811",
                chevrons = "rbxassetid://10709797508",
                eye = "rbxassetid://10723346959",
                eyeOff = "rbxassetid://10723346871",
                expand = "rbxassetid://10723346553",
                grip = "rbxassetid://10723405236",
            },
            Brands = {
                discord = { Icon = "rbxassetid://129297846250682" },
                tiktok = { Icon = "http://www.roblox.com/asset/?id=14620084334" },
            },
            brand = function(arg)
                if type(arg) ~= "string" then
                    return nil
                end
                return object.Brands[string.lower(arg)]
            end,
            Logo = "rbxassetid://123390582924074",
            Motion = {
                Fast = 0.12,
                Base = 0.2,
                Slow = 0.32,
                Ease = "Quint.Out",
                Pop = "Back.Out",
                Soft = "Sine.Out",
            },
            tone = function(guiObject, arg, arg2, arg3)
                guiObject.BackgroundColor3 = color
                return h(
                    "UIGradient",
                    { Name = "Tone", Color = ColorSequence.new(arg, arg2), Rotation = arg3 or 90 },
                    guiObject
                )
            end,
        }

        local image = "rbxassetid://266543268"
        local color2 = Color3.fromRGB(240, 230, 255)
        local n5 = 0.38
        local obj = setmetatable({}, { __mode = "k" })
        local obj2 = setmetatable({}, { __mode = "k" })

        local function fn6(arg)
            local n6 = 1

            if arg then
                while not arg:IsA("ScreenGui") do
                    local uiScale = arg:FindFirstChildOfClass("UIScale")

                    if uiScale and uiScale.Scale > 0 then
                        n6 *= uiScale.Scale
                    end

                    arg = arg.Parent
                    if not arg then
                        break
                    end
                end
            end

            if not (n6 <= 0) then
                return n6
            end
            return 1
        end

        local function fn7(arg)
            local v3 = obj2[arg]
            if v3 then
                return v3
            end
            local n6 = 1

            for _, descendant in ipairs(arg:GetDescendants()) do
                if descendant:IsA("GuiObject") and n6 < descendant.ZIndex then
                    n6 = descendant.ZIndex
                end
            end

            obj2[arg] = n6
            return n6
        end

        local function fn8(guiObject, arg, arg2)
            if motor.Lite then
                return
            end

            if not guiObject.Parent then
                return
            end
            local v3 = obj[guiObject]

            if v3 and v3.Parent then
                v3:Destroy()
            end

            obj[guiObject] = nil
            if not guiObject:FindFirstAncestorWhichIsA("ScreenGui") then
                return
            end
            local parent = guiObject
            local v4 = guiObject

            while true do
                if parent.Parent then
                    if not parent.Parent:IsA("ScreenGui") then
                        parent = parent.Parent
                        v4 = parent
                        continue
                    end

                    break
                end

                break
            end

            local absolutePosition = guiObject.AbsolutePosition
            local absoluteSize = guiObject.AbsoluteSize
            local absolutePosition2 = v4.AbsolutePosition
            local v5 = fn6(v4)
            local n6 = fn6(guiObject) / v5
            local n7 = absoluteSize.X / v5
            local n8 = absoluteSize.Y / v5
            if n7 < 2 then
                return
            end

            if n8 < 2 then
                return
            end
            local n9 = n7 / 2
            local n10 = n8 / 2

            if arg and arg2 then
                local n11 = (arg - absolutePosition.X) / v5
                local n12 = (arg2 - absolutePosition.Y) / v5

                if n11 >= 0 and n12 >= 0 and n11 <= n7 and n12 <= n8 then
                    n9 = n11
                    n10 = n12
                end
            end

            local guiObject2 = { Name = "ClickRipple" }

            if n8 ~= 0 then
                guiObject2.BackgroundTransparency = 1
                guiObject2.BorderSizePixel = 0
                guiObject2.ClipsDescendants = true
                guiObject2.Active = false
                guiObject2.ZIndex = fn7(v4) + 1
                guiObject2.Position = UDim2.fromOffset(
                    (absolutePosition.X - absolutePosition2.X) / v5,
                    (absolutePosition.Y - absolutePosition2.Y) / v5
                )
            end

            guiObject2.Size = UDim2.fromOffset(n7, n8)
            local Frame = h("Frame", guiObject2, v4)
            obj[guiObject] = Frame
            local uiCorner = guiObject:FindFirstChildOfClass("UICorner")

            if uiCorner then
                local cornerRadius = uiCorner.CornerRadius
                h("UICorner", { CornerRadius = UDim.new(cornerRadius.Scale, cornerRadius.Offset * n6) }, Frame)
            end

            local n11 = math.max(n9, n7 - n9)
            local n12 = math.max(n10, n8 - n10)
            local n13 = math.max(math.sqrt(n11 * n11 + n12 * n12) * 2, n8 * 1.4)

            motor.Tween(
                h("ImageLabel", {
                    Name = "Circle",
                    BackgroundTransparency = 1,
                    Image = image,
                    ImageColor3 = color2,
                    ImageTransparency = 0.68,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(0, 6, 0, 6),
                    Position = UDim2.fromOffset(n9, n10),
                    ZIndex = fn7(v4) + 2,
                    Active = false,
                }, Frame),
                { Size = UDim2.fromOffset(n13, n13), ImageTransparency = 1 },
                0.38,
                "Cubic.Out",
                function()
                    if Frame.Parent then
                        Frame:Destroy()
                    end

                    if obj[guiObject] == Frame then
                        obj[guiObject] = nil
                    end
                end
            )
        end

        object.holdScroll = function(arg)
            local tbl = {}
            local parent = arg.Parent

            if parent then
                repeat
                    if parent:IsA("ScrollingFrame") and parent.ScrollingEnabled then
                        parent.ScrollingEnabled = false
                        tbl[#tbl + 1] = parent
                    end

                    parent = parent.Parent
                until not parent
            end

            return function()
                for _, item in ipairs(tbl) do
                    item.ScrollingEnabled = true
                end

                tbl = {}
            end
        end

        local function highlight(arg, arg2)
            if arg then
                if arg:FindFirstChild("TopHighlight") then
                    return
                end

                local Frame = h("Frame", {
                    Name = "TopHighlight",
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BackgroundTransparency = 1 - (tonumber(arg2) or 0.055),
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 1),
                    ZIndex = 2,
                }, arg)

                h("UIGradient", {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.45, 0.45),
                        NumberSequenceKeypoint.new(1, 1),
                    }),
                }, Frame)

                return Frame
            end
        end

        object.highlight = highlight

        object.ripple = function(button)
            if not button or not button:IsA("GuiButton") then
                return
            end

            button.Activated:Connect(function(inputObject)
                inputObject = inputObject and inputObject.Position
                local v3 = pcall
                local x

                if inputObject then
                    x = inputObject.X
                    inputObject = inputObject.Y
                else
                    x = inputObject
                end

                v3(fn8, button, x, inputObject)
            end)
        end

        object.card = function(window, arg, arg2)
            local guiObject = arg2 or {}
            local v3 = window:Theme()
            local role = guiObject.Role or "Card"
            local v4

            if guiObject.Stroke then
                v4 = stroke(v3.Line, 0, 1) or nil
            else
                v4 = nil
            end

            local button = { Name = guiObject.Name or "Card" }
            local color3

            if guiObject.Tone then
                color3 = Color3.new(1, 1, 1)

                if not color then
                    color3 = v3[role]
                end
            else
                color3 = v3[role]
            end

            button.BackgroundColor3 = color3
            button.BackgroundTransparency = guiObject.Transparency or 0
            button.BorderSizePixel = 0
            button.Size = guiObject.Size or UDim2.new(1, 0, 0, guiObject.Height or 46)
            button.LayoutOrder = guiObject.Order or 0
            button.Visible = guiObject.Visible ~= false
            button.ZIndex = guiObject.ZIndex or 1
            button.ClipsDescendants = guiObject.Clip or false
            button.Children = { corner(guiObject.Radius or radius.Card), v4 }

            if guiObject.Auto then
                button.AutomaticSize = Enum.AutomaticSize.Y
            end

            if guiObject.Position then
                button.Position = guiObject.Position
            end

            if guiObject.Anchor then
                button.AnchorPoint = guiObject.Anchor
            end

            if guiObject.Button then
                button.Text = ""
                button.AutoButtonColor = false
            end

            local str

            if guiObject.Button then
                str = "TextButton"
            else
                str = "Frame"
            end

            local frame = h(str, button, arg)
            local tbl = { Frame = frame, Window = window, Role = role, Line = v4 }
            if guiObject.Tone then
                tbl.Tone = object.tone(frame, v3[guiObject.Tone[1]], v3[guiObject.Tone[2]], guiObject.Tone[3])
                return frame, tbl
            end
            return frame, tbl
        end

        local styles = {
            Hero = { fonts.Hero, 34, "Text" },
            Display = { fonts.Hero, 26, "Text" },
            HeaderTitle = { fonts.Hero, 20, "Text" },
            HeaderSub = { fonts.Body, 14, "SubText" },
            DialogTitle = { fonts.Title, 18, "Text" },
            DialogSub = { fonts.Light, 13, "Mute" },
            Menu = { fonts.Title, 16, "Text" },
            Title = { fonts.Title, 16, "Text" },
            Head = { fonts.Title, 14, "Text" },
            Body = { fonts.Body, 14, "Text" },
            Small = { fonts.Body, 13, "Text" },
            Sub = { fonts.Light, 13, "SubText" },
            Cap = { fonts.Light, 12, "Mute" },
            Tag = { fonts.Title, 12, "SubText" },
        }

        object.Styles = styles

        object.text = function(arg, arg2, arg3, arg4)
            local style = styles[arg3 or "Body"]
            local tbl = { Font = style[1], TextSize = style[2], Color = arg:Theme()[style[3]] }

            if arg4 then
                for k, value in pairs(arg4) do
                    tbl[k] = value
                end
            end

            return arg.TLabel(arg2, tbl)
        end

        object.plain = function(arg, arg2, arg3, arg4)
            local style = styles[arg3 or "Body"]
            local tbl = { Font = style[1], TextSize = style[2], Color = arg:Theme()[style[3]] }

            if arg4 then
                for k, value in pairs(arg4) do
                    tbl[k] = value
                end
            end

            return v2.label(arg2, tbl)
        end

        object.cardText = function(arg, parent, arg2, arg3, arg4)
            local tbl = arg4 or {}
            local left = tbl.Left or 16
            local right = tbl.Right or 16
            local padY = tbl.PadY or 14

            if type(arg3) ~= "string" or arg3 == "" then
                local v3 = object.text(arg, arg2, tbl.Style or "Head", {
                    Name = "Title",
                    Position = UDim2.fromOffset(left, 0),
                    Size = UDim2.new(1, -(left + right), 1, 0),
                    Truncate = true,
                    ZIndex = 3,
                    Parent = parent,
                })

                return v3, v3
            end

            local Frame = h("Frame", {
                Name = "Text",
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(left, 0),
                ZIndex = 2,
                Size = UDim2.new(1, -(left + right), 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Children = {
                    h("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }),
                    h("UIPadding", { PaddingTop = UDim.new(0, padY), PaddingBottom = UDim.new(0, padY) }),
                },
            }, parent)

            return Frame,
                object.text(arg, arg2, tbl.Style or "Head", {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Truncate = true,
                    LayoutOrder = 1,
                    ZIndex = 3,
                    Parent = Frame,
                }),
                (object.text(arg, arg3, "Sub", {
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Wrapped = true,
                    VAlign = Enum.TextYAlignment.Top,
                    LayoutOrder = 2,
                    ZIndex = 3,
                    Parent = Frame,
                }))
        end

        object.chipBox = function(arg, arg2, arg3)
            local guiObject = arg3 or {}

            local tbl = {
                Name = guiObject.Name or "Chip",
                BackgroundColor3 = arg:Theme()[guiObject.Role or "Well"],
                BackgroundTransparency = guiObject.Transparency or 0,
                BorderSizePixel = 0,
                AnchorPoint = guiObject.Anchor,
                Position = guiObject.Position,
                Size = guiObject.Size or UDim2.new(0, 80, 0, 28),
                ZIndex = guiObject.ZIndex or 3,
            }

            local children = {}
            local radius2 = guiObject.Radius or radius.Chip

            do
                local values = table.pack(corner(radius2))
                table.move(values, 1, values.n, 1, children)
            end

            tbl.Children = children
            return h("Frame", tbl, arg2)
        end

        object.icon = function(arg, image2, arg2, arg3, arg4)
            local tbl = {
                BackgroundTransparency = 1,
                Image = image2,
                ImageColor3 = arg3 or Color3.new(1, 1, 1),
                Size = UDim2.fromOffset(arg2, arg2),
                BorderSizePixel = 0,
            }

            if arg4 then
                for k, value in pairs(arg4) do
                    tbl[k] = value
                end
            end

            return h("ImageLabel", tbl, arg)
        end

        object.iconTile = function(arg, arg2, arg3, arg4, arg5)
            local tbl = arg5 or {}
            local v3 = arg:Theme()
            local flag = tbl.Natural == true
            local guiObject = { Name = "IconTile" }
            local fill = tbl.Fill

            if not fill then
                local str

                if flag then
                    str = "Line"
                else
                    str = "Tile"
                end

                fill = v3[str]
            end

            guiObject.BackgroundColor3 = fill
            guiObject.BorderSizePixel = 0
            guiObject.Size = UDim2.fromOffset(arg4, arg4)
            guiObject.AnchorPoint = tbl.Anchor
            guiObject.Position = tbl.Position
            local children = {}
            local radius2 = tbl.Radius or radius.Tile

            do
                local values = table.pack(corner(radius2))
                table.move(values, 1, values.n, 1, children)
            end

            guiObject.Children = children
            local Frame = h("Frame", guiObject, arg2)
            local tbl2 = { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0) }

            if flag then
                tbl2.ScaleType = Enum.ScaleType.Fit
            end

            local icon = object.icon
            local floor = math.floor
            local ratio = tbl.Ratio

            if not ratio then
                if flag then
                    ratio = 0.62
                else
                    ratio = 0.5
                end
            end

            local v4 = floor(arg4 * ratio)
            local color3

            if flag then
                color3 = Color3.new(1, 1, 1)

                if not color then
                    color3 = tbl.Color or v3.AccentLight
                end
            else
                color3 = tbl.Color or v3.AccentLight
            end

            return Frame, (icon(Frame, arg3, v4, color3, tbl2))
        end

        object.sectionTitle = function(arg, arg2, arg3, arg4, arg5)
            local n6 = arg5 or 0

            local Frame = h("Frame", {
                Name = "SectionTitle",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 30 + n6),
                LayoutOrder = arg4 or 0,
            }, arg2)

            return Frame,
                (object.text(
                    arg,
                    arg3,
                    "Menu",
                    {
                        Position = UDim2.new(0, 4, 0, n6),
                        Size = UDim2.new(1, -8, 0, 30),
                        Truncate = true,
                        Parent = Frame,
                    }
                ))
        end

        object.badge = function(arg, arg2, arg3, arg4)
            local guiObject = arg4 or {}
            local v3 = arg:Theme()
            local zIndex = guiObject.ZIndex or 3

            local Frame = h("Frame", {
                Name = guiObject.Name or "Badge",
                BackgroundColor3 = v3.Accent,
                BorderSizePixel = 0,
                Size = guiObject.Size or UDim2.new(0, 24, 0, 18),
                AnchorPoint = guiObject.Anchor,
                Position = guiObject.Position,
                LayoutOrder = guiObject.Order or 0,
                ZIndex = zIndex,
                Children = { corner(0, 1) },
            }, arg2)

            return Frame,
                (object.plain(arg, arg3, "Tag", {
                    Size = UDim2.new(1, 0, 1, 0),
                    Color = v3.OnAccent,
                    Align = Enum.TextXAlignment.Center,
                    TextSize = 12,
                    ZIndex = zIndex + 1,
                    Parent = Frame,
                }))
        end

        object.input = function(arg, arg2, arg3)
            local guiObject = arg3 or {}
            local v3 = arg:Theme()
            local zIndex = guiObject.ZIndex or 3
            local v4 = stroke(v3.Line, 0, 1)
            v4.Name = "Edge"

            local Frame = h("Frame", {
                Name = guiObject.Name or "InputPill",
                BackgroundColor3 = v3.Well,
                BorderSizePixel = 0,
                AnchorPoint = guiObject.Anchor,
                Position = guiObject.Position,
                Size = guiObject.Size or UDim2.new(1, 0, 0, 34),
                LayoutOrder = guiObject.Order or 0,
                ZIndex = zIndex,
                Children = { corner(guiObject.Radius or 12), v4 },
            }, arg2)

            local TextBox = h("TextBox", {
                Name = guiObject.BoxName or "Input",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 14, 0, 0),
                Size = UDim2.new(1, -28, 1, 0),
                Font = Enum.Font.GothamMedium,
                TextColor3 = v3.Text,
                PlaceholderColor3 = v3.Mute,
                PlaceholderText = guiObject.Placeholder or "Enter here...",
                TextSize = guiObject.TextSize or 14,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Text = guiObject.Text or "",
                ClearTextOnFocus = false,
                ZIndex = zIndex + 1,
            }, Frame)

            TextBox.Focused:Connect(function()
                motor.Tween(v4, { Color = arg:Theme().Accent }, 0.18, "Quad.Out")
            end)

            TextBox.FocusLost:Connect(function()
                motor.Tween(v4, { Color = arg:Theme().Line }, 0.22, "Quad.Out")
            end)

            return Frame, TextBox, v4
        end

        local tbl = {
            Normal = { W = 50, H = 28, Knob = 20, Pad = 4, Stretch = 6 },
            Compact = { W = 40, H = 22, Knob = 16, Pad = 3, Stretch = 4 },
        }

        object.switch = function(arg, arg2, arg3, arg4)
            local tbl2 = arg4 or {}
            local v3 = arg:Theme()
            local compact

            if tbl2.Compact then
                compact = tbl.Compact or tbl.Normal
            else
                compact = tbl.Normal
            end

            local knob = compact.Knob
            local pad = compact.Pad
            local n6 = compact.W - knob - compact.Pad

            local function fn9(arg5)
                local udim2 = UDim2.new
                local v4

                if arg5 then
                    v4 = n6 or pad
                else
                    v4 = pad
                    return udim2(0, v4, 0.5, 0)
                end

                return udim2(0, v4, 0.5, 0)
            end

            local accentLight

            if arg3 then
                accentLight = v3.AccentLight or v3.Line
            else
                accentLight = v3.Line
            end

            local edge = stroke(accentLight, 0, 1)
            edge.Name = "Edge"

            local guiObject = {
                Name = "Switch",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -(tbl2.Inset or 16), 0.5, 0),
                Size = UDim2.fromOffset(compact.W, compact.H),
            }

            local accent

            if arg3 then
                accent = v3.Accent or v3.Well
            else
                accent = v3.Well
            end

            guiObject.BackgroundColor3 = accent
            guiObject.BorderSizePixel = 0
            guiObject.Children = { corner(0, 1), edge }
            local Frame = h("Frame", guiObject, arg2)

            local guiObject2 = {
                Name = "Knob",
                AnchorPoint = Vector2.new(0, 0.5),
                Position = fn9(arg3),
                Size = UDim2.fromOffset(knob, knob),
            }

            local color3, Frame2, tbl3

            if arg3 then
                color3 = Color3.new(1, 1, 1)

                if not color then
                    color3 = v3.Mute
                end
            else
                color3 = v3.Mute
                guiObject2.BackgroundColor3 = color3
                guiObject2.BorderSizePixel = 0
                guiObject2.Children = { corner(0, 1) }
                Frame2 = h("Frame", guiObject2, Frame)

                tbl3 = {
                    Track = Frame,
                    Knob = Frame2,
                    Edge = edge,
                    State = arg3 == true,
                    Press = function(arg5)
                        tbl3.Held = arg5 == true

                        if arg5 then
                            local tween = motor.Tween
                            local tbl4 = { Size = UDim2.fromOffset(knob + compact.Stretch, knob) }
                            local udim2 = UDim2.new
                            local n7

                            if tbl3.State then
                                n7 = n6 - compact.Stretch or pad
                            else
                                n7 = pad
                                tbl4.Position = udim2(0, n7, 0.5, 0)
                                tween(Frame2, tbl4, 0.08, "Quad.Out")
                                return
                            end

                            tbl4.Position = udim2(0, n7, 0.5, 0)
                            tween(Frame2, tbl4, 0.08, "Quad.Out")
                            return
                        end

                        motor.Tween(
                            Frame2,
                            { Size = UDim2.fromOffset(knob, knob), Position = fn9(tbl3.State) },
                            0.12,
                            "Quad.Out"
                        )
                    end,
                    Set = function(arg5, arg6)
                        local v4 = arg:Theme()
                        tbl3.State = arg5 == true
                        tbl3.Held = false
                        local accent2

                        if tbl3.State then
                            accent2 = v4.Accent or v4.Well
                        else
                            accent2 = v4.Well
                        end

                        local accentLight2

                        if tbl3.State then
                            accentLight2 = v4.AccentLight or v4.Line
                        else
                            accentLight2 = v4.Line
                        end

                        local color4

                        if tbl3.State then
                            color4 = Color3.new(1, 1, 1)

                            if not color then
                                color4 = v4.Mute
                            end
                        else
                            color4 = v4.Mute
                        end

                        if arg6 ~= false then
                            motor.Tween(
                                Frame2,
                                { Position = fn9(tbl3.State), Size = UDim2.fromOffset(knob, knob) },
                                0.26,
                                "Back.Out"
                            )
                            motor.Tween(Frame2, { BackgroundColor3 = color4 }, 0.18, "Quad.Out")
                            motor.Tween(Frame, { BackgroundColor3 = accent2 }, 0.18, "Quad.Out")
                            motor.Tween(edge, { Color = accentLight2 }, 0.18, "Quad.Out")
                            return
                        end

                        motor.Set(
                            Frame2,
                            {
                                Position = fn9(tbl3.State),
                                Size = UDim2.fromOffset(knob, knob),
                                BackgroundColor3 = color4,
                            }
                        )
                        motor.Set(Frame, { BackgroundColor3 = accent2 })
                        motor.Set(edge, { Color = accentLight2 })
                    end,
                }

                return tbl3
            end

            guiObject2.BackgroundColor3 = color3
            guiObject2.BorderSizePixel = 0
            guiObject2.Children = { corner(0, 1) }
            Frame2 = h("Frame", guiObject2, Frame)

            tbl3 = {
                Track = Frame,
                Knob = Frame2,
                Edge = edge,
                State = arg3 == true,
                Press = function(arg5)
                    tbl3.Held = arg5 == true

                    if arg5 then
                        local tween = motor.Tween
                        local tbl4 = { Size = UDim2.fromOffset(knob + compact.Stretch, knob) }
                        local udim2 = UDim2.new
                        local n7

                        if tbl3.State then
                            n7 = n6 - compact.Stretch or pad
                        else
                            n7 = pad
                            tbl4.Position = udim2(0, n7, 0.5, 0)
                            tween(Frame2, tbl4, 0.08, "Quad.Out")
                            return
                        end

                        tbl4.Position = udim2(0, n7, 0.5, 0)
                        tween(Frame2, tbl4, 0.08, "Quad.Out")
                        return
                    end

                    motor.Tween(
                        Frame2,
                        { Size = UDim2.fromOffset(knob, knob), Position = fn9(tbl3.State) },
                        0.12,
                        "Quad.Out"
                    )
                end,
                Set = function(arg5, arg6)
                    local v4 = arg:Theme()
                    tbl3.State = arg5 == true
                    tbl3.Held = false
                    local accent2

                    if tbl3.State then
                        accent2 = v4.Accent or v4.Well
                    else
                        accent2 = v4.Well
                    end

                    local accentLight2

                    if tbl3.State then
                        accentLight2 = v4.AccentLight or v4.Line
                    else
                        accentLight2 = v4.Line
                    end

                    local color4

                    if tbl3.State then
                        color4 = Color3.new(1, 1, 1)

                        if not color then
                            color4 = v4.Mute
                        end
                    else
                        color4 = v4.Mute
                    end

                    if arg6 ~= false then
                        motor.Tween(
                            Frame2,
                            { Position = fn9(tbl3.State), Size = UDim2.fromOffset(knob, knob) },
                            0.26,
                            "Back.Out"
                        )
                        motor.Tween(Frame2, { BackgroundColor3 = color4 }, 0.18, "Quad.Out")
                        motor.Tween(Frame, { BackgroundColor3 = accent2 }, 0.18, "Quad.Out")
                        motor.Tween(edge, { Color = accentLight2 }, 0.18, "Quad.Out")
                        return
                    end

                    motor.Set(
                        Frame2,
                        { Position = fn9(tbl3.State), Size = UDim2.fromOffset(knob, knob), BackgroundColor3 = color4 }
                    )
                    motor.Set(Frame, { BackgroundColor3 = accent2 })
                    motor.Set(edge, { Color = accentLight2 })
                end,
            }

            return tbl3
        end

        object.releaseOnLift = function(arg, key, arg2)
            local heldPresses = arg.HeldPresses
            local heldPresses2

            if heldPresses then
                heldPresses2 = heldPresses
                arg2 = arg2 or true
            else
                heldPresses2 = {}
                arg.HeldPresses = heldPresses2

                local function fn9(input)
                    for k, input2 in pairs(heldPresses2) do
                        local flag, flag2

                        if input2 then
                            flag = input2.UserInputType == Enum.UserInputType.MouseButton1
                                and input.UserInputType == Enum.UserInputType.MouseButton1
                            flag2 = input2.UserInputType == Enum.UserInputType.Touch
                                and input.UserInputType == Enum.UserInputType.Touch
                                and input.TouchId == input2.TouchId
                        else
                            flag = input2
                            flag2 = input2
                        end

                        if input == input2 or flag or flag2 then
                            heldPresses2[k] = nil

                            if k.Held then
                                k.Press(false)
                            end
                        end
                    end
                end

                arg:Bind(UserInputService.InputEnded, fn9)
                arg:Bind(UserInputService.TouchEnded, fn9)

                if not arg2 then
                    arg2 = true
                    heldPresses2[key] = arg2
                    return
                end
            end

            heldPresses2[key] = arg2
        end

        object.toggleRow = function(arg, arg2, arg3)
            local description

            if type(arg3.Description) ~= "string" or arg3.Description == "" then
                description = nil
            else
                description = arg3.Description or nil
            end

            local icon

            if type(arg3.Icon) ~= "string" or arg3.Icon == "" then
                icon = nil
            else
                icon = arg3.Icon or nil
            end

            local height = arg3.Height

            if not height then
                if icon then
                    height = 58
                else
                    height = 48
                end
            end

            local guiObject, card = object.card(arg, arg2, {
                Button = true,
                Name = arg3.Name or "Toggle",
                Height = height,
                Auto = description ~= nil,
                Order = arg3.Order,
                Role = arg3.Role,
                Radius = arg3.Radius,
                Visible = arg3.Visible,
                Size = arg3.Size,
                Position = arg3.Position,
            })

            local n6 = 16

            if icon then
                object.iconTile(
                    arg,
                    guiObject,
                    icon,
                    36,
                    { Anchor = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0) }
                )
                n6 = 62
            end

            local v3, title, desc = object.cardText(
                arg,
                guiObject,
                arg3.Title,
                description,
                { Left = n6, Right = arg3.TextRight or 84, Style = arg3.Style }
            )
            local switch =
                object.switch(arg, guiObject, arg3.State == true, { Inset = arg3.Inset, Compact = height < 40 })

            local function fn9(state, arg4)
                local guiObject2 = {}
                local text

                if state then
                    text = arg:Theme().Text or arg:Theme().SubText
                else
                    text = arg:Theme().SubText
                end

                guiObject2.TextColor3 = text
                if arg4 ~= false then
                    motor.Tween(title, guiObject2, 0.18, "Quad.Out")
                    return
                end
                motor.Set(title, guiObject2)
            end

            fn9(switch.State, false)
            local set = switch.Set

            switch.Set = function(arg4, arg5)
                set(arg4, arg5)
                fn9(switch.State, arg5)
            end

            object.ripple(guiObject)

            guiObject.InputBegan:Connect(function(input)
                if
                    input.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end
                switch.Press(true)
                object.releaseOnLift(arg, switch, input)
            end)

            guiObject.MouseLeave:Connect(function()
                if switch.Held then
                    switch.Press(false)
                end
            end)

            return {
                Frame = guiObject,
                Card = card,
                Switch = switch,
                Title = title,
                Desc = desc,
                SetEnabled = function(arg4, arg5)
                    local n7

                    if arg4 then
                        n7 = 0
                    else
                        n7 = 0.5
                    end

                    local function fn10(arg6, arg7)
                        if arg5 ~= false then
                            motor.Tween(arg6, arg7, 0.2, "Quad.Out")
                        else
                            motor.Set(arg6, arg7)
                        end

                        return 146283098
                    end

                    fn10(title, { TextTransparency = n7 })

                    if desc then
                        fn10(desc, { TextTransparency = n7 })
                    end

                    fn10(switch.Track, { BackgroundTransparency = n7 })
                    fn10(switch.Knob, { BackgroundTransparency = n7 })
                    fn10(switch.Edge, { Transparency = n7 })
                end,
            }
        end

        object.slider = function(arg, arg2, arg3)
            local v3 = arg:Theme()
            local v4, card = object.card(arg, arg2, { Name = arg3.Name or "Slider", Height = 80, Order = arg3.Order })

            local title = object.text(arg, arg3.Title, "Head", {
                Name = "Title",
                Position = UDim2.new(0, 16, 0, 12),
                Size = UDim2.new(1, -108, 0, 24),
                Truncate = true,
                ZIndex = 3,
                Parent = v4,
            })

            local Frame = h("Frame", {
                Name = "ValueBox",
                BackgroundColor3 = v3.Well,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -16, 0, 10),
                Size = UDim2.new(0, 60, 0, 28),
                ZIndex = 3,
                Children = { corner(9), stroke(v3.Line, 0, 1) },
            }, v4)

            local TextBox = h("TextBox", {
                Name = "Value",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, -8, 1, 0),
                Position = UDim2.new(0, 4, 0, 0),
                Font = Enum.Font.GothamBold,
                Text = arg3.Text or "",
                TextSize = 14,
                TextColor3 = v3.AccentLight,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextTruncate = Enum.TextTruncate.AtEnd,
                ClearTextOnFocus = false,
                TextEditable = arg3.Editable ~= false,
                ZIndex = 4,
            }, Frame)

            local v5 = stroke(v3.Line, 0, 1)
            v5.Name = "Edge"

            local Frame2 = h("Frame", {
                Name = "Track",
                BackgroundColor3 = v3.Well,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 16, 0, 51),
                Size = UDim2.new(1, -32, 0, 14),
                ZIndex = 2,
                Children = { corner(0, 1), v5 },
            }, v4)

            local n6 = math.clamp(arg3.Ratio or 0, 0, 1)

            local Frame3 = h("Frame", {
                Name = "Fill",
                BorderSizePixel = 0,
                Size = UDim2.new(n6, 0, 1, 0),
                ZIndex = 3,
                Children = { corner(0, 1) },
            }, Frame2)

            object.tone(Frame3, v3.AccentDark, v3.Accent, 0)

            local Frame4 = h("Frame", {
                Name = "Thumb",
                BackgroundColor3 = v3.AccentLight,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(n6, 0, 0.5, 0),
                Size = UDim2.new(0, 22, 0, 22),
                ZIndex = 5,
                Children = { corner(0, 1) },
            }, Frame2)

            local Frame5 = h("Frame", {
                Name = "Face",
                BackgroundColor3 = color,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(1, -6, 1, -6),
                ZIndex = 6,
                Children = { corner(0, 1) },
            }, Frame4)

            h("Frame", {
                Name = "Dot",
                BackgroundColor3 = v3.AccentLight,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 7, 0, 7),
                ZIndex = 7,
                Children = { corner(0, 1) },
            }, Frame5)

            local TextButton = h("TextButton", {
                Name = "HitArea",
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                Position = UDim2.new(0, 0, 0, 38),
                Size = UDim2.new(1, 0, 0, 42),
                ZIndex = 6,
            }, v4)

            local activeSlider = {
                Frame = v4,
                Card = card,
                Title = title,
                ValueBox = Frame,
                Value = TextBox,
                Track = Frame2,
                Fill = Frame3,
                Thumb = Frame4,
                Hit = TextButton,
            }

            local n7 = 0
            local n8 = 1

            activeSlider.SetValueText = function(arg4, arg5)
                local text = tostring(arg4 or "")

                if TextBox.Text ~= text then
                    TextBox.Text = text

                    if arg5 then
                        local now = os.clock()

                        if now - n7 >= 0.075 then
                            n7 = now
                            motor.CancelAll(TextBox)
                            TextBox.TextSize = 17
                            TextBox.Rotation = n8 * 12
                            n8 = -n8
                            motor.Tween(TextBox, { TextSize = 14, Rotation = 0 }, 0.14, "Quad.Out")
                        end
                    end
                end
            end

            activeSlider.Show = function(arg4, arg5)
                local n9 = math.clamp(arg4, 0, 1)

                if arg5 then
                    motor.Tween(Frame3, { Size = UDim2.new(n9, 0, 1, 0) }, 0.18, "Quint.Out")
                    motor.Tween(Frame4, { Position = UDim2.new(n9, 0, 0.5, 0) }, 0.18, "Quint.Out")
                    return
                end

                motor.Set(Frame3, { Size = UDim2.new(n9, 0, 1, 0) })
                motor.Set(Frame4, { Position = UDim2.new(n9, 0, 0.5, 0) })
            end

            activeSlider.Press = function(arg4)
                local tween = motor.Tween
                local tbl2 = {}
                local udim2

                if arg4 then
                    udim2 = UDim2.new(0, 26, 0, 26)
                else
                    udim2 = UDim2.new(0, 22, 0, 22)
                end

                tbl2.Size = udim2
                local n9, str

                if arg4 then
                    n9 = 0.14
                    str = "Back.Out"
                else
                    n9 = 0.18
                    str = "Quad.Out"
                end

                tween(Frame4, tbl2, n9, str)
            end

            activeSlider.RatioAt = function(arg4)
                return math.clamp((arg4 - Frame2.AbsolutePosition.X) / math.max(Frame2.AbsoluteSize.X, 1), 0, 1)
            end

            local onInput = arg3.OnInput or function() end

            local v6
            local v7

            local function finish(input)
                if v6 then
                    local flag = v6.UserInputType == Enum.UserInputType.MouseButton1
                        and input.UserInputType == Enum.UserInputType.MouseButton1
                    if
                        input ~= v6
                        and not (
                            flag
                            or v6.UserInputType == Enum.UserInputType.Touch
                                and input.UserInputType == Enum.UserInputType.Touch
                        )
                    then
                        return
                    end
                    v6 = nil

                    if arg.ActiveSlider == activeSlider then
                        arg.ActiveSlider = nil
                    end

                    if v7 then
                        v7()
                    end

                    v7 = nil
                    activeSlider.Press(false)
                    local x = input.Position.X

                    if flag then
                        local ok, result = pcall(function()
                            return UserInputService:GetMouseLocation()
                        end)

                        if ok and result then
                            x = result.X
                        end
                    end

                    onInput(activeSlider.RatioAt(x), true)
                end
            end

            TextButton.InputBegan:Connect(function(input)
                if v6 ~= nil then
                    return
                end

                if arg.ActiveSlider and arg.ActiveSlider ~= activeSlider then
                    return
                end

                if
                    input.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end
                v6 = input
                arg.ActiveSlider = activeSlider
                v7 = object.holdScroll(TextButton)
                activeSlider.Press(true)
                onInput(activeSlider.RatioAt(input.Position.X), false)
            end)

            activeSlider.Drag = function(input)
                if
                    input ~= v6
                    and (
                        v6.UserInputType ~= Enum.UserInputType.MouseButton1
                        or input.UserInputType ~= Enum.UserInputType.MouseMovement
                    )
                then
                    return
                end
                onInput(activeSlider.RatioAt(input.Position.X), false)
            end

            activeSlider.Finish = finish
            if arg.SliderBound then
                return activeSlider
            end
            arg.SliderBound = true

            arg:Bind(UserInputService.InputChanged, function(arg4)
                if arg.ActiveSlider then
                    arg.ActiveSlider.Drag(arg4)
                end
            end)

            arg:Bind(UserInputService.InputEnded, function(arg4)
                if arg.ActiveSlider then
                    arg.ActiveSlider.Finish(arg4)
                end
            end)

            return activeSlider
        end

        local tbl2 = {
            Soft = { Fill = "Tile", Edge = "Line", Text = "AccentLight" },
            Strong = { Fill = "AccentDeep", Edge = "Accent", Text = "Text" },
        }

        object.actionButton = function(arg, arg2, text, arg3)
            local guiObject = arg3 or {}
            local v3 = tbl2[guiObject.Variant or "Soft"]
            local v4 = arg:Theme()
            local v5 = stroke(v4[v3.Edge], 0, 1)
            v5.Name = "Edge"
            local padX = guiObject.PadX or 16

            local guiObject2 = {
                Name = guiObject.Name or "Action",
                BackgroundColor3 = v4[v3.Fill],
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = text,
                Font = Enum.Font.GothamBold,
                TextSize = guiObject.TextSize or 14,
                TextColor3 = v4[v3.Text],
                LayoutOrder = guiObject.Order or 0,
                Size = UDim2.fromOffset(guiObject.Width or 0, guiObject.Height or 30),
            }

            local none

            if guiObject.Width then
                none = Enum.AutomaticSize.None or Enum.AutomaticSize.X
            else
                none = Enum.AutomaticSize.X
            end

            guiObject2.AutomaticSize = none
            guiObject2.ZIndex = guiObject.ZIndex or 5
            local children = {}
            local v6 = corner(guiObject.Radius or 10)
            local v7 = table.pack(h("UIPadding", { PaddingLeft = UDim.new(0, padX), PaddingRight = UDim.new(0, padX) }))
            children[1] = v6
            children[2] = v5

            do
                local values = table.pack(table.unpack(v7, 1, v7.n))
                table.move(values, 1, values.n, 3, children)
            end

            guiObject2.Children = children
            local TextButton = h("TextButton", guiObject2, arg2)
            if arg.TRegister then
                arg.TRegister(TextButton, text)
                return TextButton, v5
            end
            return TextButton, v5
        end

        n4 = 211316270
        return object
    end

    local v3 = fn5()

    local function fn6()
        local HttpService = game:GetService("HttpService")
        local name = "Ayaha"
        local url = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/Util/LibraryModule/Ayaha.ttf"
        local tbl = {}

        local function fn7()
            if getgenv then
                local genv = getgenv()
                if genv then
                    return genv
                end
            end

            return nil
        end

        local function fn8()
            local v4 = fn7()
            local v5 = getcustomasset
            if v5 then
                return v5
            end

            if v4 then
                local getcustomasset_ = v4.getcustomasset
                if getcustomasset_ then
                    return getcustomasset_
                end
            end

            local v6 = getsynasset
            if v6 then
                return v6
            end

            if v4 then
                return v4.getsynasset
            end
            return v4
        end

        local function fn9(arg)
            if type(isfolder) ~= "function" then
                return false
            end

            if type(makefolder) ~= "function" then
                return false
            end
            local str = ""

            for match in string.gmatch(arg, "[^/\\]+") do
                if str == "" then
                    str = match or str .. "/" .. match
                else
                    str ..= "/" .. match
                end

                if isfolder(str) or pcall(makefolder, str) or isfolder(str) then
                    continue
                end
                return false
            end

            return str ~= ""
        end

        local function fn10(arg)
            if type(arg) ~= "string" then
                return false
            end

            if not (#arg < 1000) then
                local str = arg:sub(1, 4)
                local flag = str == "\0\1\0\0"

                if not flag then
                    flag = str == "OTTO"
                    if not flag then
                        return str == "true"
                    end
                end

                return flag
            end

            return false
        end

        local function fn11()
            local ok, result = pcall(function()
                return game:HttpGet(
                    "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/Util/LibraryModule/Ayaha.ttf"
                )
            end)

            if not (ok and fn10(result)) then
                local genv

                if getgenv then
                    genv = getgenv() or nil
                else
                    genv = nil
                end

                local exitTo2

                if syn then
                    local request_ = syn.request

                    if request_ then
                        genv = request_
                        exitTo2 = 1
                    else
                        exitTo2 = 2
                    end
                else
                    exitTo2 = 2
                end

                if exitTo2 == 2 then
                    local v4 = http_request

                    if v4 then
                        genv = v4
                    else
                        local exitTo3

                        if http then
                            local request_ = http.request

                            if request_ then
                                genv = request_
                                exitTo3 = 1
                            else
                                exitTo3 = 2
                            end
                        else
                            exitTo3 = 2
                        end

                        if exitTo3 == 2 then
                            genv = request
                                or httprequest
                                or genv and (genv.request or genv.http_request or genv.httprequest)
                        end
                    end
                end

                if type(genv) ~= "function" then
                    fn10(nil)
                    return nil
                end
                local ok2, result2 = pcall(genv, { Url = url, Method = "GET" })

                if ok2 then
                    if type(result2) ~= "table" then
                        result = nil
                    elseif result2.StatusCode then
                        if result2.StatusCode ~= 200 then
                            result = nil
                        else
                            result = result2.Body
                        end
                    else
                        result = result2.Body
                    end
                else
                    result = nil
                end
            end

            if fn10(result) and result then
                return result
            end
            return nil
        end

        return {
            Fits = function(arg)
                local flag = type(arg) == "string"
                if flag then
                    return arg:match("^[A-Za-z ]+$") ~= nil
                end
                return flag
            end,
            Data = function()
                return fn11()
            end,
            Face = function(arg)
                if type(arg) ~= "string" or arg == "" or not arg then
                    arg = "Quantum Onyx Next"
                end

                local v4 = fn8()
                if type(writefile) ~= "function" then
                    return nil
                end

                if type(v4) ~= "function" then
                    return nil
                end

                if type(Font) ~= "nil" then
                    local str = arg .. "/Assets"
                    local str2 = str .. "/Ayaha.ttf"
                    local str3 = str .. "/Ayaha.json"
                    local v5 = tbl[arg]

                    if v5 then
                        if type(isfile) ~= "function" then
                            return v5
                        end

                        if isfile(str2) then
                            return v5
                        end
                    end

                    local ok, result = pcall(function()
                        if fn9(str) then
                            local v6

                            if type(isfile) ~= "function" then
                                v6 = fn11()
                                if not v6 then
                                    return nil
                                end
                                writefile(str2, v6)
                            else
                                local flag = false

                                if type(readfile) == "function" and isfile(str2) then
                                    local ok, result = pcall(readfile, str2)
                                    flag = ok and fn10(result)
                                end

                                if not flag then
                                    v6 = fn11()
                                    if not v6 then
                                        return nil
                                    end
                                    writefile(str2, v6)
                                end
                            end

                            writefile(
                                str3,
                                HttpService:JSONEncode({
                                    name = name,
                                    faces = { { name = "Regular", weight = 400, style = "normal", assetId = v4(str2) } },
                                })
                            )

                            return Font.new(v4(str3))
                        end

                        return nil
                    end)

                    if ok and result then
                        tbl[arg] = result
                        return result
                    end
                    return nil
                end

                return nil
            end,
        }
    end

    local v4 = fn6()

    local function fn7()
        local UserInputService = game:GetService("UserInputService")
        local h = v2.h
        local corner = v2.corner
        local stroke = v2.stroke
        local radius = v.Radius
        local n5 = 292
        local n6 = 48
        local height = 40
        local n7 = 4
        local n8 = 7
        local n9 = 56
        local n10 = 40
        local n11 = 8

        return {
            Create = function(arg)
                local object = { Listeners = {} }
                local flag = false
                local flag2 = false
                local flag3 = false
                local Frame
                local UIScale
                local Frame2
                local v5
                local v6
                local v7
                local v8
                local v9
                local tbl = {}
                local n12 = n6 + n9 + 8
                local n13 = 0
                local flag4 = false

                local function fn8()
                    return math.clamp(arg.UIScale.Scale, 0.75, 1.5)
                end

                local function fn9()
                    local tbl2 = {}

                    for _, activeFn in ipairs(arg.ActiveFns) do
                        local ok, result = pcall(activeFn.Get)

                        if ok and result then
                            tbl2[#tbl2 + 1] = activeFn
                        end
                    end

                    return tbl2
                end

                local function fn10(list)
                    local count = 0

                    for _, item in ipairs(list) do
                        if arg:IsBulkOffEligible(item) then
                            count += 1
                        end
                    end

                    return count
                end

                local function fn11()
                    for _, listener in ipairs(object.Listeners) do
                        pcall(listener, flag2)
                    end
                end

                local function fn12()
                    if flag then
                        local area = arg:GetArea()
                        local scale = UIScale.Scale
                        local position = Frame.Position
                        local n14 = math.clamp(position.X.Offset, 8, math.max(8, area.X - n5 * scale - n11))
                        local n15 = math.clamp(position.Y.Offset, 8, math.max(8, area.Y - n12 * scale - n11))

                        if n14 ~= position.X.Offset or n15 ~= position.Y.Offset then
                            Frame.Position = UDim2.fromOffset(n14, n15)
                        end
                    end
                end

                local function fn13()
                    local area = arg:GetArea()
                    local v10 = fn8()
                    local n14 = math.max(area.X - n5 * v10 - n11 * 2, 1)
                    local n15 = math.max(area.Y - n12 * v10 - n11 * 2, 1)
                    local position = Frame.Position

                    arg.Save:Save("_opt_ActivePanel", {
                        x = math.clamp((position.X.Offset - n11) / n14, 0, 1),
                        y = math.clamp((position.Y.Offset - n11) / n15, 0, 1),
                    })
                end

                local function fn14(arg2, arg3, area)
                    local n14 = arg.Body.AbsolutePosition - arg.ScreenGui.AbsolutePosition
                    local absoluteSize = arg.Body.AbsoluteSize

                    if absoluteSize.X > 0 then
                        if n14.X + absoluteSize.X + 12 + arg2 <= area.X - n11 then
                            return n14.X + absoluteSize.X + 12, math.max(n14.Y + 8, 8), false
                        end

                        if n11 <= n14.X - 12 - arg2 then
                            return n14.X - 12 - arg2, math.max(n14.Y + 8, 8), false
                        end
                    end

                    return area.X - arg2 - 16, area.Y - arg3 - 16, true
                end

                local function fn15()
                    local area = arg:GetArea()
                    local v10 = fn8()
                    local n14 = n5 * v10
                    local n15 = n12 * v10
                    local optActivePanel = arg.Save:Get("_opt_ActivePanel", nil)
                    local n16, n17

                    if type(optActivePanel) == "table" then
                        if tonumber(optActivePanel.x) then
                            if tonumber(optActivePanel.y) then
                                n16 = n11 + math.clamp(optActivePanel.x, 0, 1) * math.max(area.X - n14 - n11 * 2, 0)
                                n17 = n11 + math.clamp(optActivePanel.y, 0, 1) * math.max(area.Y - n15 - n11 * 2, 0)
                                flag4 = false
                            else
                                local v11
                                n16, n17, v11 = fn14(n14, n15, area)
                                flag4 = v11
                            end
                        else
                            local v11
                            n16, n17, v11 = fn14(n14, n15, area)
                            flag4 = v11
                        end
                    else
                        local v11
                        n16, n17, v11 = fn14(n14, n15, area)
                        flag4 = v11
                    end

                    Frame.Position = UDim2.fromOffset(math.floor(n16), math.floor(n17))
                    fn12()
                end

                local fn16

                local function fn17()
                    if flag then
                        return
                    end
                    flag = true
                    local v10 = arg:Theme()
                    local n14 = 2919014861
                    local n15 = 2069829150

                    Frame = h("Frame", {
                        Name = "ActivePanel",
                        BackgroundColor3 = v10.Card,
                        BorderSizePixel = 0,
                        Active = true,
                        Visible = false,
                        Size = UDim2.fromOffset(292, n12),
                        ZIndex = 30,
                        ClipsDescendants = true,
                        Children = { corner(radius.Card), stroke(v10.Line, 0.3, 1) },
                    }, arg.ScreenGui)

                    v3.tone(Frame, v10.CardLit, v10.Card, 90)
                    UIScale = h("UIScale", { Scale = fn8() }, Frame)

                    Frame2 = h("Frame", {
                        Name = "Header",
                        BackgroundTransparency = 1,
                        Active = true,
                        Size = UDim2.new(1, 0, 0, 48),
                        ZIndex = 31,
                    }, Frame)

                    local titleRow = h("Frame", {
                        Name = "TitleRow",
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 12, 0, 0),
                        Size = UDim2.new(1, -52, 1, 0),
                        ZIndex = 31,
                        Children = {
                            h("UIListLayout", {
                                FillDirection = Enum.FillDirection.Horizontal,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, 8),
                            }),
                        },
                    }, Frame2)

                    v3.icon(titleRow, v3.Icons.grip, 16, v10.Mute, { Name = "Grip", LayoutOrder = 1, ZIndex = 32 })

                    v3.text(arg, "Active Functions", "Head", {
                        Size = UDim2.new(0, 0, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        TextSize = 15,
                        LayoutOrder = 2,
                        ZIndex = 32,
                        Parent = titleRow,
                    })

                    local _, countLabel = v3.badge(arg, titleRow, "0", {
                        Name = "CountChip",
                        Order = 3,
                        ZIndex = 32,
                        Size = UDim2.new(0, 28, 0, 18),
                    })
                    v5 = countLabel

                    local TextButton = h("TextButton", {
                        Name = "PanelClose",
                        BackgroundTransparency = 1,
                        Text = "",
                        AutoButtonColor = false,
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.new(1, -10, 0.5, 0),
                        Size = UDim2.new(0, 28, 0, 28),
                        ZIndex = 33,
                        Children = { corner(0, 1) },
                    }, Frame2)

                    v3.icon(
                        TextButton,
                        v3.Icons.close,
                        14,
                        v10.Mute,
                        { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ZIndex = 34 }
                    )

                    TextButton.Activated:Connect(function()
                        object.Close()
                    end)

                    v6 = h("ScrollingFrame", {
                        Name = "List",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2.fromOffset(8, n6),
                        Size = UDim2.new(1, -16, 0, n9),
                        CanvasSize = UDim2.new(),
                        ScrollBarThickness = 2,
                        ScrollBarImageColor3 = v10.Line,
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        ZIndex = 31,
                        Children = { v2.listLayout(n7, false, Enum.HorizontalAlignment.Center) },
                    }, Frame)

                    v7 = v3.text(arg, "Nothing is running.", "Cap", {
                        Name = "Empty",
                        Position = UDim2.fromOffset(16, n6),
                        Size = UDim2.new(1, -32, 0, n9),
                        Align = Enum.TextXAlignment.Center,
                        VAlign = Enum.TextYAlignment.Center,
                        ZIndex = 31,
                        Parent = Frame,
                    })

                    v8 = h("Frame", {
                        Name = "Footer",
                        BackgroundTransparency = 1,
                        Position = UDim2.fromOffset(0, n6 + n9 + 4),
                        Size = UDim2.new(1, 0, 0, n10),
                        Visible = false,
                        ZIndex = 31,
                    }, Frame)

                    local allButton = h("TextButton", {
                        Name = "TurnAll",
                        BackgroundColor3 = v10.Tile,
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        Text = "",
                        Position = UDim2.fromOffset(8, 2),
                        Size = UDim2.new(1, -16, 0, 34),
                        ZIndex = 32,
                        Children = { corner(radius.Chip) },
                    }, v8)

                    v9 = v3.text(arg, "Turn all off", "Small", {
                        Size = UDim2.new(1, 0, 1, 0),
                        Align = Enum.TextXAlignment.Center,
                        ZIndex = 33,
                        Parent = allButton,
                    })

                    allButton.Activated:Connect(function()
                        arg:BumpAction()

                        if fn10(fn9()) > 0 then
                            arg:TurnAllOff()
                        else
                            arg:RestoreActive()
                        end

                        object.Queue()
                    end)

                    v2.MakeDraggable(Frame2, Frame, UserInputService, function(signal, callback)
                        return arg:Bind(signal, callback)
                    end, fn13)

                    table.insert(arg.ThemeHooks, function()
                        local theme = arg:Theme()
                        Frame.BackgroundColor3 = theme.Card
                        allButton.BackgroundColor3 = theme.Tile
                        object.Queue()
                    end)
                end

                fn16 = function(arg2)
                    if flag then
                        local v10, v11, v12 = ipairs(tbl)

                        for _, value in v10, v11, v12 do
                            value:Destroy()
                        end

                        tbl = {}
                        local v13 = arg:Theme()
                        local v14 = fn9()
                        v5.Text = tostring(#v14)
                        local v15 = fn10(v14)
                        local flag5 = v15 == 0 and arg.TurnedOff ~= nil and #arg.TurnedOff > 0
                        v7.Visible = #v14 == 0
                        v6.Visible = #v14 > 0
                        v8.Visible = v15 > 0 or flag5
                        local tSet = arg.TSet
                        local v16 = v9
                        local str

                        if flag5 then
                            str = "Restore " .. #arg.TurnedOff or "Turn all off"
                        else
                            str = "Turn all off"
                        end

                        tSet(v16, str)
                        local v17, v18, v19 = ipairs(v14)

                        for k, value in v17, v18, v19 do
                            local button = v3.card(arg, v6, {
                                Button = true,
                                Name = "ActiveRow",
                                Height = height,
                                Order = k,
                                Radius = radius.Chip,
                                Role = "Tile",
                            })

                            v3.text(arg, value.Title, "Small", {
                                Name = "RowTitle",
                                Position = UDim2.new(0, 12, 0, 4),
                                Size = UDim2.new(1, -56, 0, 17),
                                Truncate = true,
                                ZIndex = 3,
                                Parent = button,
                            })

                            local entry = value.Entry
                            local text = v3.text
                            local str2, TextButton

                            if entry then
                                str2 = (entry.tabTitle or "") .. " › " .. (entry.menuTitle or "") or ""
                            else
                                str2 = ""

                                text(arg, str2, "Cap", {
                                    Name = "RowWhere",
                                    Position = UDim2.new(0, 12, 0, 21),
                                    Size = UDim2.new(1, -56, 0, 14),
                                    Truncate = true,
                                    ZIndex = 3,
                                    Parent = button,
                                })

                                TextButton = h("TextButton", {
                                    Name = "RowOff",
                                    BackgroundTransparency = 1,
                                    Text = "",
                                    AutoButtonColor = false,
                                    AnchorPoint = Vector2.new(1, 0.5),
                                    Position = UDim2.new(1, -6, 0.5, 0),
                                    Size = UDim2.new(0, 30, 0, 30),
                                    ZIndex = 4,
                                    Children = { corner(0, 1) },
                                }, button)

                                v3.icon(TextButton, v3.Icons.power, 15, v13.Mute, {
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.new(0.5, 0, 0.5, 0),
                                    ZIndex = 4,
                                })

                                TextButton.Activated:Connect(function()
                                    arg:BumpAction()
                                    pcall(value.Set, false)
                                    object.Queue()
                                end)

                                button.Activated:Connect(function()
                                    if value.Entry then
                                        if not arg.UIVisible then
                                            arg:ToggleUI(true)
                                        end

                                        arg:NavigateToSearchEntry(value.Entry)
                                    end
                                end)

                                tbl[#tbl + 1] = button
                                continue
                            end

                            text(arg, str2, "Cap", {
                                Name = "RowWhere",
                                Position = UDim2.new(0, 12, 0, 21),
                                Size = UDim2.new(1, -56, 0, 14),
                                Truncate = true,
                                ZIndex = 3,
                                Parent = button,
                            })

                            TextButton = h("TextButton", {
                                Name = "RowOff",
                                BackgroundTransparency = 1,
                                Text = "",
                                AutoButtonColor = false,
                                AnchorPoint = Vector2.new(1, 0.5),
                                Position = UDim2.new(1, -6, 0.5, 0),
                                Size = UDim2.new(0, 30, 0, 30),
                                ZIndex = 4,
                                Children = { corner(0, 1) },
                            }, button)

                            v3.icon(
                                TextButton,
                                v3.Icons.power,
                                15,
                                v13.Mute,
                                { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ZIndex = 4 }
                            )

                            TextButton.Activated:Connect(function()
                                arg:BumpAction()
                                pcall(value.Set, false)
                                object.Queue()
                            end)

                            button.Activated:Connect(function()
                                if value.Entry then
                                    if not arg.UIVisible then
                                        arg:ToggleUI(true)
                                    end

                                    arg:NavigateToSearchEntry(value.Entry)
                                end
                            end)

                            tbl[#tbl + 1] = button
                        end

                        local n14 = math.min(#v14, 7)
                        local n15

                        if #v14 == 0 then
                            n15 = 56
                        else
                            n15 = n14 * height + (n14 - 1) * n7
                        end

                        v6.Size = UDim2.new(1, -16, 0, n15)
                        local guiObject = v6
                        local udim2 = UDim2.fromOffset
                        local n16

                        if #v14 ~= 0 then
                            n16 = #v14 * height + (#v14 - 1) * n7
                        else
                            n16 = 0
                        end

                        guiObject.CanvasSize = udim2(0, n16)
                        v8.Position = UDim2.fromOffset(0, n6 + n15 + 4)
                        local n17 = n6 + n15 + 8
                        local n18

                        if not (v15 > 0) and not flag5 then
                            n18 = 0
                        else
                            n18 = 40
                        end

                        n12 = n17 + n18

                        if arg2 or not flag2 then
                            Frame.Size = UDim2.fromOffset(292, n12)
                        else
                            motor.Tween(Frame, { Size = UDim2.fromOffset(292, n12) }, 0.22, "Quint.Out")

                            if flag4 then
                                local n19 = math.max(8, arg:GetArea().Y - n12 * UIScale.Scale - 16)
                                motor.Tween(
                                    Frame,
                                    { Position = UDim2.fromOffset(Frame.Position.X.Offset, math.floor(n19)) },
                                    0.22,
                                    "Quint.Out"
                                )
                            end
                        end

                        fn12()
                    end
                end

                object.IsOpen = function()
                    return flag2
                end

                object.Refresh = function()
                    fn16(false)
                end

                object.Queue = function()
                    if flag2 then
                        if flag3 then
                            return
                        end
                        flag3 = true

                        task.defer(function()
                            flag3 = false

                            if flag2 then
                                fn16(false)
                            end
                        end)
                    end
                end

                object.Open = function()
                    if flag2 then
                        return true
                    end
                    fn17()
                    flag2 = true
                    UIScale.Scale = fn8()
                    fn16(true)
                    fn15()
                    motor.CancelAll(Frame)
                    motor.CancelAll(UIScale)
                    local position = Frame.Position
                    local scale = UIScale.Scale
                    Frame.Visible = true
                    Frame.Position = position + UDim2.new(0, 0, 0, 12)
                    UIScale.Scale = scale * 0.9
                    motor.Tween(UIScale, { Scale = scale }, 0.26, "Back.Out")
                    motor.Tween(Frame, { Position = position }, 0.3, "Quint.Out")
                    fn11()
                    return true
                end

                object.Close = function()
                    if flag2 then
                        flag2 = false
                        motor.CancelAll(Frame)
                        motor.CancelAll(UIScale)
                        local position = Frame.Position
                        motor.Tween(UIScale, { Scale = fn8() * 0.92 }, 0.16, "Quad.In")

                        motor.Tween(Frame, { Position = position + UDim2.new(0, 0, 0, 8) }, 0.16, "Quad.In", function()
                            if flag2 then
                                return
                            end

                            if Frame.Parent then
                                Frame.Visible = false
                                Frame.Position = position
                                UIScale.Scale = fn8()
                            end
                        end)

                        fn11()
                        return true
                    end

                    return false
                end

                object.Toggle = function(arg2)
                    if arg2 ~= nil then
                        if arg2 then
                            object.Open()
                        else
                            object.Close()
                        end
                    else
                        if flag2 then
                            object.Close()
                        else
                            object.Open()
                        end

                        return flag2
                    end

                    return flag2
                end

                return object
            end,
        }
    end

    local v5 = fn7()

    local function fn8()
        local h = v2.h

        local function fn9(guiObject)
            local uiListLayout = guiObject:FindFirstChildOfClass("UIListLayout")
            local n5 = 0

            if uiListLayout then
                n5 = uiListLayout.Padding.Offset * 2

                if uiListLayout.Padding.Scale > 0 then
                    n5 += uiListLayout.Padding.Scale * guiObject.AbsoluteSize.Y
                end
            end

            local v6, v7, v8 = ipairs(guiObject:GetChildren())

            for _, value in v6, v7, v8 do
                if value:IsA("UIPadding") then
                    n5 = n5 + value.PaddingTop.Offset + value.PaddingBottom.Offset
                end
            end

            local n6 = 1
            local parent = guiObject

            if parent then
                repeat
                    local uiScale = parent:FindFirstChildOfClass("UIScale")

                    if uiScale and uiScale.Scale > 0 then
                        n6 *= uiScale.Scale
                    end

                    parent = parent.Parent
                until not parent
            end

            return math.max(guiObject.AbsoluteSize.Y - n5, 0) / math.max(n6, 0.01)
        end

        return {
            new = function(guiObject, arg)
                local tbl = arg or {}
                local n5 = math.max(tonumber(tbl.ItemHeight) or 38, 1)
                local n6 = math.max(tonumber(tbl.Gap) or 0, 0)
                local n7 = math.max(tonumber(tbl.Overscan) or 2, 1)
                local tbl2 = {}
                local n8 = 0
                local tbl3 = {}
                local tbl4 = {}
                local flag = false

                local object = { OnMount = function() end }

                local v6, v7, v8 = ipairs(guiObject:GetChildren())
                local v9
                local exitTo

                for _, value in v6, v7, v8 do
                    if value:IsA("UIPadding") then
                        exitTo = 1
                        break
                    end
                    v9 = nil
                end

                if exitTo == 1 then
                    v9 = t2_4
                end

                local n9 = 0
                local n10 = 0
                local offset, offset2

                if v9 then
                    v9.PaddingTop, v9.PaddingBottom, offset, offset2 =
                        UDim.new(0, 0), UDim.new(0, 0), v9.PaddingTop.Offset, v9.PaddingBottom.Offset
                else
                    offset = n9
                    offset2 = n10
                end

                local function fn10()
                    if n8 <= 0 then
                        return 0
                    end
                    return offset + n8 * n5 + math.max(n8 - 1, 0) * n6 + offset2
                end

                local function fn11(arg2)
                    arg2.Host.Visible = false
                    arg2.Host.LayoutOrder = 0
                    arg2.Item = nil
                    arg2.Key = nil
                    arg2.Index = nil
                    table.insert(tbl4, arg2)
                end

                local function fn12()
                    local Frame = h("Frame", {
                        Name = "VRow",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, n5),
                        Visible = false,
                        ZIndex = 3,
                    }, guiObject)

                    Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                        local y = Frame.AbsoluteSize.Y

                        if y > 1 and math.abs(y - n5) > 0.5 then
                            n5 = y
                        end
                    end)

                    return { Host = Frame }
                end

                local function fn13(arg2, index)
                    local v10 = tbl2[index]
                    arg2.Item = v10
                    arg2.Key = v10
                    arg2.Index = index
                    arg2.Host.LayoutOrder = index
                    arg2.Host.Visible = true
                    pcall(tbl.Render, v10, arg2.Host, index)
                    pcall(object.OnMount, v10, arg2.Host, index)
                end

                local function fn14()
                    if not (n8 <= 0) then
                        local n11 = fn9(guiObject)

                        if n11 < n5 then
                            n11 = n5 * 4
                        end

                        local n12 = math.max(fn10() - n11, 0)
                        local n13 = math.clamp(guiObject.CanvasPosition.Y, 0, n12)
                        local n14 = n5 + n6
                        local n15 = math.floor(math.max(n13 - offset, 0) / n14) - n7
                        local v10 = math.ceil((math.max(n13 - offset, 0) + n11) / n14)
                        local n16 = math.clamp(n15, 1, n8)
                        local n17 = math.clamp(v10 + n7, n16, n8)
                        local tbl5 = {}
                        local v11, v12, v13 = ipairs(tbl3)

                        for _, value in v11, v12, v13 do
                            tbl5[value.Key] = value
                        end

                        local tbl6 = {}

                        for i = n16, n17 do
                            local v14 = tbl2[i]
                            local v15 = tbl5[v14]

                            if v15 then
                                tbl5[v14] = nil

                                if v15.Index ~= i then
                                    v15.Index = i
                                    v15.Host.LayoutOrder = i
                                    pcall(object.OnMount, v14, v15.Host, i)
                                end
                            else
                                v15 = table.remove(tbl4) or fn12()
                                fn13(v15, i)
                            end

                            tbl6[#tbl6 + 1] = v15
                        end

                        local v14, v15, v16 = pairs(tbl5)

                        for _, value in v14, v15, v16 do
                            fn11(value)
                        end

                        tbl3 = tbl6
                        guiObject.CanvasSize = UDim2.fromOffset(0, fn10())
                        return
                    end

                    local v10, v11, v12 = ipairs(tbl3)

                    for _, value in v10, v11, v12 do
                        fn11(value)
                    end

                    tbl3 = {}
                    guiObject.CanvasSize = UDim2.new()
                end

                local function fn15()
                    if flag then
                        return
                    end
                    flag = true

                    task.defer(function()
                        flag = false
                        fn14()
                    end)
                end

                guiObject:GetPropertyChangedSignal("CanvasPosition"):Connect(fn15)
                guiObject:GetPropertyChangedSignal("AbsoluteSize"):Connect(fn15)

                object.SetItems = function(arg2)
                    tbl2 = arg2 or {}
                    n8 = #tbl2

                    for _, item in ipairs(tbl3) do
                        fn11(item)
                    end

                    tbl3 = {}
                    fn14()

                    local function fn16()
                        if #tbl3 ~= 0 then
                            if not (n8 > 0) then
                                return
                            end
                            fn15()
                            return
                        end

                        fn15()
                    end

                    task.defer(fn16)
                end

                object.Refresh = function()
                    for _, item in ipairs(tbl3) do
                        if item.Item ~= nil then
                            pcall(tbl.Render, item.Item, item.Host, item.Index)
                        end
                    end
                end

                object.ScrollToIndex = function(arg2, arg3)
                    local v10 = n8
                    if v10 <= 0 then
                        return
                    end
                    local clamp = math.clamp
                    local n11 = tonumber(arg2) or 1
                    local v11

                    repeat
                        v11 = clamp(n11, 1, n8)
                        n11 = fn9(guiObject)
                    until not (v10 < 4.9406564584125e-324)

                    local n12 = offset + (v11 - 1) * (n5 + n6)

                    if arg3 then
                        n12 = n12 - (n11 - n5) / 2 or n12
                    end

                    local n13 = math.max(fn10() - n11, 0)
                    guiObject.CanvasPosition = Vector2.new(0, math.clamp(n12, 0, n13))
                    fn15()
                end

                object.Count = function()
                    return n8
                end

                object.ItemHeight = function()
                    return n5
                end

                object.Destroy = function()
                    local v10, v11, v12 = ipairs(tbl3)

                    for _, value in v10, v11, v12 do
                        if value.Host.Parent then
                            value.Host:Destroy()
                        end
                    end

                    local v13, v14, v15 = ipairs(tbl4)

                    for _, value in v13, v14, v15 do
                        if value.Host.Parent then
                            value.Host:Destroy()
                        end
                    end

                    tbl3 = {}
                    tbl4 = {}
                    guiObject:Destroy()
                end

                return object
            end,
        }
    end

    fn8()

    local function fn9()
        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")
        local UserInputService = game:GetService("UserInputService")
        local MarketplaceService = game:GetService("MarketplaceService")
        local HttpService = game:GetService("HttpService")
        local h = v2.h
        local corner = v2.corner
        local radius = v.Radius
        local color = Color3.new(1, 1, 1)

        local function fn10(displayName)
            if displayName then
                if displayName ~= "" then
                    local n5 = #displayName
                    if n5 <= 2 then
                        return string.sub(displayName, 1, 1) .. "*"
                    end

                    if not (n5 <= 4) then
                        local tbl = {}

                        for i = 1, n5 do
                            if i == 3 then
                                tbl[#tbl + 1] = "*"
                            elseif i >= 6 then
                                if i < n5 then
                                    tbl[#tbl + 1] = "*"
                                else
                                    tbl[#tbl + 1] = string.sub(displayName, i, i)
                                end
                            else
                                tbl[#tbl + 1] = string.sub(displayName, i, i)
                            end
                        end

                        return table.concat(tbl)
                    end

                    return string.sub(displayName, 1, 1) .. string.rep("*", n5 - 2) .. string.sub(displayName, -1)
                end

                return "User***"
            end

            return "User***"
        end

        local function fn11(arg)
            return (tostring(arg):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
        end

        local function fn12(arg)
            local n5 = math.max(0, math.floor(arg))
            local n6 = math.floor(n5 / 3600)
            local n7 = math.floor(n5 % 3600 / 60)

            if not (n6 > 0) then
                if not (n7 > 0) then
                    return string.format("%ds", n5 % 60)
                end
                return string.format("%dm", n7)
            end

            return string.format("%dh %02dm", n6, n7)
        end

        local function fn13(arg)
            local n5 = math.max(0, math.floor(arg))
            local n6 = math.floor(n5 / 3600)
            if not (n6 > 0) then
                return string.format("%dm %02ds", math.floor(n5 / 60), n5 % 60)
            end
            return string.format("%dh %02dm", n6, math.floor(n5 % 3600 / 60))
        end

        local str = "••••••••"

        local tbl = {
            {
                Name = "Discord",
                Text = "Join Server",
                Url = "https://discord.gg/sdRy7663aA",
                Icon = "discord",
            },
            {
                Name = "TikTok",
                Text = "@trustmenotcondom",
                Url = "https://www.tiktok.com/@trustmenotcondom?_t=ZS-8syewdU3Bxq&_r=1",
                Icon = "tiktok",
            },
        }

        local function fn14(link)
            local icon = link.Icon

            if icon ~= nil then
                if type(icon) == "string" then
                    local v6 = v3.brand(icon)
                    if v6 then
                        return v6.Icon, true
                    end

                    if v3.Icons[icon] then
                        return v3.Icons[icon], link.Tint == false
                    end
                end

                if type(icon) ~= "number" then
                    if type(icon) == "string" and icon:match("^%d+$") then
                        icon = "rbxassetid://" .. icon
                    end
                else
                    icon = "rbxassetid://" .. icon
                end

                if typeof(link.Tint) ~= "Color3" then
                    return icon, link.Tint ~= true
                end
                return icon, false, link.Tint
            end

            local v6 = v3.brand(link.Name)
            if v6 then
                return v6.Icon, true
            end
            return v3.Icons.link, false
        end

        return {
            Build = function(object)
                local config = object.Config
                local localPlayer = Players.LocalPlayer
                local tab = object:AddTab("Home", "home")
                local scrollFrame = tab.ScrollFrame
                local uiListLayout = scrollFrame:FindFirstChildOfClass("UIListLayout")

                if uiListLayout then
                    uiListLayout:Destroy()
                end

                local v6 = object:Theme()
                scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.None
                scrollFrame.ScrollingDirection = Enum.ScrollingDirection.Y
                scrollFrame.ScrollBarThickness = 3
                scrollFrame.ScrollBarImageColor3 = v6.Line
                scrollFrame.ScrollBarImageTransparency = 0.2
                scrollFrame.ScrollingEnabled = false
                scrollFrame.CanvasSize = UDim2.new()
                local n5 = 224
                local n6 = 12
                local n7 = 194
                local tbl2 = { active = false, fps = 0, ping = 0 }
                local v7
                local displayName

                if localPlayer then
                    displayName = localPlayer.DisplayName or "Operator"
                else
                    displayName = "Operator"
                end

                local v8 = displayName
                local v9

                if config.MaskIdentity then
                    v9 = fn10(displayName)
                else
                    v9 = displayName
                end

                nameSource = v9
                local flag = config.HideName ~= false
                local optShowName = object.Save:Get("_opt_ShowName", nil)
                local flag2

                if type(optShowName) ~= "boolean" then
                    flag2 = flag
                else
                    flag2 = not optShowName
                end

                local setNameHidden

                local function fn15(name, arg)
                    local tbl3 = arg or {}
                    tbl3.Name = name
                    tbl3.Tone = tbl3.Tone or { "CardLit", "Card", 90 }
                    return 522452594, v3.card(object, scrollFrame, tbl3)
                end

                local tbl3 = {}

                local function fn16(arg, arg2, arg3, arg4, arg5)
                    motor.CancelAll(arg)
                    tbl3[arg] = UDim2.fromOffset(arg2, arg3)
                    arg.Position = tbl3[arg]
                    arg.Size = UDim2.fromOffset(arg4, arg5)
                end

                local function fn17(parent, arg, key)
                    v3.icon(
                        parent,
                        arg,
                        16,
                        object:Theme().AccentLight,
                        { Position = UDim2.new(0, 16, 0, 14), ZIndex = 3 }
                    )

                    return v3.text(object, key, "Head", {
                        Position = UDim2.new(0, 40, 0, 12),
                        Size = UDim2.new(1, -56, 0, 20),
                        TextSize = 15,
                        Truncate = true,
                        ZIndex = 3,
                        Parent = parent,
                    })
                end

                local tbl4 = {}
                local tbl5 = {}

                local function fn18(arg)
                    local str2 = tostring(arg or "")
                    if str2:find("*", 1, true) then
                        return ""
                    end
                    local match = str2:match("(%a)%w*%s+(%a)")
                    local str3

                    if not match then
                        match = str2:match("^(%a)") or ""
                        str3 = ""
                    end

                    return string.upper(match .. (str3 or ""))
                end

                local function fn19(arg)
                    local img = arg.img
                    local image = tbl5[arg.kind]

                    if image then
                        local imageColor3 = color
                        img.Image = image
                        img.ImageColor3 = imageColor3
                        local fit

                        if arg.kind ~= "head" then
                            fit = Enum.ScaleType.Fit
                        else
                            fit = Enum.ScaleType.Crop or Enum.ScaleType.Fit
                        end

                        img.ScaleType = fit

                        if arg.initials then
                            arg.initials.Visible = false
                        end

                        return
                    end

                    local user = v3.Icons.user
                    local accentLight = object:Theme().AccentLight
                    local fit = Enum.ScaleType.Fit
                    img.Image = user
                    img.ImageColor3 = accentLight
                    img.ScaleType = fit

                    if arg.initials then
                        arg.initials.Text = fn18(nil)
                        arg.initials.Visible = true
                    end
                end

                local function fn20(arg, name, kind, guiObject)
                    local guiObject2 = { Name = name }
                    local backgroundTransparency

                    if kind ~= "head" then
                        guiObject2.BackgroundColor3 = Color3.new(1, 1, 1)
                        backgroundTransparency = 1
                    else
                        guiObject2.BackgroundColor3 = v6.Well or Color3.new(1, 1, 1)
                        backgroundTransparency = 0
                    end

                    guiObject2.BackgroundTransparency = backgroundTransparency
                    guiObject2.BorderSizePixel = 0
                    guiObject2.AnchorPoint = guiObject.Anchor
                    guiObject2.Position = guiObject.Position
                    guiObject2.Size = guiObject.Size
                    guiObject2.ZIndex = guiObject.ZIndex or 3
                    local children

                    if kind ~= "head" then
                        children = nil
                    else
                        children = { corner(0, 1) }
                    end

                    guiObject2.Children = children
                    local ImageLabel = h("ImageLabel", guiObject2, arg)
                    local tbl6 = { img = ImageLabel, kind = kind }

                    if kind == "head" then
                        tbl6.initials = v3.plain(object, "", "Title", {
                            Name = "Initials",
                            Position = UDim2.new(0, 0, 0, -2),
                            Size = UDim2.new(1, 0, 1, 0),
                            Align = Enum.TextXAlignment.Center,
                            VAlign = (not (backgroundTransparency >= -1) or Enum.TextYAlignment).Center,
                            TextSize = 20,
                            ZIndex = (guiObject.ZIndex or 3) + 1,
                            Parent = ImageLabel,
                            Visible = false,
                        })
                    end

                    tbl4[#tbl4 + 1] = tbl6
                    fn19(tbl6)
                    return ImageLabel
                end

                if not config.MaskIdentity and localPlayer and localPlayer.UserId then
                    task.spawn(function()
                        local function fn21(key, headShot, size150x150)
                            local ok, result = pcall(function()
                                return Players:GetUserThumbnailAsync(localPlayer.UserId, headShot, size150x150)
                            end)

                            if ok and type(result) == "string" then
                                if result ~= "" then
                                    tbl5[key] = result
                                    return true, 172306608
                                end
                                return false, 172306608
                            end

                            return false, 172306608
                        end

                        for i = 1, 4 do
                            if fn21("head", Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150) then
                                break
                            end
                            task.wait(i * 0.6)
                        end

                        for _, item in ipairs(tbl4) do
                            if item.img.Parent then
                                fn19(item)
                            end
                        end
                    end)
                end

                local parent = table.pack(fn15("PlayerInfo"))[2]
                fn17(parent, v3.Icons.user, "Player Info").Size = UDim2.new(1, -92, 0, 20)
                local avatar = fn20(
                    parent,
                    "Avatar",
                    "head",
                    { Position = UDim2.new(0, 16, 0, 50), Size = UDim2.new(0, 58, 0, 58) }
                )
                object.PlayerAvatarImage = avatar
                avatar.Visible = not object.Lite
                local n8 = 88

                local v10 = v3.plain(object, v9, "Title", {
                    Name = "PlayerName",
                    Position = UDim2.new(0, 88, 0, 54),
                    Size = UDim2.new(1, -104, 0, 20),
                    Truncate = true,
                    ZIndex = 3,
                    Parent = parent,
                })

                object.UpdateLiteProfile = function(arg)
                    if avatar and avatar.Parent then
                        avatar.Visible = not arg
                    end

                    if v10 and v10.Parent then
                        local v11 = v10
                        local udim2

                        if arg then
                            udim2 = UDim2.new(0, 16, 0, 54)
                        else
                            udim2 = UDim2.fromOffset(88, 54)
                        end

                        v11.Position = udim2
                        local v12 = v10
                        local udim22

                        if arg then
                            udim22 = UDim2.new(1, -32, 0, 20)
                        else
                            udim22 = UDim2.new(1, -(n8 + 16), 0, 20)
                        end

                        v12.Size = udim22
                    end
                end

                object.UpdateLiteProfile(object.Lite == true)

                local TextButton = h("TextButton", {
                    Name = "NameToggle",
                    BackgroundColor3 = v6.Tile,
                    BackgroundTransparency = 1,
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -16, 0, 78),
                    Size = UDim2.new(0, 24, 0, 24),
                    ZIndex = 4,
                    Children = { corner(radius.Chip) },
                }, parent)

                local v11 = v3.icon(
                    TextButton,
                    v3.Icons.eyeOff,
                    14,
                    v6.Mute,
                    { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ZIndex = 5 }
                )

                TextButton.Activated:Connect(function()
                    object:BumpAction()
                    setNameHidden(not flag2)
                end)

                local TextButton2 = h("TextButton", {
                    Name = "CopyName",
                    BackgroundTransparency = 1,
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -46, 0, 78),
                    Size = UDim2.new(0, 24, 0, 24),
                    ZIndex = 4,
                    Children = { corner(radius.Chip) },
                }, parent)

                local guiObject = v3.icon(
                    TextButton2,
                    v3.Icons.copy,
                    14,
                    v6.Mute,
                    { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ZIndex = 5 }
                )
                local count = 0

                TextButton2.Activated:Connect(function()
                    object:BumpAction()
                    local v12 = tostring
                    local name

                    if localPlayer then
                        name = localPlayer.Name or v8 or ""
                    else
                        name = v8 or ""
                    end

                    local v13 = v12(name)

                    if v13 ~= "" then
                        local ok = pcall(function()
                            (setclipboard or toclipboard)(v13)
                        end)

                        local guiObject2 = guiObject
                        local checkCircle

                        if ok then
                            checkCircle = v3.Icons.checkCircle or v3.Icons.close
                        else
                            checkCircle = v3.Icons.close
                        end

                        guiObject2.Image = checkCircle
                        local guiObject3 = guiObject
                        local good

                        if ok then
                            good = object:Theme().Good or object:Theme().Bad
                        else
                            good = object:Theme().Bad
                        end

                        guiObject3.ImageColor3 = good
                        count += 1
                        local v14 = count

                        task.delay(1.2, function()
                            if v14 ~= count or not guiObject.Parent then
                                return
                            end
                            guiObject.Image = v3.Icons.copy
                            guiObject.ImageColor3 = object:Theme().Mute
                        end)

                        local library = object.Library
                        local v15 = library
                        local notify = library.Notify
                        local options = { Title = "Username" }
                        local description

                        if ok then
                            description = "Copied to clipboard!"
                        else
                            description = "Could not copy the username."
                        end

                        options.Description = description
                        notify(v15, options, { Time = 2 })
                    end
                end)

                local tier

                if type(config.Tier) ~= "string" or config.Tier == "" then
                    tier = nil
                else
                    tier = config.Tier or nil
                end

                local n9 = 106
                local v12
                local v13
                local v14, v15

                if tier then
                    n9 = 128
                    v14 = v3.icon(
                        parent,
                        v3.Icons.crown,
                        14,
                        v6.Warn,
                        { Position = UDim2.new(0, 88, 0, 108), ZIndex = 3 }
                    )

                    v15 = v3.plain(object, tier, "Tag", {
                        Position = UDim2.new(0, 107, 0, 106),
                        Size = UDim2.new(1, -123, 0, 18),
                        ZIndex = 3,
                        Parent = parent,
                    })
                else
                    v14 = v12
                    v15 = v13
                end

                h("Frame", {
                    Name = "Rule",
                    BackgroundColor3 = v6.Line,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.35,
                    Position = UDim2.fromOffset(16, n9 + 6),
                    Size = UDim2.new(1, -32, 0, 1),
                    ZIndex = 2,
                    Parent = parent,
                })

                local n10 = n9 + 20

                local function fn21(arg, arg2, key)
                    local n11 = n10 + (arg - 1) * 36
                    v3.icon(parent, arg2, 14, v6.AccentLight, { Position = UDim2.fromOffset(16, n11 + 3), ZIndex = 3 })

                    v3.text(object, key, "Sub", {
                        Position = UDim2.fromOffset(40, n11),
                        Size = UDim2.new(1, -112, 0, 20),
                        Truncate = true,
                        ZIndex = 3,
                        Parent = parent,
                    })

                    return v3.plain(object, "", "Small", {
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, -16, 0, n11),
                        Size = UDim2.new(0, 88, 0, 20),
                        Align = Enum.TextXAlignment.Right,
                        ZIndex = 3,
                        Parent = parent,
                    })
                end

                local playtime = fn21(1, v3.Icons.clock, "Playtime")
                local session = fn21(2, v3.Icons.activity, "Session")

                local function fn22()
                    local v16 = object:Theme()

                    if v15 then
                        local warn_ = v16.Warn
                        v15.TextColor3 = v16.Warn
                        v14.ImageColor3 = warn_
                    end

                    playtime.TextColor3, session.TextColor3 = v16.Text, v16.Text
                end

                local parent2 = table.pack(fn15("Credits"))[2]
                fn17(parent2, v3.Icons.users, "Credits")
                local str2

                if type(config.Credits) ~= "table" or type(config.Credits.Note) ~= "string" then
                    str2 = "Developed by Quantum Development"
                else
                    str2 = config.Credits.Note or "Developed by Quantum Development"
                end

                local links = config.Links

                if links ~= nil then
                    if type(links) ~= "table" or #links == 0 then
                        links = {}
                        local v16, v17, v18 = ipairs(config.Credits or {})
                        local exitTo

                        for k, value in v16, v17, v18 do
                            if not (k > 2) then
                                local n11 = #links + 1
                                local tbl6 = { Name = value.Name, Text = value.Role, Url = value.Url }
                                local icon

                                if k == 1 then
                                    icon = "chat"
                                else
                                    icon = "music"
                                end

                                tbl6.Icon = icon
                                links[n11] = tbl6
                            else
                                exitTo = 1
                                break
                            end
                        end

                        if #links == 0 then
                            links[1] = { Name = object.Title, Text = object.Subtitle, Icon = "crown" }
                        end
                    end
                else
                    links = tbl
                end

                local tbl6 = {}

                for i = 1, math.min(#links, 3) do
                    local link = links[i]

                    local button = v3.card(object, parent2, {
                        Button = true,
                        Name = "LinkTile",
                        Role = "Tile",
                        Radius = radius.Tile,
                        Position = UDim2.fromOffset(12, 46 + (i - 1) * 62),
                        Size = UDim2.new(0, 200, 0, 54),
                    })

                    local v16, natural, color2 = fn14(link)
                    local iconTile = v3.iconTile

                    local tbl7 = {
                        Anchor = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 10, 0.5, 0),
                        Radius = radius.Chip,
                        Natural = natural,
                        Color = color2,
                    }

                    local fill = not natural

                    if not natural then
                        fill = v6.Well
                    end

                    tbl7.Fill = fill or nil
                    iconTile(object, button, v16, 36, tbl7)

                    v3.plain(object, link.Name or "Link", "Head", {
                        Position = UDim2.new(0, 56, 0, 9),
                        Size = UDim2.new(1, -66, 0, 18),
                        Truncate = true,
                        ZIndex = 3,
                        Parent = button,
                    })

                    local guiObject2 = v3.text(object, link.Text or "", "Cap", {
                        Position = UDim2.new(0, 56, 0, 29),
                        Size = UDim2.new(1, -84, 0, 16),
                        Truncate = true,
                        ZIndex = 3,
                        Parent = button,
                    })

                    guiObject2.TextColor3 = object:Theme().SubText
                    tbl6[#tbl6 + 1] = { Label = guiObject2, Color = "SubText" }

                    local guiObject3 = v3.icon(button, v3.Icons.copy, 14, object:Theme().Mute, {
                        Name = "CopyGlyph",
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.new(1, -12, 0.5, 0),
                        ZIndex = 4,
                    })

                    tbl6[#tbl6 + 1] = { Glyph = guiObject3, Color = "Mute" }
                    local url = link.Url or link.Link
                    local count2 = 0

                    button.Activated:Connect(function()
                        object:BumpAction()

                        if url and url ~= "" then
                            local ok = pcall(function()
                                (setclipboard or toclipboard)(url)
                            end)

                            local guiObject4 = guiObject3
                            local checkCircle

                            if ok then
                                checkCircle = v3.Icons.checkCircle or v3.Icons.close
                            else
                                checkCircle = v3.Icons.close
                            end

                            guiObject4.Image = checkCircle
                            local guiObject5 = guiObject3
                            local good

                            if ok then
                                good = object:Theme().Good or object:Theme().Bad
                            else
                                good = object:Theme().Bad
                            end

                            guiObject5.ImageColor3 = good
                            count2 += 1
                            local v17 = count2

                            task.delay(1.2, function()
                                if v17 == count2 and guiObject3.Parent then
                                    guiObject3.Image = v3.Icons.copy
                                    guiObject3.ImageColor3 = object:Theme().Mute
                                end
                            end)

                            local library = object.Library
                            local v18 = library
                            local notify = library.Notify
                            local options = { Title = link.Name or "Link" }
                            local description

                            if ok then
                                description = "Link copied to clipboard!"
                            else
                                description = "Could not copy the link."
                            end

                            options.Description = description
                            notify(v18, options, { Time = 2 })
                        end
                    end)
                end

                local guiObject2 = v3.text(object, tostring(str2), "Cap", {
                    Position = UDim2.new(0, 12, 0, 184),
                    Size = UDim2.new(1, -24, 0, 16),
                    Align = Enum.TextXAlignment.Left,
                    Truncate = true,
                    ZIndex = 3,
                    Parent = parent2,
                    TextSize = 11,
                })

                guiObject2.TextColor3 = object:Theme().Mute
                tbl6[#tbl6 + 1] = { Label = guiObject2, Color = "Mute" }

                table.insert(object.ThemeHooks, function()
                    local v16 = object:Theme()

                    for _, item in ipairs(tbl6) do
                        local v17 = v16[item.Color]

                        if item.Label then
                            item.Label.TextColor3 = v17
                        end

                        if item.Glyph and item.Glyph.Image == v3.Icons.copy then
                            item.Glyph.ImageColor3 = v17
                        end
                    end
                end)

                local guiObject3 = table.pack(fn15("Hero", { Tone = { "HeroLit", "Card", 0 }, Clip = true }))[2]
                local tbl7

                if type(config.Hero) ~= "table" then
                    tbl7 = {}
                else
                    tbl7 = config.Hero or {}
                end

                local banner = tbl7.Banner

                if banner == nil then
                    banner = config.HeroBanner
                end

                local flag3 = banner == nil or banner

                local ok, result = pcall(function()
                    return h("CanvasGroup", {
                        Name = "HeroBanner",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, 0),
                        Visible = false,
                        ZIndex = 1,
                    }, guiObject3)
                end)

                if not (ok and result) then
                    result = h("Frame", {
                        Name = "HeroBanner",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ClipsDescendants = true,
                        Size = UDim2.new(1, 0, 1, 0),
                        Visible = false,
                        ZIndex = 1,
                    }, guiObject3)
                end

                h("UICorner", { CornerRadius = UDim.new(0, radius.Card) }, result)
                local v16 = result

                local ImageLabel = h("ImageLabel", {
                    Name = "Art",
                    BackgroundTransparency = 1,
                    Image = "",
                    ImageTransparency = 1,
                    ScaleType = Enum.ScaleType.Crop,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 1,
                }, v16)

                pcall(function()
                    ImageLabel.ResampleMode = Enum.ResampleMode.Render
                end)

                local function fn23() end

                local Frame = h("Frame", {
                    Name = "Scrim",
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.28,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 2,
                }, v16)

                h("UIGradient", {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.34, 0),
                        NumberSequenceKeypoint.new(0.5, 0.55),
                        NumberSequenceKeypoint.new(0.66, 0.92),
                        NumberSequenceKeypoint.new(1, 1),
                    }),
                }, Frame)

                local Frame2 = h("Frame", {
                    Name = "Fade",
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 40),
                    ZIndex = 2,
                }, v16)

                h("UIGradient", {
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0.45),
                    }),
                }, Frame2)

                local Frame3 = h("Frame", {
                    Name = "FadeTop",
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 26),
                    ZIndex = 2,
                }, v16)

                h("UIGradient", {
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.45),
                        NumberSequenceKeypoint.new(1, 1),
                    }),
                }, Frame3)

                local function fn24(image)
                    if type(image) ~= "number" then
                        if type(image) ~= "string" then
                            return nil
                        end

                        if image ~= "" then
                            if image:find("^rbxassetid://") then
                                return image
                            end

                            if image:find("^rbxasset://") then
                                return image
                            end

                            if image:find("^http") then
                                return image
                            end

                            if image:find("^%d+$") then
                                return "rbxassetid://" .. image
                            end
                            return nil
                        end

                        return nil
                    end

                    return "rbxassetid://" .. tostring(image)
                end

                local function fn25(image)
                    if image and v16.Parent then
                        ImageLabel.Image = image
                        local v17 = ImageLabel
                        local imageTransparency

                        if flag3 ~= "solid" then
                            imageTransparency = 0.45
                        else
                            imageTransparency = 0
                        end

                        v17.ImageTransparency = imageTransparency
                        v16.Visible = true
                        fn23()

                        if motor and motor.Tween then
                            local tween = motor.Tween
                            local tbl8 = {}
                            local imageTransparency2

                            if flag3 ~= "solid" then
                                imageTransparency2 = 0.45
                            else
                                imageTransparency2 = 0
                            end

                            tbl8.ImageTransparency = imageTransparency2
                            tween(ImageLabel, tbl8, 0.3, "Quad.Out")
                        end
                    end
                end

                local function fn26()
                    ImageLabel.ImageTransparency = 1
                    v16.Visible = false
                end

                local function fn27(url)
                    for _, item in ipairs({
                        function()
                            return game:HttpGet(url)
                        end,
                        function()
                            local v17 = HttpService:RequestAsync({
                                Url = url,
                                Method = "GET",
                                Headers = { Accept = "application/json" },
                            })
                            if type(v17) == "table" and v17.Success then
                                return v17.Body
                            end
                            return nil
                        end,
                        function()
                            local v17

                            pcall(function()
                                local genv

                                if getgenv then
                                    genv = getgenv() or nil
                                else
                                    genv = nil
                                    v17 = genv
                                    return
                                end

                                v17 = genv
                            end)

                            local request_

                            if v17 then
                                request_ = v17.request
                                    or v17.http_request
                                    or request
                                    or http_request
                                    or syn and syn.request
                            else
                                request_ = request or http_request or syn and syn.request
                            end

                            if type(request_) ~= "function" then
                                return nil
                            end
                            local v18 = request_({ Url = url, Method = "GET" })
                            if type(v18) ~= "table" then
                                return nil
                            end
                            local body = v18.Body
                            if body then
                                return body
                            end
                            return v18.body
                        end,
                    }) do
                        local ok2, result2 = pcall(item)
                        if ok2 and type(result2) == "string" and result2 ~= "" then
                            return result2
                        end
                    end

                    return nil
                end

                local function fn28()
                    local num = tonumber(game.GameId)

                    if num then
                        if not (num <= 0) then
                            return string.format("rbxthumb://type=GameIcon&id=%d&w=512&h=512", num)
                        end
                        return nil
                    end

                    return nil
                end

                local function fn29()
                    local num = tonumber(game.GameId)

                    if num then
                        if not (num <= 0) then
                            local str3 = string.format(
                                "https://thumbnails.roblox.com/v1/games/icons?universeIds=%d&size=512x512&format=Png&isCircular=false",
                                num
                            )
                            local v17 = fn27(str3)
                            if not v17 then
                                return nil
                            end

                            local ok2, result2 = pcall(function()
                                return HttpService:JSONDecode(v17)
                            end)

                            if ok2 then
                                if type(result2) ~= "table" then
                                    return nil
                                end

                                if type(result2.data) ~= "table" then
                                    return nil
                                end
                                local v18 = result2.data[1]

                                if type(v18) == "table" and type(v18.imageUrl) == "string" then
                                    if v18.imageUrl ~= "" then
                                        return v18.imageUrl
                                    end
                                    return nil
                                end

                                return nil
                            end

                            return nil
                        end

                        return nil
                    end

                    return nil
                end

                local function fn30()
                    local ok2, result2 = pcall(function()
                        return MarketplaceService:GetProductInfo(game.PlaceId)
                    end)

                    if ok2 and type(result2) == "table" then
                        local num = tonumber(result2.IconImageAssetId)
                        if num and num > 0 then
                            return "rbxassetid://" .. tostring(num)
                        end
                    end

                    return nil
                end

                if flag3 ~= false and flag3 ~= "off" then
                    task.spawn(function()
                        local v17 = fn24(tbl7.Image)
                        if v17 then
                            fn25(v17)
                            return
                        end
                        local v18 = fn28()

                        if not v18 then
                            v18 = fn29()

                            if not v18 then
                                v18 = fn30()
                                if not v18 then
                                    fn26()
                                    return
                                end
                            end
                        end

                        fn25(v18)
                    end)
                end

                local tbl8

                if type(config.Hero) ~= "table" then
                    tbl8 = {}
                else
                    tbl8 = config.Hero or {}
                end

                local flag4 = tbl8[2] == nil
                local tbl9 = {}
                tbl9[1], tbl9[2], tbl9[3] = tbl8[1] or "Welcome back,", tbl8[2] or "", tbl8[3]
                local subtitle = tbl8.Subtitle or object.Title .. " - " .. object.Subtitle
                local title = tbl8.Title

                if title == nil then
                    title = config.HeroTitle
                end

                local str3

                if title ~= nil then
                    str3 = title
                else
                    str3 = "NEXT GENERATION"
                end

                local v17
                local v18, n11, n12

                if type(str3) ~= "string" then
                    v18 = v17
                    n11 = 32
                    n12 = 0
                else
                    local v19

                    if str3 ~= "" then
                        local v20 = v3.plain(object, "", "Hero", {
                            Name = "HeroTitle",
                            Position = UDim2.new(0, 22, 0, 8),
                            Size = UDim2.new(1, -230, 0, 32),
                            TextScaled = true,
                            Rich = true,
                            ZIndex = 3,
                            Parent = guiObject3,
                            Children = { h("UITextSizeConstraint", { MaxTextSize = 30, MinTextSize = 14 }) },
                        })

                        local v21

                        if config.HeroFont ~= false and v4.Fits(str3) then
                            local face = v4.Face
                            local rootFolder = object.RootFolder

                            if not rootFolder then
                                if object.Library then
                                    rootFolder = object.Library.RootFolder or object.Save and object.Save.FolderName
                                else
                                    rootFolder = object.Save and object.Save.FolderName
                                end
                            end

                            v21 = face(rootFolder)

                            if v21 then
                                v20.FontFace = v21
                                v2.KeepFont[v20] = true
                                v20.Position = UDim2.new(0, 22, 0, 0)
                                v20.Size = UDim2.new(1, -230, 0, 48)
                                v20:FindFirstChildOfClass("UITextSizeConstraint").MaxTextSize = 46
                            else
                                v21 = nil
                            end
                        else
                            v21 = nil
                        end

                        v18 = v20

                        if v21 then
                            n11 = 48
                            n12 = 4
                        else
                            n11 = 32
                            n12 = 0
                        end
                    else
                        v18 = v19
                        n11 = 32
                        n12 = 0
                    end
                end

                local function fn31(arg, arg2, rich)
                    local plain

                    if rich then
                        plain = v3.plain or v3.text
                    else
                        plain = v3.text

                        return plain(object, arg2, "Title", {
                            Position = UDim2.fromOffset(22, arg),
                            Size = UDim2.new(1, -230, 0, 19),
                            TextScaled = true,
                            Rich = rich,
                            ZIndex = 3,
                            Parent = guiObject3,
                            Children = { h("UITextSizeConstraint", { MaxTextSize = 17, MinTextSize = 12 }) },
                        })
                    end

                    return plain(object, arg2, "Title", {
                        Position = UDim2.fromOffset(22, arg),
                        Size = UDim2.new(1, -230, 0, 19),
                        TextScaled = true,
                        Rich = rich,
                        ZIndex = 3,
                        Parent = guiObject3,
                        Children = { h("UITextSizeConstraint", { MaxTextSize = 17, MinTextSize = 12 }) },
                    })
                end

                local n13

                if v18 then
                    n13 = 44 + n12 or 20
                else
                    n13 = 20
                end

                local guiObject4 = fn31(n13, tbl9[1], false)
                local n14

                if v18 then
                    n14 = 62 + n12 or 40
                else
                    n14 = 40
                end

                local guiObject5 = fn31(n14, "", true)
                local plain = v3.plain
                local guiObject6 = {}
                local udim2 = UDim2.fromOffset
                local n15

                if v18 then
                    n15 = 86 + n12 or 70
                else
                    n15 = 70
                end

                guiObject6.Position = udim2(22, n15)
                guiObject6.Size = UDim2.new(1, -230, 0, 18)
                guiObject6.Truncate = true
                guiObject6.ZIndex = 3
                guiObject6.Parent = guiObject3
                local sub = plain(object, subtitle, "Sub", guiObject6)

                local function fn32()
                    local v19 = object:Theme()

                    if v18 then
                        local match, v20 = str3:match("^%s*(%S+)%s*(.-)%s*$")
                        match = match or str3
                        local v21 = v18
                        local format = string.format
                        local v22 = v2.ToHex(v19.AccentLight)
                        local v23 = fn11(match)
                        local str4

                        if v20 and v20 ~= "" then
                            str4 = " " .. fn11(v20) or ""
                        else
                            str4 = ""
                        end

                        v21.Text = format('<font color="%s">%s</font>%s', v22, v23, str4)
                        v18.TextColor3 = v19.Text
                    end

                    guiObject4.TextColor3 = v19.SubText
                    local str4

                    if config.MaskIdentity then
                        str4 = v9 or "••••••••"
                    else
                        str4 = "••••••••"
                    end

                    local str5

                    if flag4 then
                        local v20

                        if flag2 then
                            v20 = str4
                        else
                            v20 = v9
                        end

                        str5 = v20 .. "." or tbl9[2]
                    else
                        str5 = tbl9[2]
                    end

                    local text = string.format('<font color="%s">%s</font>', v2.ToHex(v19.AccentLight), fn11(str5))

                    if tbl9[3] and tbl9[3] ~= "" then
                        text ..= " " .. fn11(tbl9[3])
                    end

                    guiObject5.Text = text
                    guiObject5.TextColor3 = v19.Text
                    sub.TextColor3 = v19.SubText
                end

                local v19, v20, v21 = ipairs({ v18, guiObject4, guiObject5, sub })

                for _, value in v19, v20, v21 do
                    if value then
                        value.TextStrokeTransparency = 0.45
                        value.TextStrokeColor3 = Color3.new(0, 0, 0)
                    end
                end

                local function fn33()
                    local v22 = object:Theme()
                    local v23 = v10
                    local text

                    if flag2 then
                        if config.MaskIdentity then
                            text = v9

                            if not v9 then
                                text = "••••••••"

                                if not str then
                                    text = v9
                                end
                            end
                        else
                            text = "••••••••"

                            if not str then
                                text = v9
                            end
                        end
                    else
                        text = v9
                    end

                    v23.Text = text
                    local guiObject7 = v11
                    local eyeOff

                    if flag2 then
                        eyeOff = v3.Icons.eyeOff or v3.Icons.eye
                    else
                        eyeOff = v3.Icons.eye
                    end

                    guiObject7.Image = eyeOff
                    local guiObject8 = v11
                    local mute

                    if flag2 then
                        mute = v22.Mute or v22.AccentLight
                    else
                        mute = v22.AccentLight
                    end

                    guiObject8.ImageColor3 = mute
                    local guiObject9 = TextButton
                    local tile

                    if flag2 then
                        tile = v22.Tile or v22.AccentSoft
                    else
                        tile = v22.AccentSoft
                    end

                    guiObject9.BackgroundColor3 = tile
                    local guiObject10 = TextButton
                    local backgroundTransparency

                    if flag2 then
                        backgroundTransparency = 1
                    else
                        backgroundTransparency = 0
                    end

                    guiObject10.BackgroundTransparency = backgroundTransparency
                    local v24 = TextButton
                    local name

                    if flag2 then
                        name = "ShowName"
                    else
                        name = "HideName"
                    end

                    v24.Name = name
                    fn32()
                end

                setNameHidden = function(arg, arg2)
                    flag2 = arg == true
                    fn33()
                    if arg2 then
                        return
                    end
                    object.Save:Save("_opt_ShowName", not flag2)
                end

                local heroAvatar = fn20(
                    h("Frame", {
                        Name = "Stage",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ClipsDescendants = true,
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, 0, 0, 0),
                        Size = UDim2.new(0, 196, 1, 0),
                        ZIndex = 2,
                    }, guiObject3),
                    "HeroAvatar",
                    "bust",
                    {
                        Anchor = Vector2.new(0.5, 1),
                        Position = UDim2.new(0.5, 0, 1, 6),
                        Size = UDim2.new(0, 116, 0, 116),
                        ZIndex = 3,
                    }
                )

                task.spawn(function()
                    local function fn34()
                        local rootFolder = object.RootFolder

                        if not rootFolder then
                            if object.Library then
                                rootFolder = object.Library.RootFolder or "Quantum Onyx Next"
                            else
                                rootFolder = "Quantum Onyx Next"
                            end
                        end

                        local str4 = rootFolder .. "/Assets"
                        local str5 = str4 .. "/Quantum Onyx Avatar.png"
                        local genv = getgenv and getgenv()
                        local getcustomasset_ = getcustomasset

                        if not getcustomasset_ then
                            if genv then
                                getcustomasset_ = genv.getcustomasset or getsynasset or genv and genv.getsynasset
                            else
                                getcustomasset_ = getsynasset or genv and genv.getsynasset
                            end
                        end

                        if type(getcustomasset_) ~= "function" then
                            return nil
                        end

                        if type(writefile) ~= "function" then
                            return nil
                        end

                        local function fn35(url)
                            local function httpGet()
                                return game:HttpGet(url)
                            end

                            local ok2, result2 = pcall(httpGet)
                            local request_, exitTo

                            if ok2 then
                                if type(result2) == "string" and result2 ~= "" then
                                    return 452018777, result2
                                end

                                if syn then
                                    request_ = syn.request

                                    if request_ then
                                        exitTo = 1
                                    else
                                        exitTo = 2
                                    end
                                else
                                    exitTo = 2
                                end

                                if exitTo == 2 then
                                    request_ = http_request

                                    if request_ then
                                        exitTo = 1
                                    else
                                        if http then
                                            request_ = http.request

                                            if request_ then
                                                exitTo = 1
                                            else
                                                exitTo = 3
                                            end
                                        else
                                            exitTo = 3
                                        end

                                        if exitTo == 3 then
                                            request_ = request

                                            if request_ then
                                                exitTo = 1
                                            else
                                                request_ = httprequest

                                                if request_ then
                                                    exitTo = 1
                                                elseif genv then
                                                    exitTo = 4
                                                else
                                                    exitTo = 5
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                if syn then
                                    request_ = syn.request

                                    if request_ then
                                        exitTo = 1
                                    else
                                        exitTo = 6
                                    end
                                else
                                    exitTo = 6
                                end

                                if exitTo == 6 then
                                    request_ = http_request

                                    if request_ then
                                        exitTo = 1
                                    else
                                        if http then
                                            request_ = http.request

                                            if request_ then
                                                exitTo = 1
                                            else
                                                exitTo = 7
                                            end
                                        else
                                            exitTo = 7
                                        end

                                        if exitTo == 7 then
                                            request_ = request

                                            if request_ then
                                                exitTo = 1
                                            else
                                                request_ = httprequest

                                                if request_ then
                                                    exitTo = 1
                                                elseif genv then
                                                    exitTo = 4
                                                else
                                                    request_ = genv
                                                    exitTo = 1
                                                end
                                            end
                                        end
                                    end
                                end
                            end

                            if exitTo == 4 then
                                request_ = genv.request

                                if request_ then
                                    exitTo = 1
                                else
                                    exitTo = 5
                                end
                            end

                            if exitTo == 5 then
                                if genv then
                                    request_ = genv.http_request or genv and genv.httprequest
                                else
                                    request_ = genv and genv.httprequest
                                end
                            end

                            if type(request_) ~= "function" then
                                return 452018777, nil
                            end
                            local ok3, result3 = pcall(request_, { Url = url, Method = "GET" })

                            if ok3 then
                                if type(result3) ~= "table" then
                                    return 452018777, nil
                                end

                                if result3.StatusCode then
                                    if result3.StatusCode ~= 200 then
                                        return 452018777, nil
                                    end
                                    return 452018777, result3.Body
                                end

                                return 452018777, result3.Body
                            end

                            return 452018777, nil
                        end

                        local v22 = table.pack(
                            fn35(
                                "https://api.github.com/repos/flazhy/QuantumOnyx/commits?path=Util%2FLibraryModule%2FQuantum%20Onyx%20Avatar.png&per_page=1"
                            )
                        )[2]
                        local sha
                        local str6

                        if v22 then
                            local ok2, result2 = pcall(function()
                                return HttpService:JSONDecode(v22)
                            end)

                            sha = nil

                            if ok2 then
                                sha = nil

                                if type(result2) == "table" then
                                    sha = nil

                                    if type(result2[1]) == "table" then
                                        sha = result2[1].sha
                                    end
                                end
                            end

                            if sha then
                                str6 = str4 .. "/Quantum Onyx Avatar-" .. sha .. ".png" or str5
                            else
                                str6 = str5
                            end
                        else
                            str6 = str5
                        end

                        if type(isfile) ~= "function" or not isfile(str6) then
                            local v23 = table.pack(
                                fn35(
                                    "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/Util/LibraryModule/Quantum%20Onyx%20Avatar.png?t="
                                        .. tostring(os.time())
                                )
                            )[2]

                            if type(v23) ~= "string" or v23:sub(1, 8) ~= "\137PNG\r\n\26\n" then
                                if type(isfile) ~= "function" then
                                    return nil
                                end

                                if not isfile(str5) then
                                    return nil
                                end
                                str6 = str5
                            else
                                if type(isfolder) == "function" and type(makefolder) == "function" then
                                    if not isfolder(rootFolder) then
                                        makefolder(rootFolder)
                                    end

                                    if not isfolder(str4) then
                                        makefolder(str4)
                                    end
                                end

                                writefile(str6, v23)

                                if sha then
                                    writefile(str5, v23)
                                end
                            end

                            return getcustomasset_(str6)
                        end

                        return getcustomasset_(str6)
                    end

                    local bust

                    for i = 1, 3 do
                        local ok2
                        ok2, bust = pcall(fn34)
                        if ok2 and type(bust) == "string" and bust ~= "" then
                            break
                        end

                        if i < 3 then
                            task.wait(i * 0.8)
                        end

                        bust = nil
                    end

                    if type(bust) ~= "string" or not heroAvatar.Parent then
                        return
                    end
                    tbl5.bust = bust
                    fn19({ img = heroAvatar, kind = "bust" })
                end)

                local tbl10 = { x = 0, y = 0, tx = 0, ty = 0 }
                local connection

                local function fn34()
                    heroAvatar.Position = UDim2.new(0.5, tbl10.x * 11, 1, 6 + tbl10.y * 5)
                    heroAvatar.Rotation = tbl10.x * 6
                end

                local function fn35()
                    if connection then
                        connection:Disconnect()
                        connection = nil
                    end
                end

                local function fn36(deltaTime)
                    local n16 = 1 - math.exp(-math.min(deltaTime, 0.1) * 12)
                    tbl10.x = tbl10.x + (tbl10.tx - tbl10.x) * n16
                    tbl10.y = tbl10.y + (tbl10.ty - tbl10.y) * n16

                    if math.abs(tbl10.tx - tbl10.x) < 0.002 and math.abs(tbl10.ty - tbl10.y) < 0.002 then
                        local ty = tbl10.ty
                        tbl10.x = tbl10.tx
                        tbl10.y = ty
                        fn35()
                    end

                    fn34()
                end

                local function fn37(tx, ty)
                    tbl10.tx = tx
                    tbl10.ty = ty
                    if connection then
                        return
                    end
                    connection = RunService.RenderStepped:Connect(fn36)
                end

                local function fn38()
                    fn35()
                    tbl10.x = 0
                    tbl10.y = 0
                    tbl10.tx = 0
                    tbl10.ty = 0
                    fn34()
                end

                local parent3 = table.pack(fn15("SystemOverview"))[2]
                fn17(parent3, v3.Icons.dashboard, "System Overview")

                v3.text(object, "Server Players", "Small", {
                    Name = "ServerPlayersTitle",
                    Position = UDim2.new(0, 16, 0, 44),
                    Size = UDim2.new(1, -110, 0, 24),
                    Truncate = true,
                    ZIndex = 3,
                    Parent = parent3,
                })

                local guiObject7 = v3.plain(object, "– / –", "Head", {
                    Name = "ServerPlayersCount",
                    Anchor = Vector2.new(1, 0),
                    Position = UDim2.new(1, -16, 0, 44),
                    Size = UDim2.new(0, 78, 0, 24),
                    Align = Enum.TextXAlignment.Right,
                    ZIndex = 3,
                    Parent = parent3,
                })

                local function fn39()
                    local v22 = object:Theme()

                    local function fn40()
                        return #Players:GetPlayers()
                    end

                    local ok2, result2 = pcall(fn40)

                    if ok2 then
                        local maxPlayers = Players.MaxPlayers
                        local v23 = guiObject7
                        local str4 = tostring(result2)
                        local str5

                        if type(maxPlayers) ~= "number" then
                            str5 = "–"
                        else
                            str5 = tostring(maxPlayers) or "–"
                        end

                        v23.Text = str4 .. " / " .. str5
                        local flag5 = type(maxPlayers) == "number" and maxPlayers > 0 and result2 >= maxPlayers
                        local guiObject8 = guiObject7
                        local warn_

                        if flag5 then
                            warn_ = object:Theme().Warn or object:Theme().Text
                        else
                            warn_ = object:Theme().Text
                            guiObject8.TextColor3 = warn_
                            return
                        end

                        guiObject8.TextColor3 = warn_
                        return
                    end

                    local text = v22.Text
                    guiObject7.Text = "– / –"
                    guiObject7.TextColor3 = text
                end

                fn39()

                object:Bind(Players.PlayerAdded, function()
                    fn39()
                end)

                object:Bind(Players.PlayerRemoving, function()
                    fn39()
                end)

                local tbl11 = {}

                local function fn40(key, key2, arg)
                    local v22 = v3.card(object, parent3, {
                        Name = "StatTile",
                        Radius = radius.Tile,
                        Role = "Tile",
                        Position = UDim2.new(0, 16, 0, 88),
                        Size = UDim2.new(0, 90, 0, 90),
                    })

                    local Frame4 = h("Frame", {
                        Name = "CaptionHead",
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, 8),
                        Size = UDim2.new(1, -8, 0, 16),
                        ZIndex = 3,
                        Parent = v22,
                    })

                    h("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 5),
                    }, Frame4)

                    local icon = v3.icon(Frame4, arg, 12, object:Theme().SubText, { LayoutOrder = 1, ZIndex = 3 })

                    local caption = v3.plain(object, string.upper(key2), "Cap", {
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2.new(0, 0, 0, 16),
                        Truncate = false,
                        TextSize = 10,
                        LayoutOrder = 2,
                        ZIndex = 3,
                        Parent = Frame4,
                        Children = { h("UITextSizeConstraint", { MaxTextSize = 10, MinTextSize = 10 }) },
                    })

                    tbl11[key] = {
                        Frame = v22,
                        Value = v3.plain(object, "-", "Display", {
                            AnchorPoint = Vector2.new(0.5, 0),
                            Position = UDim2.new(0.5, 0, 0, 5),
                            Size = UDim2.new(1, -12, 0, 26),
                            TextSize = 20,
                            Align = Enum.TextXAlignment.Center,
                            ZIndex = 4,
                            Parent = h("Frame", {
                                Name = "Body",
                                BackgroundTransparency = 1,
                                AnchorPoint = Vector2.new(0.5, 0),
                                Position = UDim2.new(0.5, 0, 0, 24),
                                Size = UDim2.new(1, 0, 0, 36),
                                ZIndex = 4,
                                Parent = v22,
                            }),
                            Children = { h("UITextSizeConstraint", { MaxTextSize = 20, MinTextSize = 20 }) },
                        }),
                        Sub = v3.plain(object, "", "Cap", {
                            AnchorPoint = Vector2.new(0.5, 0),
                            Position = UDim2.new(0.5, 0, 0, 62),
                            Size = UDim2.new(1, -12, 0, 16),
                            TextSize = 11,
                            Align = Enum.TextXAlignment.Center,
                            Truncate = true,
                            ZIndex = 4,
                            Parent = v22,
                        }),
                        Caption = caption,
                        Icon = icon,
                    }

                    return tbl11[key]
                end

                local fps = fn40(1, "FPS", v3.Icons.gauge)
                local ping = fn40(2, "Ping", v3.Icons.wifi)
                local country = fn40(3, "Country", v3.Icons.globe)
                local executor = fn40(4, "Executor", v3.Icons.cpu)
                local text = "Roblox"
                local str4 = ""

                pcall(function()
                    if identifyexecutor then
                        local v22, v23 = identifyexecutor()
                        local str5 = tostring(v22 or text)
                        local str6 = tostring(v23 or "")
                        text = str5
                        str4 = str6
                    end
                end)

                local v22

                pcall(function()
                    local match =
                        tostring(game:GetService("LocalizationService").RobloxLocaleId or ""):match("[-_](%a%a%a?%a?)$")

                    if match and #match >= 2 then
                        v22 = string.upper(match:sub(1, 2))
                    end
                end)

                if v22 then
                    country.Value.Text = fn4(v22) or v22
                    object.TSet(country.Sub, v22)
                else
                    country.Value.Text = "-"
                    object.TSet(country.Sub, "locating")
                end

                task.spawn(function()
                    local ok2, result2 = pcall(function()
                        return game:GetService("LocalizationService"):GetCountryRegionForPlayerAsync(localPlayer)
                    end)

                    local str5

                    if ok2 then
                        str5 = tostring(result2 or "")

                        if str5 then
                            if str5 == "" then
                                str5 = v22 or str5
                            end
                        else
                            str5 = ""
                            str5 = v22 or str5
                        end
                    else
                        str5 = ""
                        str5 = v22 or str5
                    end

                    if str5 ~= "" and country.Value.Parent then
                        local v23 = string.upper(str5)
                        country.Value.Text = fn4(v23) or v23:sub(1, 6)
                        object.TSet(country.Sub, v23)
                        return
                    end

                    if country.Value.Parent then
                        object.TSet(country.Sub, "unavailable")
                    end
                end)

                executor.Value.Text = text

                if str4 ~= "" then
                    object.TSet(executor.Sub, str4)
                else
                    object.TSet(executor.Sub, "executor")
                end

                local function fn41(arg, arg2, arg3, arg4)
                    local v23 = object:Theme()
                    local flag5

                    if arg4 then
                        flag5 = arg <= arg3
                        if arg <= arg2 then
                            return v23.Good, "EXCELLENT"
                        end
                    else
                        flag5 = arg >= arg3
                        if arg >= arg2 then
                            return v23.Good, "EXCELLENT"
                        end
                    end

                    if flag5 then
                        return v23.Warn, "GREAT"
                    end
                    return v23.Bad, "POOR"
                end

                local function fn42()
                    local v23 = object:Theme()

                    if not (tbl2.fps > 0) then
                        if fps.Sub.Text ~= "" then
                            fps.Sub.Text = ""
                        end

                        if fps.Sub.TextColor3 ~= v23.Mute then
                            fps.Sub.TextColor3 = v23.Mute
                        end

                        if fps.Value.Text ~= "-" then
                            fps.Value.Text = "-"
                        end

                        if fps.Value.TextColor3 ~= v23.Mute then
                            fps.Value.TextColor3 = v23.Mute
                        end
                    else
                        local textColor3, v24 = fn41(tbl2.fps, 60, 40, false)
                        local text2 = tostring(math.floor(tbl2.fps + 0.5))

                        if fps.Sub.Text ~= v24 then
                            object.TSet(fps.Sub, v24)
                        end

                        if fps.Sub.TextColor3 ~= v23.Mute then
                            fps.Sub.TextColor3 = v23.Mute
                        end

                        if fps.Value.Text ~= text2 then
                            fps.Value.Text = text2
                        end

                        if fps.Value.TextColor3 ~= textColor3 then
                            fps.Value.TextColor3 = textColor3
                        end
                    end

                    if not (tbl2.ping > 0) then
                        if ping.Sub.Text ~= "" then
                            ping.Sub.Text = ""
                        end

                        if ping.Sub.TextColor3 ~= v23.Mute then
                            ping.Sub.TextColor3 = v23.Mute
                        end

                        if ping.Value.Text ~= "-" then
                            ping.Value.Text = "-"
                        end

                        if ping.Value.TextColor3 ~= v23.Mute then
                            ping.Value.TextColor3 = v23.Mute
                        end
                    else
                        local textColor3, v24 = fn41(tbl2.ping, 60, 120, true)
                        local text2 = math.floor(tbl2.ping + 0.5) .. " ms"

                        if ping.Sub.Text ~= v24 then
                            object.TSet(ping.Sub, v24)
                        end

                        if ping.Sub.TextColor3 ~= v23.Mute then
                            ping.Sub.TextColor3 = v23.Mute
                        end

                        if ping.Value.Text ~= text2 then
                            ping.Value.Text = text2
                        end

                        if ping.Value.TextColor3 ~= textColor3 then
                            ping.Value.TextColor3 = textColor3
                        end
                    end

                    if country.Value.TextColor3 ~= color then
                        country.Value.TextColor3 = color
                    end

                    if executor.Value.TextColor3 ~= v23.AccentLight then
                        executor.Value.TextColor3 = v23.AccentLight
                    end

                    if country.Sub.TextColor3 ~= v23.Mute then
                        country.Sub.TextColor3 = v23.Mute
                    end

                    if executor.Sub.TextColor3 ~= v23.Mute then
                        executor.Sub.TextColor3 = v23.Mute
                    end

                    if fps.Caption.TextColor3 ~= v23.Mute then
                        fps.Caption.TextColor3 = v23.Mute
                    end

                    if ping.Caption.TextColor3 ~= v23.Mute then
                        ping.Caption.TextColor3 = v23.Mute
                    end

                    if country.Caption.TextColor3 ~= v23.Mute then
                        country.Caption.TextColor3 = v23.Mute
                    end

                    if executor.Caption.TextColor3 ~= v23.Mute then
                        executor.Caption.TextColor3 = v23.Mute
                    end

                    if fps.Icon.ImageColor3 ~= v23.SubText then
                        fps.Icon.ImageColor3 = v23.SubText
                    end

                    if ping.Icon.ImageColor3 ~= v23.SubText then
                        ping.Icon.ImageColor3 = v23.SubText
                    end

                    if country.Icon.ImageColor3 ~= v23.SubText then
                        country.Icon.ImageColor3 = v23.SubText
                    end

                    if executor.Icon.ImageColor3 ~= v23.SubText then
                        executor.Icon.ImageColor3 = v23.SubText
                    end
                end

                local v23 = table.pack(fn15("Pinned"))[2]
                fn17(v23, v3.Icons.pin, "Pinned")

                local textLabel = v3.badge(object, v23, "0", {
                    Name = "PinCount",
                    Anchor = Vector2.new(1, 0),
                    Position = UDim2.new(1, -14, 0, 14),
                    Size = UDim2.new(0, 24, 0, 18),
                    ZIndex = 3,
                }):FindFirstChildOfClass("TextLabel")

                local ScrollingFrame = h("ScrollingFrame", {
                    Name = "PinList",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 8, 0, 38),
                    Size = UDim2.new(1, -16, 1, -44),
                    CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    ScrollBarImageColor3 = v6.Line,
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
                    ZIndex = 3,
                    Children = { v2.listLayout(4, false, Enum.HorizontalAlignment.Center) },
                }, v23)

                local v24 = table.pack(fn15("QuickOptions"))[2]
                local tbl12 = {}

                local function fn43(arg, title2, get, callback)
                    local v25 = v3.toggleRow(object, v24, {
                        Name = "QuickRow",
                        Title = title2,
                        State = get(),
                        Height = 31,
                        Role = "Tile",
                        Radius = radius.Chip,
                        Style = "Small",
                        Inset = 10,
                        TextRight = 62,
                        Position = UDim2.fromOffset(8, 5 + (arg - 1) * 35),
                        Size = UDim2.new(1, -16, 0, 31),
                    })

                    v25.Frame.Activated:Connect(function()
                        local flag5 = not get()
                        callback(flag5)
                        v25.Switch.Set(flag5)
                    end)

                    tbl12[#tbl12 + 1] = { sw = v25.Switch, get = get }
                end

                fn43(1, "Auto Save", function()
                    if object.GetAutoSave then
                        return object.GetAutoSave() == true
                    end
                    return true
                end, function(arg)
                    if object.SetAutoSave then
                        object.SetAutoSave(arg)
                    end
                end)

                fn43(2, "Performance", function()
                    return object.Lite == true
                end, function(arg)
                    object:SetLite(arg)
                end)

                local parent4 = table.pack(fn15("ActiveFunctions"))[2]

                local Frame4 = h("Frame", {
                    Name = "Head",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 16, 0, 10),
                    Size = UDim2.new(1, -226, 0, 24),
                    ZIndex = 3,
                    Children = {
                        h("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 8),
                        }),
                    },
                }, parent4)

                v3.icon(Frame4, v3.Icons.activity, 16, v6.AccentLight, { LayoutOrder = 1, ZIndex = 3 })

                v3.text(object, "Active Functions", "Head", {
                    Size = UDim2.new(0, 0, 1, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = 15,
                    LayoutOrder = 2,
                    ZIndex = 3,
                    Parent = Frame4,
                })

                local v25, v26 = v3.badge(object, Frame4, "0", { Name = "CountChip", Order = 3, ZIndex = 3 })

                local TextButton3 = h("TextButton", {
                    Name = "ClearAll",
                    BackgroundTransparency = 1,
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -14, 0, 10),
                    Size = UDim2.new(0, 92, 0, 24),
                    ZIndex = 3,
                    Children = { corner(radius.Chip) },
                }, parent4)

                local v27 = v3.icon(
                    TextButton3,
                    v3.Icons.trash,
                    14,
                    v6.Mute,
                    { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -2, 0.5, 0), ZIndex = 3 }
                )

                local guiObject8 = v3.text(object, "Clear All", "Tag", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -22, 0.5, 0),
                    Size = UDim2.new(0, 64, 0, 20),
                    Align = Enum.TextXAlignment.Right,
                    TextColor3 = v6.Mute,
                    ZIndex = 3,
                    Parent = TextButton3,
                })

                local activePanel = object.ActivePanel

                local TextButton4 = h("TextButton", {
                    Name = "ViewAll",
                    BackgroundTransparency = 1,
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -112, 0, 10),
                    Size = UDim2.new(0, 92, 0, 24),
                    ZIndex = 3,
                    Children = { corner(radius.Chip) },
                }, parent4)

                local v28 = v3.icon(
                    TextButton4,
                    v3.Icons.expand,
                    14,
                    v6.Mute,
                    { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -2, 0.5, 0), ZIndex = 3 }
                )

                local v29 = v3.text(object, "View all", "Tag", {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -22, 0.5, 0),
                    Size = UDim2.new(0, 68, 0, 20),
                    Align = Enum.TextXAlignment.Right,
                    TextColor3 = v6.Mute,
                    ZIndex = 3,
                    Parent = TextButton4,
                })

                local function fn44(arg)
                    local v30 = object:Theme()
                    local accentLight

                    if activePanel.IsOpen() then
                        accentLight = v30.AccentLight or v30.Mute
                    else
                        accentLight = v30.Mute
                    end

                    motor.Tween(v29, { TextColor3 = accentLight }, arg or 0.14, "Quad.Out")
                    motor.Tween(v28, { ImageColor3 = accentLight }, arg or 0.14, "Quad.Out")
                end

                TextButton4.Activated:Connect(function()
                    object:BumpAction()
                    activePanel.Toggle()
                end)

                table.insert(activePanel.Listeners, function()
                    fn44(0.16)
                end)

                local v30 = v3.text(object, "Nothing is running. Switch on a toggle and it shows up here.", "Cap", {
                    Position = UDim2.new(0, 16, 0, 46),
                    Size = UDim2.new(1, -32, 0, 58),
                    Wrapped = true,
                    Align = Enum.TextXAlignment.Center,
                    VAlign = Enum.TextYAlignment.Center,
                    ZIndex = 3,
                    Parent = parent4,
                })

                local tbl13 = {}
                local n16 = 190
                local fn45

                fn45 = function()
                    local v31, v32, v33 = ipairs(tbl13)

                    for _, value in v31, v32, v33 do
                        value:Destroy()
                    end

                    tbl13 = {}
                    local v34 = object:Theme()
                    local tbl14 = {}
                    local v35, v36, v37 = ipairs(object.ActiveFns)

                    for _, value in v35, v36, v37 do
                        if value.Get() then
                            tbl14[#tbl14 + 1] = value
                        end
                    end

                    local n17 = math.min(#tbl14, 6)
                    local v38 = v26
                    local text2

                    if not (n17 > 0) then
                        text2 = "0"
                    else
                        text2 = tostring(n17) or "0"
                    end

                    v38.Text = text2
                    local v39, v40, v41 = ipairs(tbl14)
                    local active = false
                    local exitTo

                    for _, value in v39, v40, v41 do
                        if object:IsBulkOffEligible(value) then
                            exitTo = 1
                            break
                        end
                    end

                    if exitTo == 1 then
                        active = true
                    end

                    TextButton3.Active = active
                    TextButton3.AutoButtonColor = active
                    local text3

                    if active then
                        text3 = v34.Text or v34.Mute
                    else
                        text3 = v34.Mute
                    end

                    guiObject8.TextColor3 = text3
                    local guiObject9 = v27
                    local mute

                    if active then
                        mute = v34.Mute or v34.Line
                    else
                        mute = v34.Line
                    end

                    guiObject9.ImageColor3 = mute
                    v30.Visible = #tbl14 == 0
                    local n18 = math.min(#tbl14, 6)

                    if #tbl14 > 6 then
                        n18 = 5
                    end

                    for i = 1, n18 do
                        local v42 = tbl14[i]

                        local button = v3.card(object, parent4, {
                            Button = true,
                            Name = "ActiveChip",
                            Radius = radius.Chip,
                            Role = "Tile",
                            Position = UDim2.fromOffset(
                                16 + (i - 1) % 3 * (n16 + 8),
                                46 + math.floor((i - 1) / 3) * 34
                            ),
                            Size = UDim2.fromOffset(n16, 28),
                        })

                        v3.text(object, v42.Title, "Small", {
                            Position = UDim2.new(0, 10, 0, 0),
                            Size = UDim2.new(1, -38, 1, 0),
                            Truncate = true,
                            Align = Enum.TextXAlignment.Left,
                            ZIndex = 3,
                            Parent = button,
                        })

                        local TextButton5 = h("TextButton", {
                            Name = "ChipOff",
                            BackgroundTransparency = 1,
                            Text = "",
                            AutoButtonColor = false,
                            AnchorPoint = Vector2.new(1, 0.5),
                            Position = UDim2.new(1, -6, 0.5, 0),
                            Size = UDim2.new(0, 20, 0, 20),
                            ZIndex = 4,
                            Children = { corner(radius.Chip) },
                        }, button)

                        local guiObject10 = v3.icon(
                            TextButton5,
                            v3.Icons.close,
                            11,
                            object:Theme().Mute,
                            { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ZIndex = 5 }
                        )

                        TextButton5.Activated:Connect(function()
                            object:BumpAction()

                            if v42.Set then
                                pcall(v42.Set, false)
                            end

                            object:ActiveChanged()
                            fn45()
                        end)

                        TextButton5.MouseEnter:Connect(function()
                            guiObject10.ImageColor3 = object:Theme().Bad
                        end)

                        TextButton5.MouseLeave:Connect(function()
                            guiObject10.ImageColor3 = object:Theme().Mute
                        end)

                        button.Activated:Connect(function()
                            if v42.Entry then
                                object:NavigateToSearchEntry(v42.Entry)
                            end
                        end)

                        tbl13[#tbl13 + 1] = button
                    end

                    if not (#tbl14 > 6) then
                        return
                    end
                    local tag = v3.Styles.Tag

                    local TextButton5 = h("TextButton", {
                        Name = "More",
                        BackgroundTransparency = 1,
                        AutoButtonColor = false,
                        Text = "+" .. #tbl14 - 5 .. " more",
                        Font = tag[1],
                        TextSize = tag[2],
                        TextColor3 = v34.AccentLight,
                        Position = UDim2.fromOffset(16 + 2 * (n16 + 8), 80),
                        Size = UDim2.fromOffset(n16, 28),
                        ZIndex = 3,
                    }, parent4)

                    TextButton5.Activated:Connect(function()
                        object:BumpAction()
                        activePanel.Open()
                    end)

                    tbl13[#tbl13 + 1] = TextButton5
                end

                TextButton3.Activated:Connect(function()
                    object:BumpAction()
                    object:TurnAllOff()
                    fn45()
                end)

                local flag5 = false

                object.OnActiveChanged = function()
                    object.ActivePanel.Queue()

                    if tbl2.active then
                        if flag5 then
                            return
                        end
                        flag5 = true

                        task.defer(function()
                            flag5 = false

                            if tbl2.active and parent4.Parent then
                                fn45()
                            end
                        end)
                    end
                end

                object.Favorites.Refresh = function()
                    if ScrollingFrame.Parent then
                        local v31, v32, v33 = ipairs(ScrollingFrame:GetChildren())

                        for _, value in v31, v32, v33 do
                            if value:IsA("GuiObject") then
                                value:Destroy()
                            end
                        end

                        local v34 = object:Theme()
                        local list = object.Favorites.List
                        textLabel.Text = tostring(#list)

                        if #list ~= 0 then
                            local v35, v36, v37 = ipairs(list)

                            for k, value in v35, v36, v37 do
                                local v38 = object.Favorites.Entries[value]
                                local title2

                                if v38 then
                                    title2 = v38.title or value:match("([^|]+)$") or value
                                else
                                    title2 = value:match("([^|]+)$") or value
                                end

                                local str5, v39, TextButton5

                                if v38 then
                                    str5 = (v38.tabTitle or "") .. " › " .. (v38.menuTitle or "") or ""
                                else
                                    str5 = ""

                                    v39 = v3.card(object, ScrollingFrame, {
                                        Button = true,
                                        Name = "PinRow",
                                        Height = 31,
                                        Order = k,
                                        Radius = radius.Chip,
                                        Role = "Tile",
                                    })

                                    object.TLabel(title2, {
                                        Position = UDim2.new(0, 10, 0, 1),
                                        Size = UDim2.new(1, -42, 0, 16),
                                        Font = Enum.Font.GothamBold,
                                        TextSize = 13,
                                        Color = v34.Text,
                                        Truncate = true,
                                        ZIndex = 3,
                                        Parent = v39,
                                    })

                                    object.TLabel(str5, {
                                        Position = UDim2.new(0, 10, 0, 16),
                                        Size = UDim2.new(1, -42, 0, 14),
                                        Font = Enum.Font.Gotham,
                                        TextSize = 12,
                                        Color = v34.Mute,
                                        Truncate = true,
                                        ZIndex = 3,
                                        Parent = v39,
                                    })

                                    TextButton5 = h("TextButton", {
                                        Name = "Unpin",
                                        BackgroundTransparency = 1,
                                        Text = "",
                                        AutoButtonColor = false,
                                        AnchorPoint = Vector2.new(1, 0.5),
                                        Position = UDim2.new(1, -4, 0.5, 0),
                                        Size = UDim2.new(0, 24, 0, 24),
                                        ZIndex = 4,
                                        Children = { corner(0, 1) },
                                    }, v39)

                                    v3.icon(TextButton5, v3.Icons.close, 11, v34.Mute, {
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.new(0.5, 0, 0.5, 0),
                                        ZIndex = 4,
                                    })

                                    TextButton5.Activated:Connect(function()
                                        if v38 and v38.TogglePin then
                                            v38.TogglePin()
                                        end
                                    end)

                                    v39.Activated:Connect(function()
                                        if v38 then
                                            object:NavigateToSearchEntry(v38)
                                        end
                                    end)

                                    continue
                                end

                                v39 = v3.card(object, ScrollingFrame, {
                                    Button = true,
                                    Name = "PinRow",
                                    Height = 31,
                                    Order = k,
                                    Radius = radius.Chip,
                                    Role = "Tile",
                                })

                                object.TLabel(title2, {
                                    Position = UDim2.new(0, 10, 0, 1),
                                    Size = UDim2.new(1, -42, 0, 16),
                                    Font = Enum.Font.GothamBold,
                                    TextSize = 13,
                                    Color = v34.Text,
                                    Truncate = true,
                                    ZIndex = 3,
                                    Parent = v39,
                                })

                                object.TLabel(str5, {
                                    Position = UDim2.new(0, 10, 0, 16),
                                    Size = UDim2.new(1, -42, 0, 14),
                                    Font = Enum.Font.Gotham,
                                    TextSize = 12,
                                    Color = v34.Mute,
                                    Truncate = true,
                                    ZIndex = 3,
                                    Parent = v39,
                                })

                                TextButton5 = h("TextButton", {
                                    Name = "Unpin",
                                    BackgroundTransparency = 1,
                                    Text = "",
                                    AutoButtonColor = false,
                                    AnchorPoint = Vector2.new(1, 0.5),
                                    Position = UDim2.new(1, -4, 0.5, 0),
                                    Size = UDim2.new(0, 24, 0, 24),
                                    ZIndex = 4,
                                    Children = { corner(0, 1) },
                                }, v39)

                                v3.icon(TextButton5, v3.Icons.close, 11, v34.Mute, {
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Position = UDim2.new(0.5, 0, 0.5, 0),
                                    ZIndex = 4,
                                })

                                TextButton5.Activated:Connect(function()
                                    if v38 and v38.TogglePin then
                                        v38.TogglePin()
                                    end
                                end)

                                v39.Activated:Connect(function()
                                    if v38 then
                                        object:NavigateToSearchEntry(v38)
                                    end
                                end)
                            end

                            return
                        end

                        v3.icon(ScrollingFrame, v3.Icons.pin, 14, v34.Mute, { Name = "EmptyIcon", LayoutOrder = 1 })

                        v3.text(
                            object,
                            "Hover or tap a control and press its pin, or right-click it, to pin it here.",
                            "Cap",
                            {
                                Size = UDim2.new(1, 0, 0, 40),
                                Wrapped = true,
                                Align = Enum.TextXAlignment.Center,
                                LayoutOrder = 2,
                                VAlign = Enum.TextYAlignment.Top,
                                Name = "EmptyState",
                                Parent = ScrollingFrame,
                            }
                        )
                    end
                end

                local v31

                local function relayoutOverview(width, height)
                    local total = math.max(height, 440)
                    local x = n5 + n6
                    local right = math.max(width - x, 1)
                    local side = n5
                    local overview = math.max(right - side - n6, 1)
                    local rowY = 116 + n6
                    local activeY = rowY + n7 + n6

                    fn16(parent, 0, 0, n5, 212)
                    fn16(parent2, 0, 212 + n6, n5, total - 212 - n6)
                    fn16(guiObject3, x, 0, right, 116)
                    fn16(parent3, x, rowY, overview, n7)
                    fn16(v24, x + overview + n6, rowY, side, 76)
                    fn16(v23, x + overview + n6, rowY + 76 + n6, side, n7 - 76 - n6)
                    fn16(parent4, x, activeY, right, total - activeY)

                    local tileWidth = math.floor((overview - 32 - 24) / 4)

                    for i, key in ipairs({ 1, 2, 3, 4 }) do
                        local tile = tbl11[key]

                        if tile then
                            tile.Frame.Position = UDim2.fromOffset(16 + (i - 1) * (tileWidth + 8), 88)
                            tile.Frame.Size = UDim2.fromOffset(tileWidth, 90)
                        end
                    end

                    n16 = math.floor((right - 32 - 16) / 3)
                    scrollFrame.CanvasSize = UDim2.fromOffset(0, total)
                    scrollFrame.ScrollingEnabled = total > height

                    if tbl2.active then
                        fn45()
                    end
                end

                relayoutOverview(object.ContentW, object.ContentH)
                object.RelayoutOverview = relayoutOverview

                object:AddResizeHook(function()
                    relayoutOverview(object.ContentW, object.ContentH)
                end)

                local function fn46()
                    local active = tbl2.active

                    if active then
                        active = object.UIVisible

                        if active then
                            local minimized = object.Minimized
                            active = not minimized
                            if not minimized then
                                return scrollFrame.Visible
                            end
                        end
                    end

                    return active
                end

                local function fn47(fps2, ping2)
                    tbl2.fps = fps2
                    tbl2.ping = ping2

                    if fn46() then
                        local n17 = os.clock() - object.Stats.started
                        playtime.Text = fn12(n17)
                        session.Text = fn13(n17)
                        fn42()
                    end
                end

                local n17 = 0

                object:Bind(UserInputService.InputChanged, function(input)
                    if object.Lite then
                        return
                    end

                    if
                        input.UserInputType ~= Enum.UserInputType.MouseMovement
                        and input.UserInputType ~= Enum.UserInputType.Touch
                    then
                        return
                    end

                    if not fn46() then
                        return
                    end
                    local now = os.clock()
                    if now - n17 < 0.016 then
                        return
                    end
                    n17 = now
                    local absoluteSize = guiObject3.AbsoluteSize
                    if absoluteSize.X <= 0 then
                        return
                    end
                    local n18 = guiObject3.AbsolutePosition + absoluteSize / 2
                    local absoluteSize2 = object.Body.AbsoluteSize
                    fn37(
                        math.clamp((input.Position.X - n18.X) / math.max(absoluteSize2.X * 0.5, 1), -1, 1),
                        math.clamp((input.Position.Y - n18.Y) / math.max(absoluteSize2.Y * 0.5, 1), -1, 1)
                    )
                end)

                object.Body.MouseLeave:Connect(function()
                    if tbl10.x ~= 0 then
                        fn37(0, 0)
                        return
                    end

                    if tbl10.y ~= 0 then
                        fn37(0, 0)
                        return
                    end

                    if tbl10.tx ~= 0 then
                        fn37(0, 0)
                        return
                    end

                    if tbl10.ty ~= 0 then
                        fn37(0, 0)
                    end
                end)

                local tbl14 = { parent, guiObject3, parent3, v23, v24, parent2, parent4 }

                local function fn48()
                    if object.Lite then
                        return
                    end

                    for i, item in ipairs(tbl14) do
                        local position = tbl3[item]

                        if position then
                            motor.CancelAll(item)
                            item.Position = position + UDim2.new(0, 0, 0, 12)

                            task.delay((i - 1) * 0.04, function()
                                if item.Parent and tbl3[item] == position then
                                    motor.Tween(item, { Position = position }, 0.45, "Quint.Out")
                                end
                            end)
                        end
                    end
                end

                local function fn49()
                    local active = tbl2.active
                    tbl2.active = true

                    if object.Perf then
                        local ping2 = object.Perf.ping
                        tbl2.fps = object.Perf.fps
                        tbl2.ping = ping2
                    end

                    local n18 = os.clock() - object.Stats.started
                    playtime.Text = fn12(n18)
                    session.Text = fn13(n18)
                    fn22()
                    fn32()

                    for _, item in ipairs(tbl12) do
                        item.sw.Set(item.get(), false)
                    end

                    if object.Favorites.Refresh then
                        object.Favorites.Refresh()
                    end

                    fn45()
                    local n19 = os.clock() - object.Stats.started
                    playtime.Text = fn12(n19)
                    session.Text = fn13(n19)
                    fn42()
                    fn39()

                    if not v7 then
                        v7 = object:SubscribePerf(fn47)
                    end

                    if active then
                        return
                    end
                    fn38()
                    fn48()
                end

                local function fn50()
                    tbl2.active = false
                    fn38()

                    if v7 then
                        v7()
                        v7 = nil
                    end
                end

                object.OnPageShown = function(self, arg)
                    if arg ~= tab then
                        return
                    end
                    fn49()
                end

                object.OnPageHidden = function(self, arg)
                    if arg ~= tab then
                        return
                    end
                    fn50()
                end

                object.OnReveal = function()
                    if object.SearchActiveFrame == scrollFrame and not tbl2.active then
                        fn49()
                    end
                end

                object.OnLite = function()
                    for _, item in ipairs(tbl12) do
                        item.sw.Set(item.get(), false)
                    end

                    if object.Lite then
                        fn38()
                    end
                end

                table.insert(object.ThemeHooks, function()
                    fn33()
                    fn22()
                    fn42()
                    fn39()
                    fn45()
                    fn44(0)

                    for _, item in ipairs(tbl4) do
                        fn19(item)
                    end

                    if object.Favorites.Refresh then
                        object.Favorites.Refresh()
                    end
                end)

                table.insert(object.CleanupHooks, fn50)
                fn22()
                fn33()
                fn42()

                if object.Favorites.Refresh then
                    object.Favorites.Refresh()
                end

                task.defer(function()
                    if object.Favorites.Refresh then
                        object.Favorites.Refresh()
                    end

                    task.delay(1.5, function()
                        if object.Favorites.Refresh then
                            object.Favorites.Refresh()
                        end
                    end)
                end)

                tab.SetNameHidden = setNameHidden

                tab.NameHidden = function()
                    return flag2
                end

                return tab
            end,
        }
    end

    local v6 = fn9()

    local function fn10()
        return {
            PathToAsset = function(arg, arg2)
                if type(arg) ~= "string" then
                    return nil
                end

                if arg ~= "" then
                    local str = arg:gsub("^%s+", ""):gsub("%s+$", "")

                    if str ~= "" then
                        if str:match("^%d+$") then
                            return "rbxassetid://" .. str
                        end

                        if str:find("^rbxassetid://") then
                            return str
                        end

                        if str:find("^rbxasset://") then
                            return str
                        end

                        if str:find("^http://") then
                            return str
                        end

                        if str:find("^https://") then
                            return str
                        end
                        local v7 = getcustomasset
                        local getsynasset_

                        if v7 then
                            getsynasset_ = v7
                        else
                            local v8

                            if getgenv then
                                local getcustomasset_ = getgenv().getcustomasset

                                if getcustomasset_ then
                                    getsynasset_ = getcustomasset_
                                else
                                    v8 = getsynasset

                                    if v8 then
                                        getsynasset_ = v8
                                    else
                                        if not getgenv then
                                            return str
                                        end
                                        getsynasset_ = getgenv().getsynasset
                                        if not getsynasset_ then
                                            return str
                                        end
                                    end
                                end
                            else
                                v8 = getsynasset

                                if v8 then
                                    getsynasset_ = v8
                                else
                                    if not getgenv then
                                        return str
                                    end
                                    getsynasset_ = getgenv().getsynasset
                                    if not getsynasset_ then
                                        return str
                                    end
                                end
                            end
                        end

                        local ok, result = pcall(getsynasset_, str)
                        if ok and type(result) == "string" and result ~= "" then
                            return result
                        end

                        if arg2 then
                            local ok2, result2 = pcall(getsynasset_, arg2 .. "/" .. str)
                            if ok2 and type(result2) == "string" and result2 ~= "" then
                                return result2
                            end
                            local ok3, result3 = pcall(getsynasset_, arg2 .. "\\" .. str)
                            if ok3 and type(result3) == "string" and result3 ~= "" then
                                return result3
                            end
                        end

                        local ok2, result2 = pcall(function()
                            return getsynasset_(str, true)
                        end)

                        if ok2 and type(result2) == "string" and result2 ~= "" then
                            return result2
                        end
                        return str
                    end

                    return nil
                end

                return nil
            end,
            ListImages = function(arg)
                local list = {}

                if isfolder then
                    if listfiles then
                        if isfolder(arg) then
                            local ok, result = pcall(listfiles, arg)

                            if ok then
                                if result then
                                    local v7, v8, v9 = ipairs(result)

                                    for _, value in v7, v8, v9 do
                                        local v10 = string.lower(value)

                                        if v10:find("%.png") then
                                            table.insert(list, value)
                                        elseif v10:find("%.jpe?g") then
                                            table.insert(list, value)
                                        elseif v10:find("%.webp") then
                                            table.insert(list, value)
                                        elseif v10:find("%.gif") then
                                            table.insert(list, value)
                                        elseif v10:find("%.bmp") then
                                            table.insert(list, value)
                                        end
                                    end

                                    table.sort(list)
                                    return list
                                end

                                return list
                            end

                            return list
                        end

                        return list
                    end

                    return list
                end

                return list
            end,
            ListVideos = function(arg)
                local list = {}

                if isfolder then
                    if listfiles then
                        if isfolder(arg) then
                            local ok, result = pcall(listfiles, arg)

                            if ok then
                                if result then
                                    local v7, v8, v9 = ipairs(result)

                                    for _, value in v7, v8, v9 do
                                        local v10 = string.lower(value)

                                        if v10:find("%.webm") then
                                            table.insert(list, value)
                                        elseif v10:find("%.mp4") then
                                            table.insert(list, value)
                                        elseif v10:find("%.mov") then
                                            table.insert(list, value)
                                        elseif v10:find("%.mkv") then
                                            table.insert(list, value)
                                        elseif v10:find("%.avi") then
                                            table.insert(list, value)
                                        end
                                    end

                                    table.sort(list)
                                    return list
                                end

                                return list
                            end

                            return list
                        end

                        return list
                    end

                    return list
                end

                return list
            end,
            IsVideo = function(arg)
                if type(arg) ~= "string" then
                    return false
                end
                local str = string.lower(arg):gsub("%s+$", "")
                local flag = str:find("%.webm") ~= nil

                if not flag then
                    flag = str:find("%.mp4") ~= nil

                    if not flag then
                        flag = str:find("%.mov") ~= nil

                        if not flag then
                            flag = str:find("%.mkv") ~= nil

                            if not flag then
                                flag = str:find("%.avi") ~= nil
                                if not flag then
                                    return str:find("%[vid%]") ~= nil
                                end
                            end
                        end
                    end
                end

                return flag
            end,
        }
    end

    local v7 = fn10()

    local function fn11()
        local HttpService = game:GetService("HttpService")
        local Players = game:GetService("Players")
        local index = {}
        index.__index = index

        local function jSONEncode(arg)
            return HttpService:JSONEncode(arg)
        end

        local function jSONDecode(result)
            return HttpService:JSONDecode(result)
        end

        local deepCopy

        deepCopy = function(value, arg)
            if type(value) ~= "table" then
                return value
            end
            arg = arg or {}
            if arg[value] then
                return arg[value]
            end
            local tbl = {}
            arg[value] = tbl

            for k, value2 in pairs(value) do
                tbl[k] = deepCopy(value2, arg)
            end

            return tbl
        end

        index.new = function(folderName, localPlayer)
            local obj = setmetatable({}, index)
            obj.FolderName = folderName or "Quantum Onyx Next"
            obj.Settings = {}
            obj.Keys = {}
            obj.Controls = {}
            obj.ActiveProfile = "[Auto]"
            obj.LocalPlayer = localPlayer
            obj._fileName = nil
            return obj
        end

        index.RegisterKey = function(arg, arg2)
            if arg2 then
                arg.Keys[arg2] = true
            end
        end

        index.RegisterControl = function(arg, arg2, arg3)
            if arg2 then
                arg.Keys[arg2] = true
                arg.Controls[arg2] = arg3
            end
        end

        index.GetPlayerName = function(arg)
            local localPlayer = arg.LocalPlayer
            local name

            if localPlayer then
                name = localPlayer.Name
            else
                localPlayer = Players.LocalPlayer
                name = localPlayer and localPlayer.Name
            end

            if not name or name == "" then
                local v8 = tostring
                local userId

                if localPlayer then
                    userId = localPlayer.UserId or "0"
                else
                    userId = "0"
                    name = "User_" .. v8(userId)
                    return name:gsub("[^%w]", "")
                end

                name = "User_" .. v8(userId)
            end

            return name:gsub("[^%w]", "")
        end

        index.GetGameId = function()
            local n5 = 0

            pcall(function()
                n5 = game.GameId
            end)

            if not n5 then
                pcall(function()
                    n5 = game.PlaceId
                end)
            elseif n5 == 0 then
                pcall(function()
                    n5 = game.PlaceId
                end)
            end

            local v8 = tostring
            if n5 then
                return v8(n5)
            end
            return v8(0)
        end

        index.GetFileName = function(arg, arg2)
            local playerName = arg:GetPlayerName()
            local gameId = arg:GetGameId()
            if arg2 and type(arg2) == "string" and arg2 ~= "" then
                return playerName .. "-" .. arg2:gsub("[^%w%s]", ""):gsub("%s+", "_") .. "-" .. gameId .. ".json"
            end

            if not arg._fileName then
                local ok, result = pcall(function()
                    return game.Name
                end)

                local str

                if ok then
                    local v8

                    if type(result) == "string" then
                        v8 = nil

                        if result ~= "" then
                            v8 = result
                        end
                    end

                    if v8 then
                        str = v8:gsub("[^%w%s]", ""):gsub("%s+", "_")

                        if str then
                            if str == "" then
                                str = gameId
                            end
                        else
                            str = gameId
                        end
                    else
                        str = gameId
                        arg._fileName = playerName .. "-" .. str .. "-" .. gameId .. ".json"
                        return arg._fileName
                    end
                else
                    str = gameId
                    arg._fileName = playerName .. "-" .. str .. "-" .. gameId .. ".json"
                    return arg._fileName
                end

                arg._fileName = playerName .. "-" .. str .. "-" .. gameId .. ".json"
            end

            return arg._fileName
        end

        local function fn12(folderName)
            if type(isfolder) ~= "function" then
                return false
            end

            if type(folderName) ~= "string" then
                return false
            end

            if folderName ~= "" then
                local str = ""

                for match in string.gmatch(folderName, "[^/\\]+") do
                    if str == "" then
                        str = match or str .. "/" .. match
                    else
                        str ..= "/" .. match
                    end

                    if isfolder(str) then
                        continue
                    end

                    if type(makefolder) ~= "function" then
                        return false
                    end

                    if pcall(makefolder, str) or isfolder(str) then
                        continue
                    end
                    return false
                end

                return str ~= ""
            end

            return false
        end

        index.ResolveWriter = function()
            if type(getgenv) ~= "function" then
                if type(writefile) ~= "function" then
                    if type(WriteFile) ~= "function" then
                        return nil
                    end
                    return WriteFile
                end
            else
                local genv = getgenv() or nil

                if type(writefile) ~= "function" then
                    if type(genv.writefile) ~= "function" then
                        if type(WriteFile) ~= "function" then
                            return nil
                        end
                        return WriteFile
                    end

                    return genv.writefile
                end
            end

            return writefile
        end

        index.Flush = function(arg)
            if arg._dirty then
                arg:SyncAuto()
                local v8 = arg:ResolveWriter()

                if v8 then
                    local v9

                    local ok, result = pcall(function()
                        v9 = jSONEncode(arg.Settings)
                    end)

                    if ok and type(v9) == "string" then
                        local fileName = arg:GetFileName()
                        local path = arg.FolderName .. "/" .. fileName

                        if not fn12(arg.FolderName) then
                            path = fileName
                        end

                        arg._dirty = false
                        local ok2, result2 = pcall(v8, path, v9)

                        if ok2 then
                            arg.Path = path
                            arg.LastError = nil
                            arg.LastWriteSize = #v9
                            return true
                        end

                        if path ~= fileName then
                            local ok3, result3 = pcall(v8, fileName, v9)

                            if ok3 then
                                path = fileName
                                arg.Path = path
                                arg.LastError = nil
                                arg.LastWriteSize = #v9
                                return true
                            end

                            result2 = result3 or result2
                        end

                        arg._dirty = true
                        arg.LastError = "write failed: " .. tostring(result2)
                        warn("[Save Manager] " .. arg.LastError .. " (path " .. tostring(path) .. ")")
                        return false
                    end

                    arg.LastError = "encode failed: " .. tostring(result or v9)
                    arg._dirty = true
                    warn("[Save Manager] " .. arg.LastError)
                    return false
                end

                arg.LastError = "executor exposes no writefile"
                warn("[Save Manager] " .. arg.LastError .. " - settings cannot be stored at all")
                return false
            end

            return true
        end

        index.ReadBack = function(arg)
            if type(readfile) == "function" then
                local v8 = readfile

                if v8 then
                    local v9 = ipairs
                    local tbl = {}
                    local path = arg.Path or ""
                    local folderName = arg.FolderName
                    local fileName = arg:GetFileName()
                    local v10 = table.pack(arg:GetFileName())
                    tbl[1] = path
                    tbl[2] = folderName .. "/" .. fileName

                    do
                        local values = table.pack(table.unpack(v10, 1, v10.n))
                        table.move(values, 1, values.n, 3, tbl)
                    end

                    local v11, v12, v13 = v9(tbl)

                    for _, value in v11, v12, v13 do
                        if value ~= "" then
                            local ok, result = pcall(v8, value)
                            if ok and type(result) == "string" and #result > 0 then
                                return result, value
                            end
                        end
                    end

                    return nil
                end
            end

            return nil
        end

        index.DebugInfo = function(arg)
            local v8, adoptedFile = arg:ReadBack()

            if not v8 and arg.AdoptedFile then
                local ok, result = pcall(readfile, arg.AdoptedFile)

                if ok and type(result) == "string" then
                    adoptedFile = arg.AdoptedFile
                    v8 = result
                end
            end

            local tbl = {
                Folder = arg.FolderName,
                File = arg:GetFileName(),
                Path = adoptedFile or arg.Path or "not written yet",
                Exists = v8 ~= nil,
            }

            local bytes

            if v8 then
                bytes = #v8
            else
                bytes = 0
            end

            tbl.Bytes = bytes
            tbl.UIScale = arg.Settings and arg.Settings._opt_UIScale
            local dirty

            if arg._dirty then
                dirty = true
            else
                dirty = false
            end

            tbl.Dirty = dirty
            tbl.LastError = arg.LastError
            tbl.Writer = arg:ResolveWriter() ~= nil
            return tbl
        end

        index.Save = function(arg, arg2, arg3)
            if arg2 ~= nil then
                arg.Settings[arg2] = arg3
            end

            arg._dirty = true
            if arg._queued then
                return
            end
            arg._queued = true

            task.delay(0.35, function()
                arg._queued = false
                arg:Flush()
            end)
        end

        index.Remove = function(arg, arg2)
            if arg2 ~= nil then
                arg.Settings[arg2] = nil
                arg._dirty = true
                arg:Save()
                arg:Flush()
                return
            end
        end

        index.ListFiles = function(arg)
            if type(listfiles) ~= "function" then
                return {}
            end

            if type(isfolder) ~= "function" then
                return {}
            end

            if isfolder(arg.FolderName) then
                local ok, result = pcall(listfiles, arg.FolderName)

                if ok then
                    if type(result) ~= "table" then
                        return {}
                    end
                    return result
                end

                return {}
            end

            return {}
        end

        index.AdoptAnyFile = function(arg)
            local playerName = arg:GetPlayerName()
            local n5 = -1
            local v8
            local v9

            for _, item in ipairs(arg:ListFiles()) do
                local match = tostring(item):match("[^/\\]+$") or ""

                if match:sub(-5) == ".json" and match:sub(1, #playerName + 1) == playerName .. "-" then
                    local ok, result = pcall(readfile, item)

                    if ok and type(result) == "string" and #result > 2 then
                        local v10

                        pcall(function()
                            v10 = jSONDecode(result)
                        end)

                        if type(v10) == "table" then
                            local n6

                            if tonumber(v10._opt_UIScale) then
                                n6 = 100
                            else
                                n6 = 0
                            end

                            local n7 = n6 + math.min(#result / 1000, 50)

                            if n5 < n7 then
                                v8 = v10
                                n5 = n7
                                v9 = item
                            end
                        end
                    end
                end
            end

            return v8, v9
        end

        index.Load = function(key)
            key._queued = false
            key._dirty = false
            key.AutoPending = false
            fn12(key.FolderName)
            local str = key.FolderName .. "/" .. key:GetFileName()
            local result
            local v8

            if type(readfile) ~= "function" then
                v8 = nil
            else
                v8 = readfile or nil
            end

            local ok

            if v8 then
                ok, result = pcall(v8, str)

                if not (ok and result) then
                    ok, result = pcall(v8, key:GetFileName())
                end
            end

            local v9

            if ok and result then
                if result then
                    v9 = nil

                    pcall(function()
                        v9 = jSONDecode(result)
                    end)

                    if type(v9) == "table" then
                        key.Settings = v9
                        key._dirty = false
                        key.LoadedFromDisk = true
                        key.AdoptedFile = nil
                        return v9
                    end
                end
            else
                local playerName = key:GetPlayerName()

                local v10, v11, v12 = ipairs({
                    key.FolderName .. "/" .. playerName .. "-" .. key:GetGameId() .. ".json",
                    key.FolderName .. "/" .. playerName .. ".json",
                })

                local exitTo
                local result2

                for _, value in v10, v11, v12 do
                    local ok2
                    ok2, result2 = pcall(readfile, value)
                    if ok2 and result2 then
                        exitTo = 1
                        break
                    end
                end

                if exitTo == 1 then
                    result = result2
                    ok = true
                end

                if ok and result then
                    v9 = nil

                    pcall(function()
                        v9 = jSONDecode(result)
                    end)

                    if type(v9) == "table" then
                        key.Settings = v9
                        key._dirty = false
                        key.LoadedFromDisk = true
                        key.AdoptedFile = nil
                        return v9
                    end
                end
            end

            local settings, adoptedFile = key:AdoptAnyFile()

            if settings and type(settings) == "table" then
                key.Settings = settings
                key._dirty = false
                key.LoadedFromDisk = true
                key.AdoptedFile = adoptedFile
                return settings
            end

            key.LoadedFromDisk = false
            return key.Settings
        end

        index.Get = function(arg, arg2, arg3)
            if arg2 == "_saveSlots" then
                arg:SyncAuto()
            end

            local v8 = arg.Settings[arg2]
            if v8 ~= nil then
                return v8
            end
            return arg3
        end

        index.GetSnapshot = function(arg)
            local tbl = {}

            for k, setting in pairs(arg.Settings) do
                if k:sub(1, 1) ~= "_" and arg.Keys[k] then
                    tbl[k] = deepCopy(setting)
                end
            end

            for k, control in pairs(arg.Controls) do
                if tbl[k] == nil and control.Get then
                    local ok, result = pcall(control.Get)

                    if ok and result ~= nil then
                        tbl[k] = deepCopy(result)
                    end
                end
            end

            return tbl
        end

        index.ApplySnapshot = function(arg, arg2, arg3)
            if type(arg2) ~= "table" then
                return false
            end
            local flag = arg3 ~= false

            for k, value in pairs(arg2) do
                if k:sub(1, 1) ~= "_" then
                    arg.Settings[k] = deepCopy(value)
                    local v8 = arg.Controls[k]

                    if v8 and v8.Set then
                        pcall(v8.Set, deepCopy(value), flag)
                    end
                end
            end

            arg:Save()
            return true
        end

        index.ResetToDefaults = function(arg, arg2)
            local flag = arg2 ~= false

            for _, control in pairs(arg.Controls) do
                if control.Default ~= nil and control.Set then
                    pcall(control.Set, control.Default, flag)
                end
            end

            arg:Save()
        end

        index.ElementSave = function(arg, arg2, arg3)
            if arg.IsAutoSave then
                if arg:IsAutoSave() then
                    arg:Save(arg2, arg3)
                    arg.AutoPending = true
                end
            elseif arg:Get("_opt_AutoSave", true) then
                arg:Save(arg2, arg3)
                arg.AutoPending = true
            end
        end

        index.SyncAuto = function(arg)
            if arg.AutoPending then
                arg.AutoPending = false
                local saveSlots = arg:Get("_saveSlots", {})
                local v8, v9, v10 = ipairs(saveSlots)
                local v11
                local exitTo

                for _, value in v8, v9, v10 do
                    if value.name ~= "[Auto]" then
                        v11 = nil
                    else
                        exitTo = 1
                        break
                    end
                end

                if exitTo == 1 then
                    local v12
                    v11 = v12
                end

                local snapshot = arg:GetSnapshot()

                if v11 then
                    saveSlots[v11].data = snapshot
                    saveSlots[v11].updated = os.date("%Y-%m-%d %H:%M")
                else
                    table.insert(saveSlots, 1, {
                        name = "[Auto]",
                        data = snapshot,
                        created = os.date("%Y-%m-%d %H:%M"),
                        updated = os.date("%Y-%m-%d %H:%M"),
                    })
                end

                arg.Settings._saveSlots = saveSlots
            end
        end

        index.ClearAll = function(arg)
            arg.Settings = {}
            arg._dirty = false
            arg.AutoPending = false

            if fn12(arg.FolderName) then
                pcall(writefile, arg.FolderName .. "/" .. arg:GetFileName(), "{}")
            end
        end

        index.PruneStaleKeys = function(arg)
            if next(arg.Keys) then
                local flag = false

                for k in pairs(arg.Settings) do
                    if k:sub(1, 1) ~= "_" and not arg.Keys[k] then
                        arg.Settings[k] = nil
                        flag = true
                    end
                end

                if flag then
                    arg:Save()
                end
            end
        end

        index.GetSaves = function(arg)
            local saveSlots = arg:Get("_saveSlots", {})
            local list = {}

            for _, saveSlot in ipairs(saveSlots) do
                if type(saveSlot) == "table" and saveSlot.name then
                    local v8, v9, v10 = pairs(saveSlot.data or {})
                    local count = 0

                    for _ in v8, v9, v10 do
                        count += 1
                    end

                    table.insert(list, {
                        Name = saveSlot.name,
                        Date = saveSlot.updated or saveSlot.created or "Unknown",
                        Data = deepCopy(saveSlot.data or {}),
                        Count = count,
                    })
                end
            end

            return list
        end

        index.NextName = function(arg, arg2)
            local tbl = {}
            local v8, v9, v10 = ipairs(arg:Get("_saveSlots", {}))

            for _, value in v8, v9, v10 do
                tbl[value.name] = true
            end

            local n5

            if type(arg2) ~= "string" then
                arg2 = "Save"
                n5 = 1
            elseif arg2 ~= "" then
                if arg2 ~= "Save" then
                    if not tbl[arg2] then
                        return arg2
                    end
                    n5 = 2
                else
                    n5 = 1
                end
            else
                arg2 = "Save"
                n5 = 1
            end

            local str = arg2 == "Save" and "Save 1" or arg2 .. " (2)"

            while tbl[str] do
                n5 += 1

                if arg2 == "Save" then
                    str = "Save " .. n5
                    if str then
                        continue
                    end
                end

                str = arg2 .. " (" .. n5 .. ")"
            end

            return str
        end

        index.CreateSave = function(arg, arg2)
            local saveSlots = arg:Get("_saveSlots", {})

            if type(arg2) ~= "string" then
                arg2 = arg:NextName("Save")
            elseif arg2 == "" then
                arg2 = arg:NextName("Save")
            end

            local v8 = os.date("%Y-%m-%d %H:%M")
            local v9, v10, v11 = ipairs(saveSlots)

            for _, value in v9, v10, v11 do
                if value.name ~= arg2 then
                    continue
                end
                value.data = arg:GetSnapshot()
                value.updated = v8
                arg:Save("_saveSlots", saveSlots)
                return arg2
            end

            table.insert(saveSlots, 1, { name = arg2, data = arg:GetSnapshot(), created = v8, updated = v8 })
            arg:Save("_saveSlots", saveSlots)
            return arg2
        end

        index.LoadSlot = function(arg, activeProfile)
            local v8, v9, v10 = ipairs(arg:Get("_saveSlots", {}))

            for _, value in v8, v9, v10 do
                if value.name ~= activeProfile then
                    continue
                end
                arg.ActiveProfile = activeProfile
                return arg:ApplySnapshot(value.data or {}, true)
            end

            return false
        end

        index.DeleteSlot = function(arg, arg2)
            local saveSlots = arg:Get("_saveSlots", {})
            local list = {}
            local v8, v9, v10 = ipairs(saveSlots)

            for _, value in v8, v9, v10 do
                if value.name ~= arg2 then
                    table.insert(list, value)
                end
            end

            if arg.ActiveProfile == arg2 then
                arg.ActiveProfile = "[Auto]"
            end

            arg:Save("_saveSlots", list)
            return #list ~= #saveSlots
        end

        local str = "QH-Config:"
        local str2 = "QOCFG1:"

        index.ExportSave = function(arg, arg2)
            for _, item in ipairs(arg:Get("_saveSlots", {})) do
                if item.name ~= arg2 then
                    continue
                end
                return str .. '{"name":' .. jSONEncode(arg2) .. ',"data":' .. jSONEncode(item.data or {}) .. "}"
            end

            return nil
        end

        index.ImportSave = function(arg, arg2)
            if type(arg2) ~= "string" then
                return nil, "empty"
            end
            local str3 = arg2:gsub("^%s+", ""):gsub("%s+$", "")
            if str3 == "" then
                return nil, "empty"
            end
            local match = str3:match("^" .. str .. "(.+)$")

            if not match then
                match = str3:match("^" .. str2 .. "(.+)$")
                if not match then
                    return nil, "unrecognised"
                end
            end

            local ok, result = pcall(jSONDecode, match)

            if ok then
                if type(result) ~= "table" then
                    return nil, "invalid"
                end
                local data = result.data or result.d
                if type(data) ~= "table" then
                    return nil, "invalid"
                end
                local data2 = {}
                local v8, v9, v10 = pairs(data)

                for k, value in v8, v9, v10 do
                    if type(k) == "string" and k:sub(1, 1) ~= "_" then
                        data2[k] = value
                    end
                end

                local saveSlots = arg:Get("_saveSlots", {})
                local name = result.name or result.n

                if type(name) ~= "string" or not name then
                    name = ""
                end

                local v11 = utf8.offset(name, 33)

                if v11 then
                    name = name:sub(1, v11 - 1)
                end

                if name ~= "" then
                    if name == "[Auto]" then
                        name = "Imported"
                    end
                else
                    name = "Imported"
                end

                local name2 = arg:NextName(name)
                local v12 = os.date("%Y-%m-%d %H:%M")
                table.insert(saveSlots, 1, { name = name2, data = data2, created = v12, updated = v12 })
                arg:Save("_saveSlots", saveSlots)
                return name2
            end

            return nil, "invalid"
        end

        index.Set = index.ElementSave
        index.set = index.ElementSave
        return index
    end

    local v8 = fn11()

    local function fn12()
        local TextService = game:GetService("TextService")
        local h = v2.h
        local c = v2.C
        local corner = v2.corner
        local stroke = v2.stroke
        local color = Color3.new(1, 1, 1)
        local n5 = 288
        local n6 = 12
        local n7 = 30
        local n8 = 10
        local n9 = 8
        local n10 = 0.3
        local n11 = 0.26
        local n12 = 72
        local textSize = 13

        local tbl = {
            success = { v3.Icons.checkCircle, "Good" },
            warning = { v3.Icons.alert, "Warn" },
            error = { v3.Icons.xCircle, "Bad" },
            info = { v3.Icons.info, "Accent" },
        }

        local index = {}
        index.__index = index

        index.new = function(coreGui, themeColor)
            local obj = setmetatable({}, index)
            obj.CoreGui = coreGui

            obj.ThemeColor = themeColor or function()
                return c(150, 96, 255)
            end

            obj.ActiveMessages = {}
            obj.ActiveById = {}
            obj.Live = {}
            obj.Log = {}
            obj.LogCap = 120
            obj.LogHooks = {}
            obj.Enabled = nil
            return obj
        end

        index.IsEnabled = function(arg)
            if arg.Enabled ~= nil then
                return arg.Enabled
            end
            return true
        end

        index.SetEnabled = function(arg, arg2)
            arg.Enabled = arg2 == true

            for k in pairs(arg.LogHooks) do
                pcall(k, nil)
            end
        end

        index.PushLog = function(arg, arg2, kind, accent, icon, buttons)
            if arg:IsEnabled() then
                local tbl2 = {
                    Title = arg2.Title or "Notification",
                    Description = arg2.Description or "",
                    Kind = kind,
                    Type = string.lower(tostring(arg2.Type or arg2.Kind or "info")),
                    Accent = accent,
                    Icon = icon,
                    At = os.time(),
                    Clock = os.clock(),
                    Buttons = buttons,
                    Read = false,
                }

                table.insert(arg.Log, 1, tbl2)

                while arg.LogCap < #arg.Log do
                    table.remove(arg.Log)
                end

                local v9, v10, v11 = pairs(arg.LogHooks)

                for k in v9, v10, v11 do
                    pcall(k, tbl2)
                end

                return tbl2
            end

            return nil
        end

        index.SubscribeLog = function(arg, arg2)
            if type(arg2) ~= "function" then
                return function() end
            end
            arg.LogHooks[arg2] = true

            return function()
                arg.LogHooks[arg2] = nil
            end
        end

        index.ClearLog = function(arg)
            arg.Log = {}

            for k in pairs(arg.LogHooks) do
                pcall(k, nil)
            end
        end

        index.UnreadCount = function(arg)
            local count = 0

            for _, item in ipairs(arg.Log) do
                if not item.Read then
                    count += 1
                end
            end

            return count
        end

        index.MarkAllRead = function(arg)
            for _, item in ipairs(arg.Log) do
                item.Read = true
            end

            for k in pairs(arg.LogHooks) do
                pcall(k, nil)
            end
        end

        index.Retheme = function(arg)
            for k in pairs(arg.Live) do
                pcall(k)
            end
        end

        index.Init = function(arg)
            if arg.GUI then
                return
            end

            local ScreenGui = h("ScreenGui", {
                Name = v2.RandomName(),
                ZIndexBehavior = Enum.ZIndexBehavior.Global,
                ResetOnSpawn = false,
                IgnoreGuiInset = true,
            }, arg.CoreGui)

            v2.Protect(ScreenGui, arg.CoreGui)

            arg.GUI = h("Frame", {
                Name = "STX_Notification",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -20, 1, -52),
                Position = UDim2.new(1, -10, 0, 10),
                AnchorPoint = Vector2.new(1, 0),
                ZIndex = 999,
                Children = {
                    h("UIListLayout", {
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 0),
                    }),
                },
            }, ScreenGui)
        end

        local function deepCopy(value, text)
            text = value.Buttons
                or value.Button
                or value.Actions
                or value.Options
                or text and (text.Buttons or text.Actions)
            local list = {}

            if type(text) ~= "string" then
                if type(text) ~= "table" then
                    return list
                end

                if text.Text or text.Name or text.Title then
                    table.insert(list, {
                        Text = text.Text or text.Name or text.Title or "Okay",
                        Callback = text.Callback or text.OnClick or text.Function,
                        Primary = text.Primary or text.IsPrimary,
                    })

                    return list
                end

                if not (#text > 0) then
                    for k, value2 in pairs(text) do
                        local insert = table.insert
                        local tbl2 = { Text = tostring(k) }
                        local callback

                        if type(value2) == "function" then
                            callback = value2
                                or type(value2) == "table"
                                    and (value2.Callback or value2.OnClick or value2.Function)
                        else
                            callback = type(value2) == "table"
                                and (value2.Callback or value2.OnClick or value2.Function)
                        end

                        tbl2.Callback = callback
                        tbl2.Primary = type(value2) == "table" and (value2.Primary or value2.IsPrimary)
                        insert(list, tbl2)
                    end

                    return list
                end

                for _, item in ipairs(text) do
                    if type(item) ~= "string" then
                        if type(item) == "table" then
                            table.insert(list, {
                                Text = item.Text or item.Name or item.Title or "Button",
                                Callback = item.Callback or item.OnClick or item.Function,
                                Primary = item.Primary or item.IsPrimary,
                            })
                        end
                    else
                        table.insert(list, { Text = item })
                    end
                end

                return list
            end

            table.insert(list, { Text = text, Callback = value.Callback })
            return list
        end

        local tbl2 = { okay = true, ok = true, yes = true, confirm = true, accept = true, apply = true }

        local function fn13(icon, bell)
            if type(icon) ~= "string" then
                return bell
            end

            if icon ~= "" then
                if v3.Icons[icon] then
                    return v3.Icons[icon]
                end

                if icon:find("^rbxassetid://") then
                    return icon
                end

                if icon:find("^rbxasset://") then
                    return icon
                end

                if icon:find("^%d+$") then
                    return "rbxassetid://" .. icon
                end
                return bell
            end

            return bell
        end

        index.Notify = function(arg, arg2, arg3)
            if not arg.GUI then
                arg:Init()
            end

            local tbl3 = arg2 or {}
            arg3 = arg3 or {}
            local title = tbl3.Title or "Notification"
            local description = tbl3.Description or ""
            local time = arg3.Time or 3

            if tbl3.Id then
                local v9 = arg.ActiveById[tbl3.Id]

                if v9 and v9.Host and v9.Host.Parent and not v9.isDismissed then
                    if v9.TitleLabel and v9.TitleLabel.Parent then
                        v9.TitleLabel.Text = title
                    end

                    if v9.DescLabel and v9.DescLabel.Parent then
                        v9.DescLabel.Text = description
                    end

                    if v9.ResetTimer then
                        v9.ResetTimer(time)
                        return v9
                    end
                    return v9
                end
            end

            local str = title .. "||" .. description
            if arg.ActiveMessages[str] then
                return
            end
            arg.ActiveMessages[str] = true
            local copy = deepCopy(tbl3, arg3)
            local flag = #copy > 0
            local themeColor = arg.ThemeColor
            local v9 = tbl[string.lower(tostring(tbl3.Type or tbl3.Kind or ""))]
            local Accent

            if v9 then
                Accent = themeColor(v9[2]) or themeColor("Accent")
            else
                Accent = themeColor("Accent")
            end

            local icon = tbl3.Icon
            local bell

            if v9 then
                bell = v9[1] or v3.Icons.bell
            else
                bell = v3.Icons.bell
            end

            local v10 = fn13(icon, bell)
            local v11 = arg
            local pushLog = arg.PushLog
            local type_

            if v9 then
                type_ = tbl3.Type or tbl3.Kind or "info"
            else
                type_ = "info"
            end

            pushLog(v11, tbl3, type_, Accent, v10, copy)
            local gotham = Enum.Font.Gotham
            local n13 = 0

            if description ~= "" then
                n13 = math.max(TextService:GetTextSize(description, 13, gotham, Vector2.new(224, 10000)).Y, 14)
            end

            local n14 = n6 + math.max(30, 18 + n13) + (flag and n8 + 28 or 0) + n8 + 3 + n6

            local Frame = h("Frame", {
                Name = "Toast",
                AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromOffset(288, 0),
                ZIndex = 1000,
            }, arg.GUI)

            local v12 = stroke(Accent, 0.55, 1)
            local tbl4 = {}
            local n15, Frame2, v13, tbl5, children, tbl6

            repeat
                tbl4.Name = "Card"
                tbl4.BackgroundColor3 = color
                tbl4.BorderSizePixel = 0
                tbl4.ClipsDescendants = true
                n15 = -n9
                tbl4.Size = UDim2.new(1, 0, 1, n15)
                tbl4.ZIndex = 1001
                tbl4.Children = { corner(12), v12 }
                Frame2 = h("Frame", tbl4, Frame)
                v13 = v3.tone(Frame2, Accent, Accent, 0)

                tbl5 = {
                    Name = "Body",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ZIndex = 1002,
                }

                children = {}
                tbl6 = { SortOrder = Enum.SortOrder.LayoutOrder }
                tbl4 = UDim.new
            until n15 ~= n9

            tbl6.Padding = tbl4(0, 10)
            local UIListLayout = h("UIListLayout", tbl6)
            local v14 = table.pack(v2.padding(12, 12, 12, 12))
            children[1] = UIListLayout

            do
                local values = table.pack(table.unpack(v14, 1, v14.n))
                table.move(values, 1, values.n, 2, children)
            end

            tbl5.Children = children
            local Frame3 = h("Frame", tbl5, Frame2)

            local Frame4 = h("Frame", {
                Name = "Head",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 30),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 1,
                ZIndex = 1002,
            }, Frame3)

            local Frame5 = h("Frame", {
                Name = "IconTile",
                BackgroundColor3 = color,
                BorderSizePixel = 0,
                Size = UDim2.fromOffset(30, 30),
                ZIndex = 1003,
                Children = { corner(8) },
            }, Frame4)

            local v15 = v3.tone(Frame5, Accent, Accent, 45)

            local guiObject = v3.icon(Frame5, v10, 16, Color3.new(1, 1, 1), {
                Name = "Icon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                ZIndex = 1004,
            })

            local Frame6 = h("Frame", {
                Name = "TextColumn",
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(n7 + n8, 0),
                Size = UDim2.new(1, -(n7 + n8), 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                ZIndex = 1003,
                Children = { h("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }) },
            }, Frame4)

            local Frame7 = h("Frame", {
                Name = "TitleRow",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 16),
                LayoutOrder = 1,
                ZIndex = 1003,
            }, Frame6)

            local guiObject2 = v2.label(title, {
                Size = UDim2.new(1, -44, 1, 0),
                Font = Enum.Font.GothamBold,
                TextSize = 14,
                Color = themeColor("Text"),
                Truncate = true,
                TextTransparency = 1,
                ZIndex = 1004,
                Parent = Frame7,
            })

            local guiObject3 = v2.label("(" .. math.ceil(time) .. "s)", {
                Anchor = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 0),
                Size = UDim2.new(0, 40, 1, 0),
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                Color = themeColor("Mute"),
                Align = Enum.TextXAlignment.Right,
                TextTransparency = 1,
                ZIndex = 1004,
                Parent = Frame7,
            })

            local guiObject4 = v2.label(description, {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Font = gotham,
                TextSize = textSize,
                Color = themeColor("SubText"),
                Wrapped = true,
                VAlign = Enum.TextYAlignment.Top,
                TextTransparency = 1,
                Visible = description ~= "",
                LayoutOrder = 2,
                ZIndex = 1004,
                Parent = Frame6,
            })

            local list = {}

            if flag then
                local Frame8 = h("Frame", {
                    Name = "ButtonRow",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 28),
                    LayoutOrder = 2,
                    ZIndex = 1003,
                    Children = {
                        h("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 8),
                        }),
                    },
                }, Frame3)

                local n16 = #copy
                local udim2 = UDim2.new(1 / n16, -math.floor(8 * (n16 - 1) / n16), 1, 0)
                local v16, v17, v18 = ipairs(copy)

                for k, data in v16, v17, v18 do
                    local text = data.Text or "Button"
                    local primary = data.Primary

                    if primary == nil then
                        primary = n16 == 1 or tbl2[string.lower(text)] == true
                    end

                    local Tile = themeColor("Tile")

                    local Frame9 = h("Frame", {
                        Name = "Slot_" .. k,
                        BackgroundTransparency = 1,
                        Size = udim2,
                        LayoutOrder = k,
                        ZIndex = 1003,
                    }, Frame8)

                    local Frame10
                    local faceTone

                    if primary then
                        Frame10 = h("Frame", {
                            Name = "Fill",
                            BackgroundColor3 = color,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            ZIndex = 1003,
                            Children = { corner(8) },
                        }, Frame9)

                        faceTone = v3.tone(Frame10, Accent, Accent, 90)
                    end

                    local guiObject5 = {
                        Name = "Button_" .. k,
                        BackgroundColor3 = Tile,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        LayoutOrder = k,
                        ZIndex = 1004,
                        AutoButtonColor = false,
                        Font = Enum.Font.GothamBold,
                        Text = text,
                        TextSize = 13,
                    }

                    local color2

                    if primary then
                        color2 = Color3.new(1, 1, 1)
                    else
                        color2 = themeColor("SubText")
                    end

                    guiObject5.TextColor3 = color2
                    guiObject5.TextTransparency = 1
                    guiObject5.Children = { corner(8) }

                    table.insert(list, {
                        Instance = h("TextButton", guiObject5, Frame9),
                        Data = data,
                        Primary = primary,
                        Fill = Tile,
                        Face = Frame10,
                        FaceTone = faceTone,
                    })
                end
            end

            local Frame8 = h("Frame", {
                Name = "ProgressBarBackground",
                BackgroundColor3 = themeColor("Track"),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 3),
                LayoutOrder = 3,
                ZIndex = 1003,
                Children = { corner(0, 1) },
            }, Frame3)

            local Frame9 = h("Frame", {
                Name = "ProgressBarFill",
                BackgroundColor3 = color,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 1004,
                Children = { corner(0, 1) },
            }, Frame8)

            local v16 = v3.tone(Frame9, Accent, Accent, 0)

            local function fn14()
                local Accent2

                if v9 then
                    Accent2 = themeColor(v9[2]) or themeColor("Accent")
                else
                    Accent2 = themeColor("Accent")
                end

                local v17 = v.mix(themeColor("Body"), Color3.new(0, 0, 0), 0.4)
                local OnAccent

                if Accent2 ~= themeColor("Accent") then
                    OnAccent = v.onColor(Accent2, v17)
                else
                    OnAccent = themeColor("OnAccent") or v.onColor(Accent2, v17)
                end

                local v18 = v.mix(Accent2, Color3.new(1, 1, 1), 0.2)
                local v19 = v.mix(Accent2, Color3.new(0, 0, 0), 0.3)
                v13.Color = ColorSequence.new(v.mix(themeColor("Card"), Accent2, 0.34), themeColor("Body"))
                v12.Color = Accent2
                v15.Color = ColorSequence.new(v18, v19)
                guiObject.ImageColor3 = OnAccent
                v16.Color = ColorSequence.new(v19, v18)
                Frame8.BackgroundColor3 = themeColor("Track")
                guiObject2.TextColor3 = themeColor("Text")
                guiObject3.TextColor3 = themeColor("Mute")
                guiObject4.TextColor3 = themeColor("SubText")
                local v20, v21, v22 = ipairs(list)

                for _, value in v20, v21, v22 do
                    if value.FaceTone then
                        value.FaceTone.Color = ColorSequence.new(v18, v19)
                        value.Instance.TextColor3 = OnAccent
                    else
                        value.Instance.TextColor3 = themeColor("SubText")
                        value.Fill = themeColor("Tile")
                        value.Instance.BackgroundColor3 = value.Fill
                    end
                end
            end

            fn14()
            arg.Live[fn14] = true
            local n16 = 1

            local function fn15(textTransparency)
                n16 = textTransparency
                guiObject2.TextTransparency = textTransparency
                guiObject3.TextTransparency = textTransparency
                guiObject4.TextTransparency = textTransparency
                Frame8.BackgroundTransparency = math.clamp(0.55 + textTransparency * 0.45, 0, 1)
                Frame9.BackgroundTransparency = textTransparency

                for _, item in ipairs(list) do
                    if item.Face then
                        item.Face.BackgroundTransparency = textTransparency
                    else
                        item.Instance.BackgroundTransparency = math.clamp(0.1 + textTransparency * 0.9, 0, 1)
                    end

                    item.Instance.TextTransparency = textTransparency
                end
            end

            local obj = setmetatable({}, {
                __index = function(arg4, arg5)
                    if arg5 ~= "v" then
                        return nil
                    end
                    return n16
                end,
                __newindex = function(arg4, arg5, arg6)
                    if arg5 ~= "v" then
                        return
                    end
                    fn15(arg6)
                end,
            })

            fn15(1)
            local flag2 = false
            local flag3 = false
            local v17

            local function fn16()
                local y = Frame.AbsoluteSize.Y
                local scale

                if arg.GUI.Parent then
                    local uiScale = arg.GUI.Parent:FindFirstChildOfClass("UIScale")

                    if uiScale and uiScale.Scale > 0 then
                        scale = uiScale.Scale or 1
                    else
                        scale = 1
                    end
                else
                    scale = 1
                end

                if not (y > 0) then
                    return n14
                end
                return math.max(y / scale - n9, 1)
            end

            local function fn17()
                if flag2 then
                    return
                end

                if not flag3 then
                    return
                end

                if not Frame.Parent then
                    return
                end
                local y = Frame3.AbsoluteSize.Y
                if y <= 0 then
                    return
                end
                local scale

                if arg.GUI.Parent then
                    local uiScale = arg.GUI.Parent:FindFirstChildOfClass("UIScale")

                    if uiScale and uiScale.Scale > 0 then
                        scale = uiScale.Scale or 1
                    else
                        scale = 1
                    end
                else
                    scale = 1
                end

                local n17 = y / scale
                if not (math.abs(n17 - n14) > 0.75) then
                    return
                end
                n14 = n17
                motor.Tween(Frame, { Size = UDim2.fromOffset(288, n17 + n9) }, 0.2, "Quad.Out")
            end

            local function fn18()
                if flag2 then
                    return
                end
                flag2 = true

                if v17 then
                    v17.isDismissed = true
                end

                motor.CancelAll(Frame9)
                motor.CancelAll(Frame)
                motor.CancelAll(Frame2)
                local v18 = fn16()
                Frame.Size = UDim2.fromOffset(288, v18 + n9)
                Frame2.Size = UDim2.fromOffset(288, v18)
                Frame2.Position = UDim2.new(0, 0, 0, 0)
                motor.Tween(Frame2, { Position = UDim2.fromOffset(n5 + n12, 0) }, 0.3, "Quad.In")
                task.wait(n10 * 0.75)
                motor.Tween(Frame, { Size = UDim2.fromOffset(288, 0) }, 0.26, "Quint.InOut")
                task.wait(n11 + 0.03)

                if Frame and Frame.Parent then
                    Frame:Destroy()
                end

                arg.ActiveMessages[str] = nil
                arg.Live[fn14] = nil

                if tbl3.Id then
                    arg.ActiveById[tbl3.Id] = nil
                end
            end

            local v18, v19, v20 = ipairs(list)

            for _, value in v18, v19, v20 do
                local data = value.Data

                value.Instance.Activated:Connect(function()
                    if flag2 then
                        return
                    end

                    if type(data.Callback) == "function" then
                        task.spawn(function()
                            local ok, result = pcall(data.Callback)
                            if ok then
                                return
                            end
                            warn("[Notification Callback Error]: " .. tostring(result))
                        end)
                    end

                    task.spawn(fn18)
                end)
            end

            local v21 = time

            local function fn19(arg4)
                motor.CancelAll(Frame9)
                Frame9.Size = UDim2.new(1, 0, 1, 0)
                motor.Tween(Frame9, { Size = UDim2.new(0, 0, 1, 0) }, math.max(arg4, 0.05), "Linear")
            end

            Frame2.Position = UDim2.new(0, 24, 0, 0)
            motor.Tween(Frame2, { Position = UDim2.new(0, 0, 0, 0) }, 0.32, "Quint.Out")
            motor.Tween(Frame, { Size = UDim2.fromOffset(288, n14 + n9) }, 0.32, "Quint.Out")

            task.delay(0.04, function()
                if flag2 then
                    return
                end
                flag3 = true
                motor.Tween(obj, { v = 0 }, 0.26, "Sine.Out")
                fn19(time)
            end)

            task.delay(0.6, fn17)
            task.delay(1.4, fn17)

            task.spawn(function()
                while v21 > 0 and not flag2 do
                    if guiObject3 and guiObject3.Parent then
                        guiObject3.Text = "(" .. math.ceil(v21) .. "s)"
                    end

                    task.wait(1)
                    v21 -= 1
                end

                if flag2 then
                    return
                end
                fn18()
            end)

            local tbl7 = {
                Host = Frame,
                TitleLabel = guiObject2,
                DescLabel = guiObject4,
                CooldownLabel = guiObject3,
                ResetTimer = function(arg4)
                    v21 = arg4 or time

                    if guiObject3 and guiObject3.Parent then
                        guiObject3.Text = "(" .. math.ceil(v21) .. "s)"
                    end

                    if flag3 and not flag2 then
                        fn19(v21)
                    end

                    task.delay(0.05, fn17)
                end,
                Dismiss = function()
                    task.spawn(fn18)
                end,
                isDismissed = false,
            }

            v17 = tbl7
            if tbl3.Id then
                arg.ActiveById[tbl3.Id] = tbl7
                return tbl7
            end
            return tbl7
        end

        return index
    end

    local v9 = fn12()
    local Players = game:GetService("Players")
    local UserInputService = game:GetService("UserInputService")
    local HttpService = game:GetService("HttpService")
    local RunService = game:GetService("RunService")
    local TextService = game:GetService("TextService")
    local hui

    if gethui then
        hui = gethui() or game:GetService("CoreGui")
    else
        hui = game:GetService("CoreGui")
    end

    local h = v2.h
    local c = v2.C
    local corner = v2.corner
    local stroke = v2.stroke
    local obj

    obj = setmetatable({}, {
        __index = function()
            return function()
                return obj
            end
        end,
    })

    local function fn13(arg, key)
        local ok, result = pcall(function()
            return arg[key]
        end)

        if ok and result then
            return result
        end
        return nil
    end

    local function fn14(arg)
        if typeof(arg) ~= "EnumItem" then
            if type(arg) ~= "string" then
                return nil
            end
            local v10 = fn13(Enum.KeyCode, arg)
            if v10 then
                return v10
            end
            return (fn13(Enum.UserInputType, arg))
        end

        return arg
    end

    local function fn15(arg)
        if arg ~= nil then
            if type(arg) ~= "function" then
                if type(arg) ~= "table" or type(arg.fn) ~= "function" then
                    return not not arg
                end
                local ok, result = pcall(arg.fn)
                if ok then
                    return result
                end
                return ok
            end

            local ok, result = pcall(arg)
            if ok then
                return result
            end
            return ok
        end

        return true
    end

    local tbl = {
        ["cat-quantum"] = "rbxassetid://82115431450716",
        ["home-quantum"] = "rbxassetid://130439434919073",
        ["swords-quantum"] = "rbxassetid://88173691221304",
        ["rabbit-quantum"] = "rbxassetid://138575837887336",
        ["ship-quantum"] = "rbxassetid://115481449706054",
        ["visual-quantum"] = "rbxassetid://102173201308116",
        ["info-quantum"] = "rbxassetid://88050097561287",
        ["misc-quantum"] = "rbxassetid://137985950260873",
        ["cart-quantum"] = "rbxassetid://137995400175306",
        ["cherry-quantum"] = "rbxassetid://122029349593217",
        ["map-quantum"] = "rbxassetid://125480398387209",
        ["raid-quantum"] = "rbxassetid://104575804564229",
        ["user-quantum"] = "rbxassetid://83474083071373",
        ["settings-quantum"] = "rbxassetid://81151604784579",
        ["bio-quantum"] = "rbxassetid://132316362727024",
        ["craft-quantum"] = "rbxassetid://118197342073112",
    }

    local tbl2 = {}
    local tbl3 = {}
    local url2 = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/Util/LibraryModule/icons.json"
    local flag = false
    local flag2 = false

    local tbl4 = {
        AddUnique = function(arg, arg2, arg3, arg4)
            if type(arg4) == "function" and not arg3[arg4] then
                arg3[arg4] = true
                arg2[#arg2 + 1] = arg4
            end
        end,
    }

    local function fn16()
        local v10

        pcall(function()
            local genv

            if getgenv then
                genv = getgenv() or nil
            else
                genv = nil
                v10 = genv
                return
            end

            v10 = genv
        end)

        local tbl5 = {}
        local tbl6 = {}
        tbl4:AddUnique(tbl5, tbl6, syn and syn.request)
        tbl4:AddUnique(tbl5, tbl6, http_request)
        tbl4:AddUnique(tbl5, tbl6, type(http) == "table" and http.request)
        tbl4:AddUnique(tbl5, tbl6, request)
        tbl4:AddUnique(tbl5, tbl6, httprequest)
        tbl4:AddUnique(tbl5, tbl6, v10 and v10.request)
        tbl4:AddUnique(tbl5, tbl6, v10 and v10.http_request)
        tbl4:AddUnique(tbl5, tbl6, v10 and v10.httprequest)
        local v11, v12, v13 = ipairs(tbl5)

        for _, value in v11, v12, v13 do
            local ok, result = pcall(value, { Url = url2, Method = "GET", Headers = { Accept = "application/json" } })

            if ok then
                if type(result) ~= "string" or result == "" then
                    if type(result) ~= "table" then
                        continue
                    end
                    local num = tonumber(result.StatusCode or result.Status or result.status_code)
                    local body = result.Body or result.body
                    local flag3 = not num

                    if num then
                        flag3 = num >= 200
                        if not flag3 then
                            continue
                        end

                        if not (num < 300) then
                            continue
                        end
                    elseif not flag3 then
                        continue
                    end

                    if type(body) ~= "string" or body == "" then
                        continue
                    end
                    return body
                end

                return result
            end
        end

        local function httpGet()
            return game:HttpGet(
                "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/Util/LibraryModule/icons.json"
            )
        end

        local function getAsync()
            return HttpService:GetAsync(
                "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/Util/LibraryModule/icons.json"
            )
        end

        local function fn17()
            local v14 =
                HttpService:RequestAsync({ Url = url2, Method = "GET", Headers = { Accept = "application/json" } })

            if type(v14) == "table" and v14.Success then
                local body = v14.Body
                if body then
                    return body
                end
            end

            return nil
        end

        local v14, v15, v16 = ipairs({ httpGet, getAsync, fn17 })

        for _, value in v14, v15, v16 do
            local ok, result = pcall(value)
            if ok and type(result) == "string" and result ~= "" then
                return result
            end
        end

        return nil
    end

    local function fn17()
        if flag then
            return
        end

        if flag2 then
            return
        end
        flag2 = true

        task.spawn(function()
            local v10 = fn16()

            local ok, result = pcall(function()
                return HttpService:JSONDecode(v10 or "")
            end)

            if ok and type(result) == "table" then
                result = result.icons or result or nil
            else
                result = nil
            end

            if type(result) == "table" then
                local v11, v12, v13 = pairs(result)
                local flag3 = false

                for k, value in v11, v12, v13 do
                    local v14

                    if type(k) == "string" then
                        v14 = string.lower(k) or nil
                    else
                        v14 = nil
                    end

                    local str

                    if type(value) == "number" then
                        str = "rbxassetid://" .. tostring(value) or value
                    else
                        str = value
                    end

                    if v14 and type(str) == "string" and str:match("^rbxassetid://%d+$") then
                        tbl2[v14] = str
                        flag3 = true
                    end
                end

                if flag3 then
                    flag = true
                    local v14, v15, v16 = ipairs(tbl3)

                    for _, guiObject in v14, v15, v16 do
                        local image = guiObject.Image
                        local image2 = tbl2[guiObject.Name]

                        if image2 and image and image.Parent then
                            image.Image = image2
                        end
                    end

                    table.clear(tbl3)
                end
            end

            flag2 = false
        end)
    end

    local themes = v.Themes
    local purple = themes.Crimson

    local obj2 = setmetatable({}, {
        __index = function(arg, key)
            return purple[key]
        end,
    })

    local function fn18(themeName)
        if themes[themeName] then
            purple = themes[themeName]
        end
    end

    local tbl5 = {
        Languages = {
            English = "en",
            Filipino = "fil",
            Indonesian = "id",
            Spanish = "es",
            French = "fr",
            German = "de",
            Japanese = "ja",
            Korean = "ko",
            Vietnamese = "vi",
            Thai = "th",
            Russian = "ru",
            Portuguese = "pt",
            Turkish = "tr",
            Hindi = "hi",
            ["Chinese Simplified"] = "zh-cn",
            ["Chinese Traditional"] = "zh-tw",
            Arabic = "ar",
            Italian = "it",
            Polish = "pl",
            Dutch = "nl",
            Ukrainian = "uk",
            Malay = "ms",
            Bengali = "bn",
            Urdu = "ur",
            Persian = "fa",
            Romanian = "ro",
            Czech = "cs",
            Greek = "el",
            Swedish = "sv",
            Hungarian = "hu",
            Danish = "da",
            Finnish = "fi",
            Norwegian = "no",
            Hebrew = "he",
            Slovak = "sk",
            Bulgarian = "bg",
            Croatian = "hr",
            Serbian = "sr",
            Lithuanian = "lt",
            Latvian = "lv",
            Slovenian = "sl",
        },
        RegisteredElements = setmetatable({}, { __mode = "k" }),
        ObservedElements = setmetatable({}, { __mode = "k" }),
        Cache = {},
        Current = "en",
        Waiting = {},
        Queued = {},
        Working = false,
    }

    local str = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=%s&dt=t&q=%s"
    local n5 = 12
    local n6 = 900
    local n7 = 2
    local n8 = 6

    local function fn19(original)
        local tbl6 = {}
        local tbl7 = {}
        local n9 = 1

        while n9 <= #original do
            local pos, v10 = original:find("%d+", n9)

            if pos then
                while true do
                    if original:sub(v10 + 1, v10 + 1):match("[,%.]") then
                        if original:sub(v10 + 2, v10 + 2):match("%d") then
                            local pos2
                            pos2, v10 = original:find("%d+", v10 + 2)
                            continue
                        end

                        break
                    end

                    break
                end

                tbl7[#tbl7 + 1] = original:sub(n9, pos - 1)
                tbl6[#tbl6 + 1] = original:sub(pos, v10)
                tbl7[#tbl7 + 1] = "QONXNUM" .. #tbl6 - 1 .. "XQ"
                n9 = v10 + 1
            else
                tbl7[#tbl7 + 1] = original:sub(n9)
                break
            end
        end

        return table.concat(tbl7), tbl6
    end

    local function fn20(arg)
        local count = 0

        for match in arg:gmatch("QONXNUM%d+XQ") do
            count += 1
        end

        return count
    end

    local function fn21(arg, values)
        local count = 0

        local str2 = arg:gsub("QONXNUM(%d+)XQ", function(qonxnumDXq)
            local value = values[tonumber(qonxnumDXq) + 1]
            if value then
                count += 1
                return value
            end
            return value
        end)

        if count ~= #values then
            return nil
        end
        return str2
    end

    local function fn22(arg, arg2)
        return arg .. ":" .. arg2
    end

    local function fn23(arg, arg2, arg3)
        if type(arg3) ~= "string" or arg3 == "" or fn20(arg3) ~= fn20(arg2) then
            tbl5.Cache[fn22(arg, arg2)] = nil
            return false
        end
        tbl5.Cache[fn22(arg, arg2)] = arg3
        return true
    end

    local fn24

    local function fn25(template)
        local v10 = tbl5
        if v10.Queued[template] then
            return
        end

        if template:find("%a%a") and not template:match("^%s*QONXNUM%d+XQ%s*[mM][sS]%s*$") then
            v10.Queued[template] = true
            v10.Waiting[#v10.Waiting + 1] = template
            fn24()
            return
        end

        v10.Cache[fn22(v10.Current, template)] = false
    end

    local function fn26(arg, arg2)
        local v10 = tbl5
        local text = arg.Text

        if text ~= arg2.shown and text ~= arg2.original then
            if text == "" then
                arg2.original = text
                arg2.shown = text
                arg2.template = nil
                return
            end

            if text:find("<%a[^>]*>") then
                arg2.original = text
                arg2.shown = text
                arg2.template = nil
                return
            end

            arg2.original = text
            arg2.template = nil
        end

        local original = arg2.original

        if original ~= "" then
            if original:find("<%a[^>]*>") then
                arg2.shown = original
                return
            end
            local original2

            if v10.Current ~= "en" then
                if not arg2.template then
                    local template, values = fn19(original)
                    arg2.template = template
                    arg2.values = values
                end

                local v11 = v10.Cache[fn22(v10.Current, arg2.template)]

                if v11 then
                    original2 = fn21(v11, arg2.values) or arg2.original
                else
                    if v11 == nil then
                        fn25(arg2.template)
                    end

                    original2 = original
                end
            else
                original2 = original
            end

            arg2.shown = original2

            if original2 ~= text then
                arg2.writing = true

                pcall(function()
                    arg.Text = original2
                end)

                arg2.writing = false
                return
            end

            return
        end

        arg2.shown = original
    end

    local function tRegister(arg, arg2)
        if not arg then
            return
        end

        if type(arg2) ~= "string" then
            tbl5.RegisteredElements[arg] = nil
            return
        end

        if arg2 ~= "" then
            if arg2:find("<%a[^>]*>") then
                tbl5.RegisteredElements[arg] = nil
                return
            end
            local tbl6 = { original = arg2, shown = arg2 }
            tbl5.RegisteredElements[arg] = tbl6

            if not tbl5.ObservedElements[arg] then
                tbl5.ObservedElements[arg] = true

                arg:GetPropertyChangedSignal("Text"):Connect(function()
                    local v10 = tbl5.RegisteredElements[arg]

                    if v10 and not v10.writing then
                        fn26(arg, v10)
                    end
                end)
            end

            if tbl5.Current ~= "en" then
                fn26(arg, tbl6)
                return
            end
            return
        end

        tbl5.RegisteredElements[arg] = nil
    end

    local function tLabel(arg, arg2)
        local v10 = v2.label(arg, arg2)
        tRegister(v10, arg)
        return v10
    end

    local function tSet(arg, text)
        local v10 = tbl5.RegisteredElements[arg]

        if v10 then
            if v10.original == text then
                return
            end
            v10.writing = true
        end

        arg.Text = text

        if v10 then
            v10.writing = false
        end

        tRegister(arg, text)
    end

    local function fn27(copy)
        local tbl6 = {}

        for match in (copy .. "\n"):gmatch("(.-)\n") do
            tbl6[#tbl6 + 1] = match
        end

        return tbl6
    end

    local function fn28(arg)
        if type(arg) ~= "string" then
            return nil
        end

        if arg ~= "" then
            local ok, result = pcall(function()
                return HttpService:JSONDecode(arg)
            end)

            if ok then
                if type(result) ~= "table" then
                    return nil
                end

                if type(result[1]) ~= "table" then
                    return nil
                end
                local tbl6 = {}

                for _, item in ipairs(result[1]) do
                    if type(item) == "table" and type(item[1]) == "string" then
                        tbl6[#tbl6 + 1] = item[1]
                    end
                end

                local str2 = table.concat(tbl6)
                if str2 ~= "" and str2 then
                    return str2
                end
                return nil
            end

            return nil
        end

        return nil
    end

    local function deepCopy(value, arg)
        local genv

        if getgenv then
            genv = getgenv() or nil
        else
            genv = nil
        end

        local tbl6 = {}
        local tbl7 = {}
        local request_

        if syn then
            request_ = syn.request

            if not request_ then
                request_ = http_request

                if not request_ then
                    if type(http) ~= "table" then
                        request_ = request or httprequest
                    else
                        request_ = http.request or request or httprequest
                    end
                end
            end
        else
            request_ = http_request

            if not request_ then
                if type(http) ~= "table" then
                    request_ = request or httprequest
                else
                    request_ = http.request or request or httprequest
                end
            end
        end

        tbl4:AddUnique(tbl6, tbl7, request_)
        tbl4:AddUnique(tbl6, tbl7, genv and genv.request)
        tbl4:AddUnique(tbl6, tbl7, genv and genv.http_request)
        tbl4:AddUnique(tbl6, tbl7, genv and genv.httprequest)

        local function fn29(url)
            local tbl8 = {}

            for _, item in ipairs(tbl6) do
                local v10 = item
                local url3 = url

                tbl8[#tbl8 + 1] = function()
                    local v11 = v10({ Url = url3, Method = "GET", Headers = { Accept = "application/json" } })

                    if type(v11) ~= "string" then
                        if type(v11) ~= "table" then
                            return nil
                        end
                        local num = tonumber(v11.StatusCode or v11.Status or v11.status_code)

                        if num then
                            if num < 200 then
                                return nil
                            end

                            if num >= 300 then
                                return nil
                            end
                        end

                        local body = v11.Body
                        if body then
                            return body
                        end
                        return v11.body
                    end

                    return v11
                end
            end

            tbl8[#tbl8 + 1] = function()
                return game:HttpGet(url)
            end

            tbl8[#tbl8 + 1] = function()
                return HttpService:GetAsync(url)
            end

            tbl8[#tbl8 + 1] = function()
                local v10 =
                    HttpService:RequestAsync({ Url = url, Method = "GET", Headers = { Accept = "application/json" } })
                if type(v10) ~= "table" or not v10.Success then
                    return nil
                end
                return v10.Body
            end

            for _, item in ipairs(tbl8) do
                local ok, result = pcall(item)
                if ok and type(result) == "string" and result ~= "" then
                    return result
                end
            end

            return nil
        end

        local v10 = HttpService:UrlEncode(table.concat(arg, "\n"))

        local v11, v12, v13 = ipairs({
            string.format(
                "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=%s&dt=t&q=%s",
                value,
                v10
            ),
            string.format(
                "https://translate.google.com/translate_a/single?client=gtx&sl=auto&tl=%s&dt=t&q=%s",
                value,
                v10
            ),
        })

        for _, value2 in v11, v12, v13 do
            local v14 = fn29(value2)
            local v15 = fn28(v14)
            if v15 then
                return v15
            end
        end

        local v14 = ({ fil = "tl", ["zh-cn"] = "zh-CN", ["zh-tw"] = "zh-TW" })[value] or value
        local tbl8 = {}
        local v15, v16, v17 = ipairs(arg)

        for k, value2 in v15, v16, v17 do
            local v18 = fn29(
                "https://api.mymemory.translated.net/get?q="
                    .. HttpService:UrlEncode(value2)
                    .. "&langpair=en%7C"
                    .. HttpService:UrlEncode(v14)
            )

            local ok, result = pcall(function()
                local v19 = HttpService
                local jsonDecode = HttpService.JSONDecode
                local v20 = v18
                if v18 then
                    return jsonDecode(v19, v20)
                end
                return jsonDecode(v19, "")
            end)

            ok = ok and result and result.responseData and result.responseData.translatedText
            if type(ok) ~= "string" then
                return nil
            end

            if ok ~= "" then
                tbl8[k] = ok:gsub("&quot;", '"')
                    :gsub("&#39;", "'")
                    :gsub("&#x27;", "'")
                    :gsub("&lt;", "<")
                    :gsub("&gt;", ">")
                    :gsub("&amp;", "&")
                continue
            end
            return nil
        end

        if #tbl8 > 0 then
            local str2 = table.concat(tbl8, "\n")
            if str2 then
                return str2
            end
        end

        return nil
    end

    local fn29

    fn29 = function(arg, arg2)
        local copy = deepCopy(arg, arg2)

        if copy then
            if #arg2 ~= 1 then
                local v10 = fn27(copy)

                if #arg2 < #v10 and v10[#v10] == "" then
                    v10[#v10] = nil
                end

                if #v10 == #arg2 then
                    local v11, v12, v13 = ipairs(arg2)
                    local flag3 = true

                    for k, value in v11, v12, v13 do
                        if not fn23(arg, value, v10[k]) then
                            flag3 = false
                        end
                    end

                    if flag3 then
                        return true
                    end
                end

                local n9 = math.floor(#arg2 / 2)
                local v11 = fn29(arg, { table.unpack(arg2, 1, n9) })
                if v11 then
                    return (fn29(arg, { table.unpack(arg2, n9 + 1) }))
                end
                return v11
            end

            local v10 = arg2[1]
            local str2 = copy:gsub("\n$", "")
            return fn23(arg, v10, str2)
        end

        if not (#arg2 <= 1) then
            local n9 = math.floor(#arg2 / 2)
            local v10 = fn29(arg, { table.unpack(arg2, 1, n9) })
            local v11 = fn29(arg, { table.unpack(arg2, n9 + 1) })
            if v10 then
                return v11
            end
            return v10
        end

        return false
    end

    local function fn30(current)
        local v10 = tbl5
        local tbl6 = {}
        local n9 = 0

        for _, item in ipairs(v10.Waiting) do
            if v10.Cache[fn22(current, item)] ~= nil then
                continue
            end

            if #tbl6 > 0 then
                if item:find("\n", 1, true) then
                    break
                end

                if n5 <= #tbl6 then
                    return tbl6
                end

                if n6 < n9 + #item + 1 then
                    return tbl6
                end
            end

            tbl6[#tbl6 + 1] = item
            n9 = n9 + #item + 1
            if item:find("\n", 1, true) then
                break
            end
        end

        return tbl6
    end

    local function fn31(current)
        local v10 = tbl5
        local waiting = {}
        v10.Queued = {}

        for _, item in ipairs(v10.Waiting) do
            if v10.Cache[fn22(current, item)] == nil then
                waiting[#waiting + 1] = item
                v10.Queued[item] = true
            end
        end

        v10.Waiting = waiting
    end

    local function fn32()
        for k, registeredElement in pairs(tbl5.RegisteredElements) do
            fn26(k, registeredElement)
        end
    end

    fn24 = function()
        local v10 = tbl5
        if v10.Working then
            return
        end

        if v10.Current ~= "en" then
            if #v10.Waiting ~= 0 then
                v10.Working = true

                task.delay(0.05, function()
                    local n9 = 0
                    local n10 = 2

                    while true do
                        if v10.Current ~= "en" and #v10.Waiting > 0 then
                            local current = v10.Current
                            local v11 = fn30(current)

                            if #v11 ~= 0 then
                                if fn29(current, v11) then
                                    if v10.Current == current then
                                        fn31(current)
                                    end

                                    fn32()
                                    task.wait(0.01)
                                    n9 = 0
                                    n10 = 2
                                    continue
                                end

                                n9 += 1

                                if not (n8 <= n9) then
                                    task.wait(n10)
                                    n10 = math.min(n10 * 2, 30)
                                    continue
                                end

                                v10.Working = false
                                local current2 = v10.Current

                                if v10.Notify then
                                    v10.Notify(
                                        "Translation requests failed. Check that your executor allows HTTP requests, then the library will retry automatically."
                                    )
                                end

                                task.delay(30, function()
                                    if v10.Current ~= current2 then
                                        return
                                    end

                                    if v10.Working then
                                        return
                                    end

                                    if #v10.Waiting ~= 0 then
                                        local v12 = v10
                                        v10.Waiting = {}
                                        v12.Queued = {}
                                        fn32()
                                        fn24()
                                    end
                                end)

                                return
                            end

                            fn31(current)
                            break
                        end

                        break
                    end

                    v10.Working = false

                    if v10.Current ~= "en" and #v10.Waiting == 0 and v10.Notify then
                        v10.Notify("Interface translation applied.")
                    end

                    fn24()
                end)

                return
            end

            return
        end
    end

    local function fn33(k)
        if k then
            while true do
                if k:IsA("GuiObject") then
                    if k.Visible then
                        k = k.Parent
                        if k then
                            continue
                        end
                        return k ~= nil
                    end

                    break
                end

                return k ~= nil
            end

            return false
        end

        return k ~= nil
    end

    local function fn34(current)
        tbl5.Current = current
        tbl5.Waiting = {}
        tbl5.Queued = {}
        local tbl6 = {}
        local tbl7 = {}

        for k, registeredElement in pairs(tbl5.RegisteredElements) do
            local v10

            if fn33(k) then
                v10 = tbl6
            else
                v10 = tbl7
            end

            v10[#v10 + 1] = { k, registeredElement }
        end

        for _, item in ipairs({ tbl6, tbl7 }) do
            for _, item2 in ipairs(item) do
                fn26(item2[1], item2[2])
            end
        end
    end

    local index = {}
    index.__index = index

    index.new = function(arg)
        local tbl6 = arg or {}
        fn17()
        local obj3 = setmetatable({}, index)
        local folderName = tbl6.FolderName or "Quantum Onyx Next"
        obj3.RootFolder = tbl6.RootFolder or folderName:match("^(.*)/[^/]+$") or folderName
        obj3.Save = v8.new(folderName, Players.LocalPlayer)
        obj3.Themes = themes
        obj3.ThemeName = tbl6.Theme or "Purple"
        fn18(obj3.ThemeName)

        obj3.Notifications = v9.new(hui, function(arg2)
            return obj3:ThemeColor(arg2)
        end)

        local optNoticeList

        pcall(function()
            optNoticeList = obj3.Save:Get("_opt_NoticeList", false)
        end)

        obj3.Notifications.Enabled = optNoticeList == true
        obj3.Windows = {}
        return obj3
    end

    index.ThemeColor = function(arg, key)
        local v10 = arg.Themes[arg.ThemeName] or purple
        local v11 = v10[key]
        if v11 then
            return v11
        end
        return v10.Accent
    end

    index.Notify = function(arg, arg2, arg3)
        return arg.Notifications:Notify(arg2, arg3)
    end

    index.GetNotifications = function(arg)
        local log = arg.Notifications.Log
        if log then
            return log
        end
        return {}
    end

    index.ClearNotifications = function(arg)
        arg.Notifications:ClearLog()
    end

    local index2 = {}
    local index3 = {}
    local index4 = {}
    local index5 = {}
    index2.__index = index2
    index3.__index = index3
    index4.__index = index4
    index5.__index = index5

    index2.Theme = function(arg)
        local v10 = arg.Library.Themes[arg.ThemeName]
        if v10 then
            return v10
        end
        return purple
    end

    index2.ThemeColor = function(arg, key)
        local v10 = arg:Theme()
        local v11 = v10[key]
        if v11 then
            return v11
        end
        return v10.Accent
    end

    index2.IsDeveloperBuild = function(arg)
        local v10 = string.lower(tostring(arg.Version))
        local flag3 = v10 == "developer"

        if not flag3 then
            flag3 = v10 == "v.developer"
            if not flag3 then
                return string.find(v10, "developer", 1, true) ~= nil
            end
        end

        return flag3
    end

    index2.SetSubtitle = function(arg)
        local v10 = arg:Theme()
        local v11 = v2.ToHex(v10.AccentLight)
        local v12 = v2.ToHex(v10.Good)
        local v13 = v2.ToHex(v10.Mute)
        local str2

        if arg:IsDeveloperBuild() then
            str2 = "v.Developer"
        else
            str2 = arg.Version
        end

        local v14 = os.date("%A")
        local flag3 = arg.SubtitleDay ~= false
        arg.SubtitleFull = string.format("%s · %s · %s", arg.Subtitle, str2, v14)
        arg.SubtitleShort = string.format("%s · %s", arg.Subtitle, str2)
        local subtitleFull

        if flag3 then
            subtitleFull = arg.SubtitleFull or arg.SubtitleShort
        else
            subtitleFull = arg.SubtitleShort
        end

        arg.SubtitlePlain = subtitleFull
        local str3 = string.format(
            '<font color="%s">%s</font> <font color="%s">·</font> <font color="%s">%s</font>',
            v11,
            arg.Subtitle,
            v13,
            v12,
            str2
        )
        local text

        if flag3 then
            text = string.format('%s <font color="%s">·</font> <font color="%s">%s</font>', str3, v13, v13, v14)
        else
            text = str3
        end

        arg.SubtitleLabel.Text = text
    end

    index2.BuildChristmasHorns = function(arg)
        local visible = arg.ThemeName == "Christmas" and not arg.Lite
        if arg.ChristmasHorns then
            arg.ChristmasHorns.Visible = visible
            return
        end

        if visible and arg.Body then
            local Frame = h("Frame", {
                Name = "ChristmasHorns",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 4,
                Active = false,
                ClipsDescendants = false,
            }, arg.Body)

            arg.ChristmasHorns = Frame

            local function fn35(name, key, position, anchorPoint)
                return 428631378,
                    h("ImageLabel", {
                        Name = name,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Image = v7.PathToAsset(key, "Quantum Onyx Next/Assets"),
                        ImageColor3 = Color3.new(1, 1, 1),
                        ImageTransparency = 0,
                        ScaleType = Enum.ScaleType.Fit,
                        AnchorPoint = anchorPoint,
                        Position = position,
                        Size = UDim2.new(0, 104, 0, 146),
                        ZIndex = 4,
                        Active = false,
                    }, Frame)
            end

            fn35("LeftAntler", "ChristmasAntlerLeft.png", UDim2.new(0, 5, 0, 7), Vector2.new(1, 1))
            fn35("RightAntler", "ChristmasAntlerRight.png", UDim2.new(1, -8, 0, 7), Vector2.new(0, 1))
        end
    end

    index2.ApplyTheme = function(arg, themeName)
        local v10 = arg.Library.Themes[themeName]

        if v10 then
            local v11 = arg:Theme()
            arg.ThemeName = themeName
            arg.Library.ThemeName = themeName
            fn18(themeName)
            arg:BuildChristmasHorns()
            arg.Save:Save("_activeTheme", themeName)

            if v11 ~= v10 then
                motor.Finish(arg.ScreenGui)
                v.remap(arg.ScreenGui, v11, v10)
                local gui = arg.Library.Notifications.GUI

                if gui then
                    v.remap(gui, v11, v10)
                end
            end

            arg.Library.Notifications:Retheme()

            if arg.SubtitleLabel then
                arg:SetSubtitle()
            end

            local v12, v13, v14 = ipairs(arg.ThemeHooks)

            for _, value in v12, v13, v14 do
                pcall(value, v10)
            end

            if v11 ~= v10 then
                if arg.Lite or not (arg.UIVisible and arg.Curtain) then
                    return
                end

                if arg.OpenScan then
                    motor.CancelAll(arg.OpenScan)
                    arg.OpenScan.Visible = false
                end

                motor.CancelAll(arg.Curtain)
                arg.Curtain.BackgroundTransparency = 0.4
                arg.Curtain.Visible = true

                motor.Tween(arg.Curtain, { BackgroundTransparency = 1 }, 0.5, "Sine.Out", function()
                    arg.Curtain.Visible = false
                end)
            end
        end
    end

    index2.RegisterLayoutRefresh = function(arg, arg2)
        table.insert(arg.LayoutRefreshRegistry, arg2)
    end

    index2.RefreshAllLayouts = function(arg)
        for _, item in ipairs(arg.LayoutRefreshRegistry) do
            pcall(item)
        end
    end

    index2.ScheduleRefreshAllLayouts = function(arg)
        if arg._layoutScheduled then
            return
        end
        arg._layoutScheduled = true

        task.defer(function()
            arg._layoutScheduled = false
            arg:RefreshAllLayouts()
        end)
    end

    index2.UnscaledLayout = function(arg, arg2)
        local scale = arg.UIScale.Scale
        if scale ~= 0 then
            return arg2 / scale
        end
        return arg2
    end

    index2.GetViewport = function()
        local currentCamera = workspace.CurrentCamera

        if currentCamera then
            local viewportSize = currentCamera.ViewportSize

            if viewportSize then
                if not (viewportSize.X < 50) then
                    if not (viewportSize.Y < 50) then
                        return viewportSize
                    end
                    return Vector2.new(1280, 720)
                end

                return Vector2.new(1280, 720)
            end
        end

        return Vector2.new(1280, 720)
    end

    index2.GetArea = function(arg)
        local viewport = arg:GetViewport()
        local screenGui = arg.ScreenGui

        if screenGui then
            local absoluteSize = screenGui.AbsoluteSize
            if absoluteSize and absoluteSize.X >= 50 and absoluteSize.Y >= 50 then
                return absoluteSize
            end
        end

        return viewport
    end

    index2.FitScale = function(arg)
        local area = arg:GetArea()
        return math.min((area.X - 24) / arg.BaseW, (area.Y - 24) / arg.BaseH)
    end

    index2.FitScaleFor = function(arg, arg2, arg3)
        local viewport = arg:GetViewport()
        return math.min(
            math.max(1, viewport.X - 48) / math.max(arg2, 1),
            math.max(1, viewport.Y - 48) / math.max(arg3, 1)
        )
    end

    index2.ComputeMetrics = function(arg, arg2)
        arg:GetArea()
        local clamp = math.clamp
        local preferredScale = tonumber(arg2) or arg.PreferredScale or arg.DesignScale or arg.UIScaleDefault
        local v10 = clamp(preferredScale, arg.FitScaleMin, arg.UIScaleMax)
        local designW = arg.DesignW
        local designH = arg.DesignH
        local v11 = arg:FitScaleFor(designW, designH)
        local n9 = math.min(v10, v11)
        arg.FittedScale = v11
        arg.RequestedScale = v10
        arg.LimitingFit = v11

        if not (n9 + 0.0005 < v10) then
            arg.ScaleClampedBy = nil

            if preferredScale then
                arg.ScaleWanted = nil
            end
        else
            arg.ScaleClampedBy = v11
            arg.ScaleWanted = v10
        end

        return designW, designH, math.max(n9, 0.05)
    end

    index2.AddResizeHook = function(arg, arg2)
        table.insert(arg.ResizeHooks, arg2)
    end

    index2.ApplyMetrics = function(arg, baseW, baseH, scale)
        if arg.BaseW ~= baseW or arg.BaseH ~= baseH or arg.CurrentEffectiveScale ~= scale then
            arg.BaseW = baseW
            arg.BaseH = baseH
            arg.ContentW = baseW - arg.Pad * 2
            arg.ContentH = baseH - arg.HeaderH - 8 - arg.Pad
            motor.CancelAll(arg.UIScale)
            arg.UIScale.Scale = scale
            arg.CurrentEffectiveScale = scale

            if arg.ToggleUIScale then
                arg.ToggleUIScale.Scale = math.max(scale, 0.85)
            end

            if arg.Library.Notifications.GUI then
                local parent = arg.Library.Notifications.GUI.Parent

                if parent then
                    (parent:FindFirstChildOfClass("UIScale") or h("UIScale", { Name = "LibraryUIScale" }, parent)).Scale =
                        math.max(scale, 0.8)
                end
            end

            if arg.TopFrame then
                arg:LayoutHeader()
            end

            if arg.Body and not arg.Minimized then
                arg.Body.Size = UDim2.fromOffset(baseW, baseH)
            end

            if arg.MainContainer then
                arg.MainContainer.Size = UDim2.fromOffset(arg.ContentW, arg.ContentH)
            end

            local v10, v11, v12 = ipairs(arg.Tabs)

            for _, value in v10, v11, v12 do
                value:LayoutAll()
            end

            local v13, v14, v15 = ipairs(arg.ResizeHooks)

            for _, value in v13, v14, v15 do
                pcall(value, baseW, baseH)
            end

            arg:ClampBody()
            arg:SweepStaleOverlays()

            if arg.ClampToggle then
                arg.ClampToggle()
            end

            arg:ScheduleRefreshAllLayouts()
        end
    end

    index2.SetUIScalePreview = function(arg, arg2)
        local v10, v11, v12 = arg:ComputeMetrics(arg2)
        arg:ApplyMetrics(v10, v11, v12)
        return v12
    end

    index2.ScaleFromStored = function(arg)
        local num = tonumber(arg.Save:Get("_opt_UIScale", nil))
        if num then
            return math.clamp(num, arg.UIScaleMin, arg.UIScaleMax)
        end
        return arg.UIScaleDefault
    end

    index2.CommitUIScaleSoon = function(arg, arg2)
        arg.PendingScale = math.clamp(tonumber(arg2) or arg.UIScaleDefault, arg.UIScaleMin, arg.UIScaleMax)
        if arg.CommitScaleJob then
            return
        end

        arg.CommitScaleJob = task.delay(0.6, function()
            arg.CommitScaleJob = nil

            if arg.PendingScale ~= nil then
                local pendingScale = arg.PendingScale
                arg.PendingScale = nil
                arg:ApplyUIScale(pendingScale)
                return
            end
        end)
    end

    index2.ApplyUIScale = function(arg, arg2, arg3)
        local designScale = math.clamp(tonumber(arg2) or arg.UIScaleDefault, arg.UIScaleMin, arg.UIScaleMax)
        local v10 = arg:SetUIScalePreview(designScale)
        arg.DesignScale = designScale
        arg.PreferredScale = designScale

        if not arg3 then
            arg.Save:Save("_opt_UIScale", designScale)
            if not arg.Save:Flush() then
                warn("[QuantumOnyx] scale could not be written: " .. tostring(arg.Save.LastError))
                return v10
            end
        end

        return v10
    end

    index2.ReconcileScale = function(arg)
        arg.ReconcileScale = nil
    end

    index2.UpdateAutoScale = function(arg)
        local v10 = arg:ScaleFromStored()
        arg.DesignScale = v10
        arg.PreferredScale = v10
        return arg:SetUIScalePreview(v10)
    end

    local tbl6 = {}
    local n9 = 0

    local function fn35(arg, arg2, font)
        local str2 = tostring(font) .. "\0" .. tostring(arg2) .. "\0" .. arg
        local v10 = tbl6[str2]
        if v10 then
            return v10
        end

        local ok, result = pcall(function()
            return TextService:GetTextSize(arg, arg2, font, Vector2.new(1000, arg2 + 8))
        end)

        local x

        if ok and result then
            x = result.X or #arg * arg2 * 0.6
        else
            x = #arg * arg2 * 0.6
        end

        n9 += 1

        if n9 > 512 then
            table.clear(tbl6)
            n9 = 1
        end

        tbl6[str2] = x
        return x
    end

    local n10 = 10
    local n11 = 34
    local n12 = 14
    local n13 = 7
    local n14 = 16

    index2.TabsContentWidth = function(arg, arg2)
        local v10, v11, v12 = ipairs(arg.Tabs or {})
        local n15 = 0
        local count = 0

        for _, value in v10, v11, v12 do
            local label = value.Label
            local n16

            if label then
                n16 = math.ceil(fn35(label.Text or "", label.TextSize or 15, label.Font)) or 46
            else
                n16 = 46
            end

            local n17 = n12 * 2
            local n18

            if value.Icon then
                n18 = n14 + n13 or 0
            else
                n18 = 0
            end

            local n19 = n15 + (n17 + n18 + n16)
            local n20

            if count > 0 then
                n20 = 6
            else
                n20 = 0
            end

            n15 = n19 + n20
            count += 1
        end

        if count == 0 then
            return math.min(arg2, 240)
        end
        return math.clamp(n15 + 12, math.min(120, arg2), arg2)
    end

    index2.HeaderButtonsWidth = function(arg)
        local count = 0
        local n15 = 0

        for _, item in ipairs({ arg.CreditsBtn, arg.SaveManagerBtn, arg.SettingsBtn, arg.NoticeBtn, arg.SearchBarFrame }) do
            if item and item.Visible then
                count += 1
                local x

                if item.AbsoluteSize.X > 0 then
                    x = item.AbsoluteSize.X or 32
                else
                    x = 32
                    n15 += x
                    continue
                end

                n15 += x
            end
        end

        return n15 + math.max(0, count - 1) * 8
    end

    index2.LayoutHeader = function(arg)
        if arg.TabContainer and arg.StatsPills then
            local flag3 = arg.BaseW < 840
            local titleLabel = arg.TitleLabel
            local subtitleLabel = arg.SubtitleLabel
            local textSize

            if flag3 then
                textSize = 18
            else
                textSize = 20
            end

            local n15

            if flag3 then
                n15 = 13
            else
                n15 = 14
            end

            local pad = arg.Pad
            local n16

            if flag3 then
                n16 = 190
            else
                n16 = 220
            end

            local subtitleFull = arg.SubtitleFull or ""
            local subtitleShort, v10, fn36, fn37

            repeat
                subtitleShort = arg.SubtitleShort or ""
                titleLabel.TextSize = textSize
                v10 = fn35(arg.Title, textSize, titleLabel.Font)

                fn36 = function(arg2, arg3)
                    return fn35(arg2, arg3, subtitleLabel.Font)
                end

                fn37 = function(arg2)
                    return 447968533, math.clamp(math.ceil(math.max(v10, fn36(arg2, n15))) + 6, 120, n16)
                end
            until n15 < textSize

            local v11 = table.pack(fn37(subtitleFull))[2]
            local v12 = n15

            while n15 - 2 < v12 and v11 - 4 < fn36(subtitleFull, v12) do
                v12 -= 1
            end

            local subtitleDay = true

            if v11 - 4 < fn36(subtitleFull, v12) then
                v11 = table.pack(fn37(subtitleShort))[2]
                v12 = n15

                while true do
                    subtitleDay = false
                    if not (n10 < v12) or not (v11 - 4 < fn36(subtitleShort, v12)) then
                        break
                    end
                    v12 -= 1
                end
            end

            if subtitleDay ~= (arg.SubtitleDay ~= false) then
                arg.SubtitleDay = subtitleDay
                arg:SetSubtitle()
            end

            subtitleLabel.TextSize = v12
            titleLabel.Size = UDim2.fromOffset(v11, 24)
            subtitleLabel.Size = UDim2.fromOffset(v11, 17)
            local n17 = pad + math.min(math.max(v10, math.ceil(fn35(arg.Title, textSize, titleLabel.Font))), v11) + 16
            local tabX = pad + v11 + 24
            local max = math.max
            local scale

            if arg.UIScale then
                scale = arg.UIScale.Scale or 1
            else
                scale = 1
            end

            local v13 = max(scale, 0.01)

            if arg.CreditsBtn then
                arg.CreditsBtn.Visible = true
            end

            if arg.SaveManagerBtn then
                arg.SaveManagerBtn.Visible = true
            end

            local n18 = arg:HeaderButtonsWidth()

            if n18 <= 0 then
                n18 = 244
            end

            if arg.TopBar and arg.TopBar.AbsoluteSize.X > 0 then
                n18 = math.max(n18, arg.TopBar.AbsoluteSize.X / v13)
            end

            local n19 = arg.BaseW - 12 - (n18 + 20 + 8)
            local v14 = arg:TabsContentWidth(n19 - tabX)

            if n19 - tabX < v14 then
                tabX = math.max(n17, tabX - math.min(v14 - (n19 - tabX), math.max(0, v11 - 168)))
            end

            local n20 = math.max(0, n19 - tabX)
            local tabW = math.min(v14, n20)
            arg.TabX = tabX
            arg.TabW = tabW
            arg.TabContainer.Position = UDim2.new(0, tabX, 0.5, 0)
            local udim2 = UDim2.fromOffset(tabW, 40)

            if arg.TabSized and not (arg.Minimized or arg.Lite) then
                local offset = arg.TabContainer.Size.X.Offset

                if not (math.abs(offset - tabW) >= 2) then
                    if offset ~= tabW then
                        arg.TabContainer.Size = udim2
                    end
                else
                    motor.Tween(arg.TabContainer, { Size = udim2 }, 0.22, "Quint.Out")
                end
            else
                motor.CancelAll(arg.TabContainer)
                arg.TabContainer.Size = udim2
                arg.TabSized = true
            end

            arg.StatsPills.Position = UDim2.new(0, tabX, 0.5, 0)
            arg.SearchX = tabX
            arg.SearchW = math.max(160, tabW)

            if arg.TabScroll then
                local max2 = math.max
                local scale2

                if arg.UIScale then
                    scale2 = arg.UIScale.Scale or 1
                else
                    scale2 = 1
                end

                local n21 = arg.TabScroll.AbsoluteCanvasSize.X / max2(scale2, 0.01)

                if n21 > 0 and n21 <= arg.SearchW + 1 and math.abs(arg.TabScroll.CanvasPosition.X) > 0.5 then
                    motor.CancelAll(arg.TabScroll)
                    arg.TabScroll.CanvasPosition = Vector2.new(0, 0)
                end
            end

            if arg.SearchField then
                arg.SearchField.Position = UDim2.new(0, arg.SearchX, 0.5, 0)
                arg.SearchField.Size = UDim2.fromOffset(arg.SearchW, 40)

                if arg.SearchBarFrame and arg.StatsPills then
                    arg:RefreshHeader()
                end
            end

            if arg.Minimized then
                return
            end
            local miniW = math.min(arg.BaseW, math.max(420, tabX + 132 + 84 + 12))

            if miniW ~= arg.MiniW then
                arg.MiniW = miniW
            end
        end
    end

    index2.ResetPosition = function(arg, arg2)
        if arg.Save then
            arg.Save:Remove("_opt_WinPos")
        end

        if arg.Body then
            pcall(motor.CancelAll, arg.Body)
            arg.Body.Position = UDim2.new(0.5, 0, 0.5, 0)
        end

        if not arg2 and arg.Library and arg.Library.Notify then
            arg.Library:Notify(
                { Title = "Window Centred", Description = "Saved position cleared", Type = "info" },
                { Time = 2 }
            )
        end
    end

    index2.LayoutMinBar = function(arg)
        if arg.TopBar and arg.StatsPills and arg.TitleLabel then
            arg:RefreshHeader()
            local v10 = math.ceil(fn35(arg.Title or "", arg.TitleLabel.TextSize, arg.TitleLabel.Font))
            local n15

            if arg.SubtitleLabel then
                local v11 =
                    math.ceil(fn35(arg.SubtitleLabel.Text or "", arg.SubtitleLabel.TextSize, arg.SubtitleLabel.Font))
                n15 = math.max(v10, v11)
            else
                n15 = v10
            end

            local n16 = math.clamp(n15, 80, 236)
            local pad = arg.Pad

            if arg.FitPills then
                arg.FitPills()
            end

            local n17 = 132

            if arg.StatsPills and arg.StatsPills.Size.X.Offset > 0 then
                n17 = arg.StatsPills.Size.X.Offset
            end

            local v11, v12, v13 = ipairs({ arg.MinimizeButton, arg.CloseButton })
            local count = 0

            for _, value in v11, v12, v13 do
                if value and value.Visible then
                    count += 1
                end
            end

            local n18

            if count > 0 then
                n18 = count * 32 + (count - 1) * 8 + 14 or 14
            else
                n18 = 14
            end

            if arg.SearchBarFrame then
                arg.SearchBarFrame.Visible = false
            end

            local v14, v15, v16 = ipairs({ arg.CreditsBtn, arg.SaveManagerBtn, arg.SettingsBtn })

            for _, value in v14, v15, v16 do
                if value then
                    value.Visible = false
                end
            end

            if arg.SubtitleLabel and arg.TitleLabel then
                arg.TitleLabel.Size = UDim2.fromOffset(math.min(n16, 236), 24)
                arg.SubtitleLabel.Size = UDim2.fromOffset(math.min(n16, 236), 17)
            end

            arg.StatsPills.Visible = true
            arg.StatsPills.Position = UDim2.new(1, -(n18 + n17 + 14), 0, 29)
            arg.MiniW = math.floor(pad + n16 + 18 + n17 + 14 + n18 + 10)
        end
    end

    index2.SweepStaleOverlays = function(arg)
        local body = arg.Body

        if body then
            for _, child in ipairs(body:GetChildren()) do
                local name = child.Name

                if
                    (name == "Curtain" or name == "PageCurtain" or name == "AvatarIntro")
                    and child.Visible
                    and child.BackgroundTransparency >= 0.99
                    and name ~= "AvatarIntro"
                then
                    child.Visible = false
                end
            end

            for _, item in ipairs({ "Curtain", "PageCurtain" }) do
                local v10 = body:FindFirstChild(item)

                if v10 then
                    v10.Active = false
                end
            end
        end
    end

    index2.ClampBody = function(arg)
        local body = arg.Body

        if body and body.Parent then
            local viewport = arg:GetViewport()
            local scale = arg.UIScale.Scale
            local position = body.Position
            local n15 = body.Size.X.Offset * scale / 2
            local n16 = body.Size.Y.Offset * scale / 2
            local n17 = viewport.X * position.X.Scale + position.X.Offset
            local n18 = viewport.Y * position.Y.Scale + position.Y.Offset
            local n19 = n15 + 12
            local n20 = viewport.X - n15 - 12
            local n21

            if not (n19 <= n20) then
                n21 = viewport.X / 2
            else
                n21 = math.clamp(n17, n19, n20) or viewport.X / 2
            end

            local n22 = math.clamp(n18, n16, math.max(n16, viewport.Y - 48 + n16))

            if n21 ~= n17 or n22 ~= n18 then
                body.Position = UDim2.new(
                    position.X.Scale,
                    position.X.Offset + (n21 - n17),
                    position.Y.Scale,
                    position.Y.Offset + (n22 - n18)
                )
            end
        end
    end

    index2.MakeTopButton = function(arg, name, arg2, layoutOrder, arg3, arg4)
        local v10 = arg:Theme()
        local button = { Name = name, BackgroundColor3 = v10.Tile }
        local backgroundTransparency

        if arg3 then
            backgroundTransparency = 1
        else
            backgroundTransparency = 0
        end

        button.BackgroundTransparency = backgroundTransparency
        button.BorderSizePixel = 0
        button.AutoButtonColor = false
        button.Text = ""
        button.LayoutOrder = layoutOrder or 0
        button.Size = UDim2.new(0, 32, 0, 32)
        button.Children = { corner(v.Radius.Tile) }
        local TextButton = h("TextButton", button, arg.TopBar)
        local v11 = v3.icon(
            TextButton,
            arg2,
            16,
            v10.SubText,
            { Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0) }
        )
        if arg4 then
            v3.ripple(TextButton)
            return TextButton, v11
        end
        return TextButton, v11
    end

    index2.MakeOverlay = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9)
        local tbl7 = arg9 or {}
        local v10 = arg:Theme()
        local n15 = 72

        local TextButton = h("TextButton", {
            Name = "OverlayBlocker",
            Visible = false,
            Active = true,
            AutoButtonColor = false,
            Text = "",
            BackgroundTransparency = 0.45,
            BackgroundColor3 = Color3.new(0, 0, 0),
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 20,
            Children = { corner(v.Radius.Window) },
        }, arg.Body)

        local function fn36()
            local max = math.max
            local scale, v11, n16

            if arg.UIScale then
                scale = arg.UIScale.Scale or 1
            else
                scale = 1
                v11 = max(scale, 0.01)
                n16 = math.max(240, (arg:GetViewport().X - 32) / v11)
                return math.min(arg4, math.max(arg.BaseW - 32, 280), n16)
            end

            v11 = max(scale, 0.01)
            n16 = math.max(240, (arg:GetViewport().X - 32) / v11)
            return math.min(arg4, math.max(arg.BaseW - 32, 280), n16)
        end

        local function fn37()
            local max = math.max
            local scale, v11, n16

            if arg.UIScale then
                scale = arg.UIScale.Scale or 1
            else
                scale = 1
                v11 = max(scale, 0.01)
                n16 = math.max(240, (arg:GetViewport().Y - 32) / v11)
                return math.min(arg5, math.max(arg.BaseH - 24, 240), n16)
            end

            v11 = max(scale, 0.01)
            n16 = math.max(240, (arg:GetViewport().Y - 32) / v11)
            return math.min(arg5, math.max(arg.BaseH - 24, 240), n16)
        end

        local Frame = h("Frame", {
            Name = "Overlay",
            Visible = false,
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BorderSizePixel = 0,
            Size = UDim2.new(0, fn36(), 0, fn37()),
            ZIndex = 21,
            Children = { corner(v.Radius.Window) },
        }, arg.Body)

        v3.tone(Frame, v10.BodyLit, v10.Body, 90)
        local UIScale = h("UIScale", { Name = "Pop", Scale = 1 }, Frame)
        v3.iconTile(arg, Frame, arg3, 40, { Position = UDim2.new(0, 20, 0, 16) }).ZIndex = 22
        local text = v3.text
        local guiObject = {}
        local udim2 = UDim2.fromOffset
        local n16

        if arg8 then
            n16 = 15
        else
            n16 = 25
        end

        guiObject.Position = udim2(72, n16)
        guiObject.Size = UDim2.new(1, -128, 0, 24)
        guiObject.Truncate = true
        guiObject.ZIndex = 22
        guiObject.Parent = Frame
        text(arg, arg2, "DialogTitle", guiObject)

        if arg8 then
            v3.text(arg, arg8, "DialogSub", {
                Position = UDim2.new(0, 72, 0, 39),
                Size = UDim2.new(1, -128, 0, 16),
                Truncate = true,
                ZIndex = 22,
                Parent = Frame,
            })
        end

        h("Frame", {
            Name = "Divider",
            BackgroundColor3 = v10.Line,
            BackgroundTransparency = 0.45,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, 72),
            Size = UDim2.new(1, 0, 0, 1),
            ZIndex = 22,
        }, Frame)

        local guiObject2 = {
            Name = "Content",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = true,
            Position = UDim2.new(0, 0, 0, 73),
            Size = UDim2.new(1, 0, 1, -73),
            ZIndex = 22,
        }

        local scrollBarThickness

        if tbl7.HideScrollBar ~= true then
            scrollBarThickness = 3
        else
            scrollBarThickness = 0
        end

        guiObject2.ScrollBarThickness = scrollBarThickness
        guiObject2.ScrollBarImageColor3 = v10.Line
        local scrollBarImageTransparency

        if tbl7.HideScrollBar ~= true then
            scrollBarImageTransparency = 0.2
        else
            scrollBarImageTransparency = 1
        end

        guiObject2.ScrollBarImageTransparency = scrollBarImageTransparency
        guiObject2.ScrollingDirection = Enum.ScrollingDirection.Y
        guiObject2.AutomaticCanvasSize = Enum.AutomaticSize.Y
        guiObject2.CanvasSize = UDim2.new()
        guiObject2.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
        guiObject2.Children = { v2.listLayout(10, false, Enum.HorizontalAlignment.Center), v2.padding(16, 20, 20, 20) }
        local ScrollingFrame = h("ScrollingFrame", guiObject2, Frame)

        local TextButton2 = h("TextButton", {
            Name = "CloseBtn",
            BackgroundColor3 = v10.Tile,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -18, 0, 21),
            Size = UDim2.new(0, 30, 0, 30),
            ZIndex = 23,
            Children = { corner(v.Radius.Chip) },
        }, Frame)

        v3.icon(TextButton2, v3.Icons.close, 14, v10.SubText, {
            Name = "Icon",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            ZIndex = 24,
        })

        if tbl7.Ripple then
            v3.ripple(TextButton2)
        end

        local flag3 = false
        local flag4 = arg7 == nil

        local function fn38()
            return math.min(tbl7.StartH or math.huge, fn37())
        end

        local n17 = fn38()
        local flag5 = false
        local v11
        local flag6 = false
        local uiListLayout = ScrollingFrame:FindFirstChildOfClass("UIListLayout")

        local function fn39()
            local n18 = math.max(arg.UIScale.Scale, 0.01)
            local y = Frame.AbsoluteSize.Y
            local offset = Frame.Size.Y.Offset

            if y > 0 and offset > 0 then
                n18 = y / offset
            end

            return uiListLayout.AbsoluteContentSize.Y / n18
        end

        local function fn40()
            local v12 = fn39()
            if v12 <= 0 then
                return
            end
            n17 = math.clamp(math.ceil(v12) + n15 + 1 + 16 + 20 + 2, math.min(fn37(), tbl7.MinH or 280), fn37())
            local udim22 = UDim2.new(0, fn36(), 0, n17)
            if flag5 and v11 == udim22 then
                return
            end

            if flag5 then
                if flag3 then
                    motor.Tween(Frame, { Size = udim22 }, 0.22, "Quint.Out")
                else
                    Frame.Size = udim22
                end
            else
                Frame.Size = udim22
            end

            flag5 = true
            v11 = udim22
        end

        uiListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            if flag6 then
                return
            end
            flag6 = true

            task.defer(function()
                flag6 = false

                if uiListLayout.Parent then
                    fn40()
                end
            end)
        end)

        arg:AddResizeHook(function()
            motor.CancelAll(Frame)

            if not flag3 then
                TextButton.Visible = false
                Frame.Visible = false
            end

            if flag5 then
                fn40()
                return
            end
            n17 = fn38()
            Frame.Size = UDim2.new(0, fn36(), 0, n17)
        end)

        local function fn41(arg10)
            local max = math.max
            local scale

            if arg.UIScale then
                scale = arg.UIScale.Scale or 1
            else
                scale = 1
            end

            local v12 = max(scale, 0.01)

            if tbl7.InsideBody and arg.Body then
                local absoluteSize = arg.Body.AbsoluteSize
                local n18 = absoluteSize.X / v12
                local n19 = absoluteSize.Y / v12
                local offset = Frame.Size.X.Offset
                local offset2 = Frame.Size.Y.Offset
                local n20 = math.min(offset / 2 + 12, n18 / 2)
                local n21 = math.max(n18 - offset / 2 - 12, n18 / 2)
                local n22 = math.min(offset2 / 2 + 12, n19 / 2)
                local n23 = math.max(n19 - offset2 / 2 - 12, n19 / 2)
                local udim22 = UDim2.fromOffset
                local n24 = math.clamp(n18 / 2, n20, n21)
                local clamp = math.clamp
                local n25 = n19 / 2
                arg10 = arg10 or 0
                return udim22(n24, clamp(n25 + arg10, n22, n23))
            end

            local viewport = arg:GetViewport()
            local absolutePosition

            if arg.Body then
                absolutePosition = arg.Body.AbsolutePosition or Vector2.new(0, 0)
            else
                absolutePosition = Vector2.new(0, 0)
            end

            local n18 = Frame.Size.X.Offset * v12
            local n19 = Frame.Size.Y.Offset * v12
            return UDim2.fromOffset(
                (
                    math.clamp(
                        viewport.X / 2,
                        math.min(n18 / 2 + 12, viewport.X / 2),
                        math.max(viewport.X - n18 / 2 - 12, viewport.X / 2)
                    ) - absolutePosition.X
                ) / v12,
                (
                    math.clamp(
                        viewport.Y / 2,
                        math.min(n19 / 2 + 12, viewport.Y / 2),
                        math.max(viewport.Y - n19 / 2 - 12, viewport.Y / 2)
                    ) - absolutePosition.Y
                )
                        / v12
                    + (arg10 or 0)
            )
        end

        local function fn42()
            if not flag4 then
                flag4 = true
                arg7(ScrollingFrame)
            end

            flag3 = true

            if arg.Body and not arg.Minimized then
                arg.Body.ClipsDescendants = false
            end

            motor.CancelAll(Frame)
            motor.CancelAll(UIScale)
            Frame.Size = UDim2.new(0, fn36(), 0, n17)
            TextButton.Position = UDim2.new(0, 0, 0, 0)
            TextButton.Size = UDim2.new(1, 0, 1, 0)
            TextButton.BackgroundTransparency = 1
            TextButton.Visible = true
            Frame.Visible = true
            local position = fn41(0)
            Frame.Position = fn41(14)
            UIScale.Scale = 0.94
            motor.Tween(TextButton, { BackgroundTransparency = 0.45 }, 0.24, "Quad.Out")
            motor.Tween(Frame, { Position = position }, 0.34, "Quint.Out")
            motor.Tween(UIScale, { Scale = 1 }, 0.4, "Back.Out")
        end

        local function fn43()
            if flag3 then
                flag3 = false
                motor.CancelAll(Frame)
                motor.CancelAll(UIScale)
                motor.Tween(TextButton, { BackgroundTransparency = 1 }, 0.2, "Quad.In")
                motor.Tween(UIScale, { Scale = 0.96 }, 0.2, "Quad.In")

                motor.Tween(Frame, { Position = UDim2.new(0.5, 0, 0.5, 10) }, 0.2, "Quad.In", function()
                    if not flag3 then
                        Frame.Visible = false
                        TextButton.Visible = false
                        Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
                        UIScale.Scale = 1

                        if arg6 then
                            arg6()
                        end
                    end
                end)

                return
            end

            if TextButton.Visible then
                motor.CancelAll(Frame)
                motor.CancelAll(UIScale)
                TextButton.BackgroundTransparency = 1
                TextButton.Visible = false
                Frame.Visible = false
                Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
                UIScale.Scale = 1
            end
        end

        local function fn44()
            return flag3
        end

        TextButton2.Activated:Connect(fn43)
        TextButton.Activated:Connect(fn43)
        return Frame, ScrollingFrame, TextButton, fn42, fn43, fn44, TextButton2
    end

    index2.MakeLazyOverlay = function(arg, ...)
        local v10 = table.pack(...)
        local v11

        return nil,
            nil,
            nil,
            function()
                if not v11 then
                    v11 = table.pack(arg:MakeOverlay(table.unpack(v10, 1, v10.n)))
                end

                v11[4]()
            end,
            function()
                if v11 then
                    v11[5]()
                end
            end,
            function()
                local flag3 = v11 ~= nil
                if flag3 then
                    return v11[6]() == true
                end
                return flag3
            end,
            nil
    end

    index2.IsTabActive = function(arg, arg2)
        local flag3 = arg.SearchActiveFrame ~= nil
        if flag3 then
            return arg.PageOwner[arg.SearchActiveFrame] == arg2
        end
        return flag3
    end

    index2.PaintTab = function(arg, arg2, arg3, arg4, arg5)
        local v10 = arg:Theme()
        local shown

        if arg3 then
            shown = "active"
        else
            shown = "idle"
        end

        if arg2.Shown ~= shown or arg4 then
            arg2.Shown = shown
            local guiObject = {}
            local text

            if arg3 then
                text = v10.Text or v10.SubText
            else
                text = v10.SubText
            end

            guiObject.TextColor3 = text
            local guiObject2 = {}
            local accentSoft

            if arg3 then
                accentSoft = v10.AccentSoft or v10.Card
            else
                accentSoft = v10.Card
            end

            guiObject2.BackgroundColor3 = accentSoft
            local backgroundTransparency

            if arg3 then
                backgroundTransparency = 0.62
            else
                backgroundTransparency = 1
            end

            guiObject2.BackgroundTransparency = backgroundTransparency

            if arg4 then
                motor.Set(arg2.Label, guiObject)
                motor.Set(arg2.Button, guiObject2)
            else
                motor.Tween(arg2.Label, guiObject, arg5 or 0.14, "Quad.Out")
                motor.Tween(arg2.Button, guiObject2, arg5 or 0.14, "Quad.Out")
            end

            local button = arg2.Button
            local zIndex

            if arg3 then
                zIndex = 3
            else
                zIndex = 4
            end

            button.ZIndex = zIndex
        end
    end

    index2.MoveIndicator = function(arg, guiObject, arg2)
        local tabIndicator = arg.TabIndicator

        if tabIndicator and guiObject then
            local rail = guiObject:FindFirstChild("Rail") or guiObject
            local parent = tabIndicator.Parent
            local parent2

            if parent then
                if parent.Name ~= "Rail" then
                    parent2 = parent
                else
                    parent2 = parent.Parent or parent
                end
            else
                parent2 = parent
            end

            local n15 = math.max(arg.UIScale.Scale, 0.01)
            local n16
            local n17

            if not arg2 then
                n16 = nil
                n17 = nil

                if parent then
                    n16 = nil
                    n17 = nil

                    if parent ~= rail then
                        n16 = nil
                        n17 = nil

                        if parent2 then
                            n16 = nil
                            n17 = nil

                            if parent2:IsA("GuiObject") then
                                if motor.IsTweening(tabIndicator) and tabIndicator.AbsoluteSize.X > 1 then
                                    parent2 = tabIndicator
                                end

                                n16 = (parent2.AbsolutePosition.X - guiObject.AbsolutePosition.X) / n15
                                n17 = parent2.AbsoluteSize.X / n15
                            end
                        end
                    end
                end
            end

            motor.CancelAll(tabIndicator)
            tabIndicator.Parent = rail
            tabIndicator.Visible = true

            if n16 then
                if n17 then
                    if not (n17 > 0) then
                        tabIndicator.Position = UDim2.new(0, 0, 0, 0)
                        tabIndicator.Size = UDim2.new(1, 0, 1, 0)
                        return
                    end

                    tabIndicator.Position = UDim2.new(0, n16, 0, 0)
                    tabIndicator.Size = UDim2.new(0, n17, 1, 0)
                    motor.Tween(
                        tabIndicator,
                        { Position = UDim2.new(0, 0, 0, 0), Size = UDim2.new(1, 0, 1, 0) },
                        0.3,
                        "Quint.Out"
                    )
                    return
                end

                tabIndicator.Position = UDim2.new(0, 0, 0, 0)
                tabIndicator.Size = UDim2.new(1, 0, 1, 0)
                return
            end

            tabIndicator.Position = UDim2.new(0, 0, 0, 0)
            tabIndicator.Size = UDim2.new(1, 0, 1, 0)
        end
    end

    index2.RevealTab = function(arg, guiObject, arg2)
        local tabScroll = arg.TabScroll
        if not tabScroll or not guiObject then
            return
        end

        pcall(function()
            local n15 = math.max(arg.UIScale.Scale, 0.01)
            local uiPadding = tabScroll:FindFirstChildOfClass("UIPadding")
            local n16 = 0

            if uiPadding then
                n16 = (uiPadding.PaddingLeft.Offset + uiPadding.PaddingRight.Offset) * n15
            end

            local n17 = (tabScroll.AbsoluteSize.X - n16) / n15
            local n18 = tabScroll.AbsoluteCanvasSize.X / n15
            if n18 <= 0 then
                return
            end

            if n17 <= 0 then
                return
            end

            if not (n18 <= n17 + 1) then
                local x = tabScroll.CanvasPosition.X
                local n19 = math.max(0, n18 - n17)
                local n20 = (guiObject.AbsolutePosition.X - tabScroll.AbsolutePosition.X) / n15 + x
                local n21 = n20 + guiObject.AbsoluteSize.X / n15
                local n22 = math.min(10, math.max(0, (n17 - (n21 - n20)) / 2))
                local n23 = math.clamp(n20 - n22, 0, n19)
                local n24 = math.clamp(n21 + n22 - n17, 0, n19)

                if not (x + 1 <= n20) or not (n21 <= x + n17 - 1) then
                    if not (x + n17 - 1 < n21) then
                        local v10

                        if not (n20 < x + 1) then
                            n23 = v10
                        elseif n24 < n23 then
                            n23 = n24
                        end
                    elseif not (n24 < n23) then
                        n23 = n24
                    end

                    if n23 == nil then
                        return
                    end

                    if not (math.abs(n23 - x) < 0.5) then
                        motor.CancelAll(tabScroll)
                        if arg2 then
                            tabScroll.CanvasPosition = Vector2.new(n23, 0)
                            return
                        end
                        motor.Tween(tabScroll, { CanvasPosition = Vector2.new(n23, 0) }, 0.2, "Quad.Out")
                        return
                    end

                    return
                end

                return
            end

            if not (math.abs(tabScroll.CanvasPosition.X) > 0.5) then
                return
            end
            motor.CancelAll(tabScroll)
            if arg2 then
                tabScroll.CanvasPosition = Vector2.new(0, 0)
                return
            end
            motor.Tween(tabScroll, { CanvasPosition = Vector2.new(0, 0) }, 0.18, "Quad.Out")
        end)
    end

    index2.FadePage = function(arg)
        local pageCurtain = arg.PageCurtain

        if pageCurtain then
            motor.CancelAll(pageCurtain)
            pageCurtain.Visible = false
            pageCurtain.BackgroundTransparency = 1
        end
    end

    index2.PageOrder = function(arg, key)
        local v10 = arg.PageOwner[key]

        if v10 then
            for i, tab in ipairs(arg.Tabs) do
                if tab ~= v10 then
                    continue
                end
                return i
            end

            return 0
        end

        return 0
    end

    index2.HideAllPages = function(arg)
        for _, tab in ipairs(arg.Tabs) do
            tab.ScrollFrame.Visible = false
        end

        arg.SearchActiveFrame = nil
    end

    index2.HideOtherPages = function(arg, arg2)
        for _, tab in ipairs(arg.Tabs) do
            if tab.ScrollFrame ~= arg2 then
                tab.ScrollFrame.Visible = false
            end
        end
    end

    index2.ActivateScroll = function(arg, lastPage, arg2, arg3, arg4)
        if arg4 or arg.SearchActiveFrame ~= lastPage or not lastPage.Visible then
            local v10 = arg.PageOwner[lastPage]

            if not v10 then
                local v11, v12, v13 = ipairs(arg.Tabs)
                local exitTo

                for _, value in v11, v12, v13 do
                    if value.Button == arg2 then
                        v10 = value
                        break
                    end
                end

            end

            local searchActiveFrame = arg.SearchActiveFrame
            local v11

            if searchActiveFrame then
                v11 = arg.PageOwner[searchActiveFrame]

                if searchActiveFrame ~= lastPage and arg.OpenDropdown then
                    arg.OpenDropdown()
                end

                if searchActiveFrame ~= lastPage then
                    searchActiveFrame.Visible = false
                end
            else
                v11 = searchActiveFrame

                if searchActiveFrame ~= lastPage and arg.OpenDropdown then
                    arg.OpenDropdown()
                end
            end

            arg:HideOtherPages(lastPage, v10)

            if v11 and v11 ~= v10 and v11 ~= v10 then
                arg:PaintTab(v11, false, arg4)

                if arg.OnPageHidden then
                    pcall(arg.OnPageHidden, arg, v11)
                end
            end

            if v10 then
                arg:PaintTab(v10, true, arg4)
                v10.LastPage = lastPage
            end

            arg:MoveIndicator(arg2, arg4)
            local n15 = arg.PageBase[lastPage] or 0
            local flag3 = not arg4
            local flag4 = arg.Lite == true
            local n16 = 1

            if
                searchActiveFrame
                and searchActiveFrame ~= lastPage
                and arg:PageOrder(lastPage) < arg:PageOrder(searchActiveFrame)
            then
                n16 = -1
            end

            local flag5 = math.abs(lastPage.Position.X.Offset) <= 1

            if arg4 then
                motor.CancelAll(lastPage)
                lastPage.Position = UDim2.new(0, 0, 0, n15)
            elseif flag5 then
                if not flag3 then
                    motor.CancelAll(lastPage)
                    lastPage.Position = UDim2.new(0, 0, 0, n15)
                end
            else
                motor.CancelAll(lastPage)
                local udim2 = UDim2.new
                local n17

                if flag4 then
                    n17 = 16
                else
                    n17 = 48
                end

                lastPage.Position = udim2(0, n16 * n17, 0, n15)
            end

            lastPage.Visible = true

            if not arg4 then
                local tween = motor.Tween
                local tbl7 = { Position = UDim2.new(0, 0, 0, n15) }
                local n17

                if flag4 then
                    n17 = 0.24
                else
                    n17 = 0.5
                end

                tween(lastPage, tbl7, n17, "Quint.Out")
            end

            arg:RevealTab(arg2, arg4)
            arg.SearchActiveFrame = lastPage

            if arg.OnPageShown and v11 ~= v10 then
                pcall(arg.OnPageShown, arg, v10)
            end
        end
    end

    index2.OpenPage = function(arg, preSearchFrame, arg2)
        if arg.Minimized and arg.SetMinimized then
            arg.SetMinimized(false)
        end

        if arg.SearchMode then
            arg:ActivateScroll(preSearchFrame, arg2)
            arg.PreSearchFrame = preSearchFrame
            arg:RefreshSectionVisibility()
            return
        end

        if arg.SearchBox.Text ~= "" then
            arg.SearchBox.Text = ""
        end

        arg:ActivateScroll(preSearchFrame, arg2)
    end

    index2.RegisterSearchable = function(arg, guiObject, arg2, arg3, arg4)
        local tab = arg3.Section.Tab

        local tbl7 = {
            tabButton = tab.Button,
            scrollFrame = tab.ScrollFrame,
            sectionScroll = arg3.Section.Scroll,
            sectionFrame = arg3.Frame,
            elementFrame = guiObject,
            tabTitle = tab.Title,
            menuTitle = arg3.Title,
            SubMenuSelect = arg3.SubMenuSelect,
            title = arg2 or "",
            favKey = (tab.Title or "") .. "|" .. (arg3.Title or "") .. "|" .. (arg2 or ""),
        }

        table.insert(arg.SearchRegistry, tbl7)
        arg.Favorites.Entries[tbl7.favKey] = tbl7

        local function isPinned()
            for _, item in ipairs(arg.Favorites.List) do
                if item ~= tbl7.favKey then
                    continue
                end
                return true
            end

            return false
        end

        local TextButton
        local v10
        local v11
        local hovering = false
        local hovering2 = false
        local count = 0
        local flag3 = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
        local n15 = 0
        local v12
        local vector2
        local now
        local v13
        local v14

        if not arg.HoveredRows then
            arg.HoveredRows = {}
            local count2 = 0

            arg:Bind(UserInputService.InputEnded, function(input)
                if input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                count2 += 1
                local v15 = count2

                task.delay(2.5, function()
                    if v15 ~= count2 then
                        return
                    end

                    for k in pairs(arg.HoveredRows) do
                        k.ReleaseHover()
                    end
                end)
            end)
        end

        local function fn36(arg5)
            if TextButton then
                local v15 = arg:Theme()
                local v16 = isPinned()

                local function fn37(arg6, arg7)
                    if arg5 then
                        motor.Set(arg6, arg7)
                    else
                        motor.Tween(arg6, arg7, 0.16, "Quad.Out")
                    end

                    return 143460777
                end

                local v17 = TextButton
                local guiObject2 = {}
                local accent

                if v16 then
                    accent = v15.Accent or v15.Well
                else
                    accent = v15.Well
                end

                guiObject2.BackgroundColor3 = accent
                fn37(v17, guiObject2)
                local v18 = v10
                local guiObject3 = {}
                local onAccent

                if v16 then
                    onAccent = v15.OnAccent or v15.SubText
                else
                    onAccent = v15.SubText
                end

                guiObject3.ImageColor3 = onAccent
                fn37(v18, guiObject3)
                local v19 = v11
                local tbl8 = {}
                local accentLight

                if v16 then
                    accentLight = v15.AccentLight or v15.Line
                else
                    accentLight = v15.Line
                    tbl8.Color = accentLight
                    fn37(v19, tbl8)
                    return
                end

                tbl8.Color = accentLight
                fn37(v19, tbl8)
            end
        end

        local togglePin
        local fn37

        local function fn38()
            if TextButton then
                return
            end
            local v15 = arg:Theme()
            v11 = stroke(v15.Line, 0, 1)
            v11.Name = "Edge"

            TextButton = h("TextButton", {
                Name = "_PinChip",
                BackgroundColor3 = v15.Well,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = arg4 or UDim2.new(0, 18, 0, 0),
                Size = UDim2.new(0, 24, 0, 24),
                Visible = false,
                ZIndex = 60,
                Children = { corner(0, 1), v11 },
            }, guiObject)

            v10 = v3.icon(TextButton, v3.Icons.pin, 12, v15.SubText, {
                Name = "Icon",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0.51999998092651367, 0, 0.51999998092651367, 0),
                ZIndex = 61,
            })

            TextButton.MouseEnter:Connect(function()
                hovering2 = true
            end)

            TextButton.MouseLeave:Connect(function()
                hovering2 = false
                fn37()
            end)

            TextButton.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end
                n15 = tick() + 0.6
            end)

            TextButton.Activated:Connect(function()
                if not (tick() < n15) then
                    if flag3 then
                        return
                    end
                    togglePin()
                    return
                end
            end)

            fn36(true)
        end

        local v15

        local function fn39(size, arg5, key, arg6)
            if v15 then
                v15:Cancel()
            end

            v15 = motor.Tween(TextButton, { Size = size }, arg5, key, arg6)
        end

        local function fn40()
            if flag3 then
                return
            end
            fn38()
            if TextButton.Visible and TextButton.Size.X.Offset >= 24 then
                return
            end

            if not TextButton.Visible then
                fn36(true)
                TextButton.Size = UDim2.new(0, 8, 0, 8)
            end

            TextButton.Visible = true
            fn39(UDim2.new(0, 24, 0, 24), 0.24, "Back.Out")
        end

        local function fn41()
            if TextButton and TextButton.Visible then
                fn39(UDim2.new(0, 6, 0, 6), 0.12, "Quad.In", function()
                    if not TextButton or hovering or hovering2 then
                        return
                    end
                    TextButton.Visible = false
                end)
            end
        end

        fn37 = function()
            count += 1
            local v16 = count
            if hovering then
                fn40()
                return
            end

            if hovering2 then
                fn40()
                return
            end

            if TextButton and TextButton.Visible then
                task.delay(0.14, function()
                    if v16 ~= count then
                        return
                    end

                    if hovering or hovering2 then
                        return
                    end
                    fn41()
                end)
            end
        end

        togglePin = function()
            local list = arg.Favorites.List
            local v16, v17, v18 = ipairs(list)
            local v19
            local exitTo

            for _, value in v16, v17, v18 do
                if value ~= tbl7.favKey then
                    v19 = nil
                else
                    exitTo = 1
                    break
                end
            end

            if exitTo == 1 then
                local v20
                v19 = v20
            end

            if v19 then
                table.remove(list, v19)
                arg.Library:Notify(
                    { Title = "Favorites", Description = "Removed " .. (tbl7.title or ""), Icon = "pin" },
                    { Time = 2 }
                )
            else
                table.insert(list, tbl7.favKey)
                arg.Library:Notify(
                    { Title = "Favorites", Description = "Pinned " .. (tbl7.title or ""), Icon = "pin" },
                    { Time = 2 }
                )
            end

            arg.Save:Save("_favorites", list)

            if arg.Favorites.Refresh then
                arg.Favorites.Refresh()
            end

            fn40()
            fn36()
            fn37()
            local uiCorner = guiObject:FindFirstChildOfClass("UICorner")

            local tbl8 = {
                BackgroundColor3 = arg:Theme().Accent,
                BackgroundTransparency = 0.6,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 40,
            }

            local children = {}
            local offset, Frame

            if uiCorner then
                offset = uiCorner.CornerRadius.Offset or 8
            else
                offset = 8

                do
                    local values = table.pack(corner(offset))
                    table.move(values, 1, values.n, 1, children)
                end

                tbl8.Children = children
                Frame = h("Frame", tbl8, guiObject)

                motor.Tween(Frame, { BackgroundTransparency = 1 }, 0.5, "Quad.Out", function()
                    if Frame then
                        Frame:Destroy()
                    end
                end)

                return
            end

            do
                local values = table.pack(corner(offset))
                table.move(values, 1, values.n, 1, children)
            end

            tbl8.Children = children
            Frame = h("Frame", tbl8, guiObject)

            motor.Tween(Frame, { BackgroundTransparency = 1 }, 0.5, "Quad.Out", function()
                if Frame then
                    Frame:Destroy()
                end
            end)
        end

        tbl7.TogglePin = togglePin
        tbl7.IsPinned = isPinned

        if isPinned() and arg.Favorites.Refresh then
            arg.Favorites.Refresh()
        end

        tbl7.ReleaseHover = function()
            hovering = false
            hovering2 = false
            arg.HoveredRows[tbl7] = nil
            fn37()
        end

        guiObject.MouseEnter:Connect(function()
            hovering = true
            arg.HoveredRows[tbl7] = true
            fn37()
        end)

        guiObject.MouseLeave:Connect(function()
            hovering = false
            arg.HoveredRows[tbl7] = nil
            fn37()
        end)

        local function fn42(input)
            if input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            if v12 then
                if input.TouchId ~= v12.TouchId then
                    return
                end
                v12 = nil
                local now2 = tick()
                local vector22 = Vector2.new(input.Position.X, input.Position.Y)

                if input.UserInputState ~= Enum.UserInputState.Cancel then
                    if not (now2 - now > 0.45) then
                        if not ((vector22 - vector2).Magnitude > 14) then
                            if v13 then
                                if not (now2 - v13 <= 0.38) then
                                    v13 = now2
                                    v14 = vector22
                                    return
                                end

                                if not ((vector22 - v14).Magnitude <= 28) then
                                    v13 = now2
                                    v14 = vector22
                                else
                                    v13 = nil
                                    v14 = nil
                                    togglePin()
                                end

                                return
                            end

                            v13 = now2
                            v14 = vector22
                            return
                        end

                        v13 = nil
                        v14 = nil
                        return
                    end

                    v13 = nil
                    v14 = nil
                    return
                end

                v13 = nil
                v14 = nil
            end
        end

        guiObject.InputBegan:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton2 then
                if input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                if v12 then
                    v12 = nil
                    v13 = nil
                    v14 = nil
                    return
                end

                v12 = input
                vector2 = Vector2.new(input.Position.X, input.Position.Y)
                now = tick()

                input.Changed:Connect(function()
                    if input.UserInputState ~= Enum.UserInputState.End then
                        if input.UserInputState ~= Enum.UserInputState.Cancel then
                            return
                        end
                        fn42(input)
                        return
                    end

                    fn42(input)
                end)

                return
            end

            togglePin()
        end)

        guiObject.InputEnded:Connect(fn42)
        return tbl7
    end

    index2.RegisterStatic = function(arg, arg2)
        table.insert(arg.StaticElements, arg2)
        if arg.SearchMode then
            arg2.Visible = false
            return arg2
        end
        return arg2
    end

    index2.RefreshSectionVisibility = function(arg)
        local list = {}
        local tbl7 = {}

        for _, item in ipairs(arg.SearchRegistry) do
            if not tbl7[item.sectionScroll] then
                tbl7[item.sectionScroll] = true
                table.insert(list, item.sectionScroll)
            end
        end

        local searchActiveFrame = arg.SearchActiveFrame

        for _, item in ipairs(list) do
            if item ~= searchActiveFrame then
                local visible = false

                for _, child in ipairs(item:GetChildren()) do
                    if child.Name == "Section" then
                        local visible2 = false

                        for _, item2 in ipairs(arg.SearchRegistry) do
                            if
                                item2.sectionScroll == item
                                and item2.sectionFrame == child
                                and item2.elementFrame.Visible
                            then
                                visible2 = true
                                break
                            end
                        end

                        child.Visible = visible2

                        if visible2 then
                            visible = true
                        end
                    end
                end

                item.Visible = visible
            else
                item.Visible = true
            end
        end
    end

    index2.NavigateToSearchEntry = function(arg, arg2)
        if not arg2 then
            return
        end

        if arg2.SubMenuSelect then
            arg2.SubMenuSelect()
        end

        arg:ActivateScroll(arg2.scrollFrame, arg2.tabButton, nil, true)

        if arg.SearchMode then
            arg.PreSearchFrame = arg2.scrollFrame
        end

        arg2.elementFrame.Visible = true
        arg2.sectionFrame.Visible = true
        arg2.sectionScroll.Visible = true
        arg:RefreshSectionVisibility()

        task.defer(function()
            local elementFrame = arg2.elementFrame
            local sectionScroll = arg2.sectionScroll

            if elementFrame and elementFrame.Parent and sectionScroll and sectionScroll.Parent then
                local n15 = math.max(arg.UIScale.Scale, 0.01)
                local scrollFrame = arg2.scrollFrame

                if
                    scrollFrame
                    and scrollFrame.Parent
                    and scrollFrame.AbsoluteSize.X > 0
                    and sectionScroll.AbsoluteSize.X > 0
                then
                    local n16 = (sectionScroll.AbsolutePosition.X - scrollFrame.AbsolutePosition.X) / n15
                    local n17 = sectionScroll.AbsoluteSize.X / n15
                    local n18 = scrollFrame.AbsoluteSize.X / n15
                    local x = scrollFrame.CanvasPosition.X
                    local n19

                    if not (n16 < 0) then
                        if not (n18 < n16 + n17) then
                            n19 = x
                        else
                            n19 = math.max(0, x + n16 + n17 - n18)
                        end
                    else
                        n19 = math.max(0, x + n16)
                    end

                    if n19 ~= x then
                        motor.Tween(
                            scrollFrame,
                            { CanvasPosition = Vector2.new(n19, scrollFrame.CanvasPosition.Y) },
                            0.32,
                            "Quint.Out"
                        )
                    end
                end

                local n16 = math.max(
                    0,
                    (elementFrame.AbsolutePosition.Y - sectionScroll.AbsolutePosition.Y) / n15
                        + sectionScroll.CanvasPosition.Y
                        - 40
                )
                motor.Tween(sectionScroll, { CanvasPosition = Vector2.new(0, n16) }, 0.32, "Quint.Out")
                local v10 = arg:Theme()
                local uiCorner = elementFrame:FindFirstChildOfClass("UICorner")

                local tbl7 = {
                    BackgroundColor3 = v10.Accent,
                    BackgroundTransparency = 0.6,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 50,
                }

                local children = {}
                local offset, Frame

                if uiCorner then
                    offset = uiCorner.CornerRadius.Offset or 8
                else
                    offset = 8

                    do
                        local values = table.pack(corner(offset))
                        table.move(values, 1, values.n, 1, children)
                    end

                    tbl7.Children = children
                    Frame = h("Frame", tbl7, elementFrame)

                    motor.Tween(Frame, { BackgroundTransparency = 1 }, 0.9, "Quad.Out", function()
                        if Frame then
                            Frame:Destroy()
                        end
                    end)

                    return
                end

                do
                    local values = table.pack(corner(offset))
                    table.move(values, 1, values.n, 1, children)
                end

                tbl7.Children = children
                Frame = h("Frame", tbl7, elementFrame)

                motor.Tween(Frame, { BackgroundTransparency = 1 }, 0.9, "Quad.Out", function()
                    if Frame then
                        Frame:Destroy()
                    end
                end)
            end
        end)
    end

    index2.SetupToggle = function(arg)
        local tbl7 = { on = false, moved = false, start = nil, origin = nil, input = nil }
        local n15

        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
            n15 = 16
        else
            n15 = 8
        end

        local function fn36()
            local toggleUIScale = arg.ToggleUIScale
            local scale

            if toggleUIScale and toggleUIScale.Scale > 0 then
                scale = toggleUIScale.Scale or 1
            else
                scale = 1
                return arg.ToggleClose.Size.X.Offset * scale
            end

            return arg.ToggleClose.Size.X.Offset * scale
        end

        local function clampToggle()
            if arg.ToggleClose then
                local position = arg.ToggleClose.Position
                if position.X.Scale ~= 0 then
                    return
                end

                if position.Y.Scale ~= 0 then
                    return
                end
                local viewport = arg:GetViewport()
                local v10 = fn36()
                local offset = position.X.Offset
                local offset2 = position.Y.Offset
                local n16 = math.clamp(offset, 4, math.max(4, viewport.X - v10 - 4))
                local n17 = math.clamp(offset2, 4, math.max(4, viewport.Y - v10 - 4))

                if n16 ~= offset or n17 ~= offset2 then
                    arg.ToggleClose.Position = UDim2.fromOffset(n16, n17)
                end
            end
        end

        arg.ClampToggle = clampToggle

        local function fn37()
            local absolutePosition = arg.ToggleClose.AbsolutePosition
            arg.ToggleClose.Position = UDim2.fromOffset(absolutePosition.X, absolutePosition.Y)
            clampToggle()
        end

        arg.ToggleLogo.InputBegan:Connect(function(input)
            if tbl7.on then
                return
            end

            if
                input.UserInputType ~= Enum.UserInputType.MouseButton1
                and input.UserInputType ~= Enum.UserInputType.Touch
            then
                return
            end
            tbl7.on = true
            tbl7.input = input
            tbl7.moved = false
            tbl7.start = Vector2.new(input.Position.X, input.Position.Y)
            fn37()
            tbl7.origin = arg.ToggleClose.Position
        end)

        arg:Bind(UserInputService.InputChanged, function(input)
            if tbl7.on and tbl7.start and tbl7.origin and tbl7.input then
                local n16, viewport, v10, n17, n18

                if input ~= tbl7.input then
                    if
                        tbl7.input.UserInputType == Enum.UserInputType.MouseButton1
                        and input.UserInputType == Enum.UserInputType.MouseMovement
                    then
                        n16 = Vector2.new(input.Position.X, input.Position.Y) - tbl7.start

                        if not tbl7.moved and n15 < n16.Magnitude then
                            tbl7.moved = true
                        end

                        if tbl7.moved then
                            viewport = arg:GetViewport()
                            v10 = fn36()
                            n17 = math.clamp(tbl7.origin.X.Offset + n16.X, 4, math.max(4, viewport.X - v10 - 4))
                            n18 = math.clamp(tbl7.origin.Y.Offset + n16.Y, 4, math.max(4, viewport.Y - v10 - 4))
                            arg.ToggleClose.Position = UDim2.fromOffset(n17, n18)
                        end
                    end
                else
                    n16 = Vector2.new(input.Position.X, input.Position.Y) - tbl7.start

                    if not tbl7.moved and n15 < n16.Magnitude then
                        tbl7.moved = true
                    end

                    if tbl7.moved then
                        viewport = arg:GetViewport()
                        v10 = fn36()
                        n17 = math.clamp(tbl7.origin.X.Offset + n16.X, 4, math.max(4, viewport.X - v10 - 4))
                        n18 = math.clamp(tbl7.origin.Y.Offset + n16.Y, 4, math.max(4, viewport.Y - v10 - 4))
                        arg.ToggleClose.Position = UDim2.fromOffset(n17, n18)
                    end
                end
            end
        end)

        arg:Bind(UserInputService.InputEnded, function(input)
            if tbl7.on then
                if
                    input ~= tbl7.input
                    and input.UserInputType ~= Enum.UserInputType.MouseButton1
                    and input.UserInputType ~= Enum.UserInputType.Touch
                then
                    return
                end
                tbl7.on = false
                tbl7.input = nil
                tbl7.start = nil
                tbl7.origin = nil
                clampToggle()

                task.delay(0.12, function()
                    tbl7.moved = false
                end)
            end
        end)

        arg.UIKeybindCode = Enum.KeyCode.RightControl
        arg.UIKeybindListening = false
        arg.Save:RegisterKey("_opt_UIKeybind")
        local optUIKeybind = arg.Save:Get("_opt_UIKeybind", "RightControl")
        local uiKeybindCode = fn13(Enum.KeyCode, optUIKeybind)

        if uiKeybindCode then
            arg.UIKeybindCode = uiKeybindCode
        end

        arg:Bind(UserInputService.InputBegan, function(input)
            if input.UserInputType ~= Enum.UserInputType.Keyboard then
                return
            end

            if input.KeyCode ~= Enum.KeyCode.Unknown then
                if arg.UIKeybindListening then
                    arg.UIKeybindCode = input.KeyCode
                    arg.Save:Save("_opt_UIKeybind", input.KeyCode.Name)
                    arg.UIKeybindListening = false
                    if arg.KeybindValueLabel then
                        arg.KeybindValueLabel.Text = input.KeyCode.Name
                        return
                    end
                    return
                end

                if UserInputService:GetFocusedTextBox() then
                    return
                end

                if input.KeyCode ~= arg.UIKeybindCode then
                    return
                end
                arg:ToggleUI()
            end
        end)

        local n16 = 0

        arg.ToggleLogo.Activated:Connect(function()
            if tbl7.moved then
                return
            end
            local now = tick()

            if not (now - n16 < 0.22) then
                n16 = now
                local togglePulseScale = arg.TogglePulseScale

                if togglePulseScale then
                    motor.CancelAll(togglePulseScale)
                    togglePulseScale.Scale = 1

                    local function fn38()
                        if togglePulseScale.Parent and not arg.Cleaned then
                            motor.Tween(togglePulseScale, { Scale = 1 }, 0.2, "Back.Out")
                        end
                    end

                    motor.Tween(togglePulseScale, { Scale = 0.9 }, 0.1, "Quad.Out", fn38)
                end

                arg:ToggleUI()
                return
            end
        end)
    end

    index2.ToggleUI = function(arg, uiVisible)
        if uiVisible == nil then
            uiVisible = not arg.UIVisible
        end

        if uiVisible == arg.UIVisible then
            return
        end
        arg.ToggleTransitionToken = (arg.ToggleTransitionToken or 0) + 1
        local toggleTransitionToken = arg.ToggleTransitionToken
        arg.UIVisible = uiVisible

        if not uiVisible then
            if arg.StopIntro then
                arg:StopIntro()
            end

            if arg.OpenScan then
                motor.CancelAll(arg.OpenScan)
                arg.OpenScan.Visible = false
            end

            if arg.OpenDropdown then
                arg.OpenDropdown()
            end
        end

        arg.ToggleClose.Visible = true
        arg.ToggleLogo.Visible = true

        if uiVisible then
            if arg.CloseBodyRestPosition then
                motor.CancelAll(arg.Body)
                arg.Body.Position = arg.CloseBodyRestPosition
                arg.CloseBodyRestPosition = nil
            end

            arg.Body.Visible = false
            arg:ClampBody()
            arg:Reveal(true, toggleTransitionToken)
            return
        end

        if arg.Lite or arg.Minimized or arg.Minimizing then
            motor.CancelAll(arg.Body)
            motor.CancelAll(arg.Curtain)
            arg.Curtain.Visible = false
            arg.Body.Visible = false
            return
        end

        motor.Finish(arg.Body)
        arg:SealIntro()
        local position = arg.Body.Position
        arg.CloseBodyRestPosition = position
        local udim2 = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset + 16)
        motor.CancelAll(arg.Curtain)
        arg.Curtain.BackgroundTransparency = 1
        arg.Curtain.Visible = true
        motor.Tween(arg.Body, { Position = udim2 }, 0.22, "Quint.In")

        motor.Tween(arg.Curtain, { BackgroundTransparency = 0 }, 0.22, "Sine.In", function()
            if toggleTransitionToken ~= arg.ToggleTransitionToken then
                return
            end

            if not arg.UIVisible then
                arg.Body.Visible = false
                arg.Body.Position = position
            end

            arg.Curtain.Visible = false
        end)
    end

    local function fn36(color)
        if not (v.contrast(Color3.new(1, 1, 1), color) >= 3) then
            return Color3.fromRGB(12, 12, 18)
        end
        return Color3.new(1, 1, 1)
    end

    local function fn37(arg, arg2, text, arg3)
        local guiObject = arg3 or {}
        local v10 = arg:Theme()
        local str2 = guiObject.Kind or "primary"
        local size = guiObject.Size or UDim2.new(1, 0, 0, 44)
        local name = guiObject.Name or "ActionButton"
        local radius = guiObject.Radius or v.Radius.Tile

        if str2 ~= "quiet" then
            local Frame = h("Frame", {
                Name = name .. "Slot",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = size,
                Position = guiObject.Position,
                AnchorPoint = guiObject.Anchor,
                LayoutOrder = guiObject.Order or 0,
            }, arg2)

            local Frame2 = h("Frame", {
                Name = "Face",
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 1,
                Children = { corner(radius) },
            }, Frame)

            if str2 ~= "danger" then
                v3.tone(Frame2, v10.Accent, v10.AccentMid, 90)
            else
                v3.tone(Frame2, v10.Bad, v.mix(v10.Bad, Color3.new(0, 0, 0), 0.25), 90)
            end

            local guiObject2 = {
                Name = name,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                Text = text,
                Font = Enum.Font.GothamBold,
                TextSize = guiObject.TextSize or 14,
                AutoButtonColor = false,
                ZIndex = 2,
            }

            local onAccent, TextButton

            if str2 ~= "danger" then
                onAccent = v10.OnAccent
            else
                onAccent = v10.Text

                if not onAccent then
                    onAccent = v10.OnAccent
                    guiObject2.TextColor3 = onAccent
                    guiObject2.Children = { corner(radius) }
                    TextButton = h("TextButton", guiObject2, Frame)
                    tRegister(TextButton, text)
                    return TextButton
                end
            end

            guiObject2.TextColor3 = onAccent
            guiObject2.Children = { corner(radius) }
            TextButton = h("TextButton", guiObject2, Frame)
            tRegister(TextButton, text)
            return TextButton
        end

        local TextButton = h("TextButton", {
            Name = name,
            BackgroundColor3 = v10[guiObject.Fill or "Tile"],
            BorderSizePixel = 0,
            Size = size,
            Position = guiObject.Position,
            AnchorPoint = guiObject.Anchor,
            Text = text,
            Font = Enum.Font.GothamBold,
            TextSize = guiObject.TextSize or 14,
            TextColor3 = v10[guiObject.TextRole or "SubText"],
            AutoButtonColor = false,
            LayoutOrder = guiObject.Order or 0,
            Children = { corner(radius) },
        }, arg2)

        tRegister(TextButton, text)
        return TextButton
    end

    local function fn38(arg, guiObject, text2, arg2)
        local v10 = arg:Theme()
        local ink = arg2.Ink or "SubText"

        local TextButton = h("TextButton", {
            Name = arg2.Name,
            BackgroundColor3 = v10.Well,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = text2,
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            TextColor3 = v10[ink],
            LayoutOrder = arg2.Order or 0,
            AnchorPoint = arg2.Anchor,
            Position = arg2.Position,
            Size = UDim2.fromOffset(arg2.Width, 30),
            Children = { corner(v.Radius.Chip) },
        }, guiObject)

        tRegister(TextButton, text2)
        local tbl7 = { Armed = false }
        local count = 0
        local v11 = text2

        local function fn39(arg3)
            local v12 = arg:Theme()
            local well = v12.Well
            local text = v12[ink]

            if tbl7.Armed then
                well = v.mix(v12.Bad, Color3.new(0, 0, 0), 0.25)
                text = v12.Text
            end

            motor.Tween(TextButton, { BackgroundColor3 = well, TextColor3 = text }, arg3, "Quad.Out")
        end

        tbl7.Disarm = function()
            if tbl7.Armed then
                tbl7.Armed = false
                count += 1

                if TextButton.Parent then
                    TextButton.Text = v11
                    fn39(0.18)
                end
            end
        end

        TextButton.Activated:Connect(function()
            if arg2.Confirm and not tbl7.Armed then
                local text = TextButton.Text
                tbl7.Armed = true
                v11 = text
                count += 1
                local v12 = count
                TextButton.Text = arg2.Confirm
                fn39(0.12)

                task.delay(3, function()
                    if tbl7.Armed and count == v12 then
                        tbl7.Disarm()
                    end
                end)

                return
            end

            tbl7.Disarm()
            arg2.OnClick()
        end)

        return TextButton, tbl7
    end

    index2.SetupWindowButtons = function(object)
        local radius = v.Radius
        local flag3 = false
        local flag4 = false
        local v10

        local function fn39()
            if object.OpenDropdown then
                object.OpenDropdown()
            end

            if object.CloseCredits and object.CreditsOpen and object.CreditsOpen() then
                object.CloseCredits()
            end

            if object.CloseSettings and object.SettingsOpen and object.SettingsOpen() then
                object.CloseSettings()
            end

            if object.CloseSaveManager and object.SaveManagerOpen and object.SaveManagerOpen() then
                object.CloseSaveManager()
            end

            if object.CloseNoticeCenter and object.NoticeCenterOpen and object.NoticeCenterOpen() then
                object.CloseNoticeCenter()
            end

            if object.SweepStaleOverlays then
                object:SweepStaleOverlays()
            end
        end

        object.FitPills = function()
            local n15 = 0

            for _, item in ipairs({ object.FpsLabel, object.PingLabel }) do
                if item then
                    local str2

                    if item == object.PingLabel then
                        str2 = "9999 ms"
                    else
                        str2 = "999 FPS"
                    end

                    local n16 = math.max(
                        fn35(item.Text or "", item.TextSize or 12, item.Font),
                        fn35(str2, item.TextSize or 12, item.Font)
                    )
                    n15 = math.max(n15, math.ceil(n16) + 20)
                end
            end

            local n16 = math.clamp(n15, 52, 88)

            for _, child in ipairs(object.StatsPills:GetChildren()) do
                if child:IsA("Frame") and child:GetAttribute("PillFor") then
                    child.Size = UDim2.fromOffset(n16, 24)
                end
            end

            object.StatsPills.Size = UDim2.fromOffset(n16 * 2 + (object.StatsPillsGap or 8), 24)
        end

        local function fn40(fps, ping)
            local v11 = object:Theme()
            local text = string.format("%d FPS", math.floor(fps + 0.5))
            local bad

            if not (fps >= 50) then
                if not (fps >= 30) then
                    bad = v11.Bad
                else
                    bad = v11.Warn or v11.Bad
                end
            else
                bad = v11.Good

                if not bad then
                    if not (fps >= 30) then
                        bad = v11.Bad
                    else
                        bad = v11.Warn or v11.Bad
                    end
                end
            end

            local text2 = string.format("%d ms", math.floor(ping + 0.5))
            local bad2

            if not (ping <= 80) then
                if not (ping <= 160) then
                    bad2 = v11.Bad
                else
                    bad2 = v11.Warn or v11.Bad
                end
            else
                bad2 = v11.Good

                if not bad2 then
                    if not (ping <= 160) then
                        bad2 = v11.Bad
                    else
                        bad2 = v11.Warn or v11.Bad
                    end
                end
            end

            if object.FpsLabel.Text ~= text then
                object.FpsLabel.Text = text
            end

            if object.FpsLabel.TextColor3 ~= bad then
                object.FpsLabel.TextColor3 = bad
            end

            if object.PingLabel.Text ~= text2 then
                object.PingLabel.Text = text2
            end

            if object.PingLabel.TextColor3 ~= bad2 then
                object.PingLabel.TextColor3 = bad2
            end
        end

        table.insert(object.ThemeHooks, function()
            if object.Minimized and object.Perf then
                fn40(object.Perf.fps, object.Perf.ping)
            end
        end)

        local function fn41(minimized)
            flag4 = false
            object.Minimizing = false

            if minimized then
                object.MainContainer.Visible = false
                if object.Body then
                    object.Body.Size = UDim2.fromOffset(object.MiniW, object.HeaderH)
                    return
                end
                return
            end

            object.Body.ClipsDescendants = false
        end

        local function fn42(minimized)
            if minimized ~= flag3 then
                if flag4 then
                    return
                end
                flag4 = true
                object.Minimizing = true
                flag3 = minimized
                object.Minimized = minimized
                local minimizeIcon = object.MinimizeIcon
                local maximize

                if minimized then
                    maximize = v3.Icons.maximize or v3.Icons.minus
                else
                    maximize = v3.Icons.minus
                end

                minimizeIcon.Image = maximize

                if object.HideSearchPanel then
                    object.HideSearchPanel()
                end

                if minimized then
                    if object.Intro and object.Intro.Visible then
                        object:StopIntro()
                    end

                    fn39()
                    v10 = object:SubscribePerf(fn40)
                elseif v10 then
                    v10()
                    v10 = nil
                end

                object:RefreshHeader()
                object:SweepStaleOverlays()

                if minimized and object.LayoutMinBar then
                    object:LayoutMinBar()
                end

                local n15 = math.max(object.UIScale.Scale, 0.01)
                local n16

                if minimized then
                    n16 = -1
                else
                    n16 = 1
                end

                local n17 = (object.BaseW - object.MiniW) / 2 * n15 * n16
                local n18 = (object.BaseH - object.HeaderH) / 2 * n15 * n16
                local position = object.Body.Position
                object.Body.ClipsDescendants = true

                if not minimized then
                    object.MainContainer.Visible = true
                end

                local tween = motor.Tween
                local body = object.Body
                local tbl7 = {}
                local udim2

                if minimized then
                    udim2 = UDim2.fromOffset(object.MiniW, object.HeaderH)
                        or UDim2.fromOffset(object.BaseW, object.BaseH)
                else
                    udim2 = UDim2.fromOffset(object.BaseW, object.BaseH)
                end

                tbl7.Size = udim2
                tbl7.Position =
                    UDim2.new(position.X.Scale, position.X.Offset + n17, position.Y.Scale, position.Y.Offset + n18)
                local n19

                if minimized then
                    n19 = 0.3
                else
                    n19 = 0.34
                end

                tween(body, tbl7, n19, "Quint.Out", function()
                    fn41(minimized)
                end)

                task.delay(0.45, function()
                    if flag4 then
                        fn41(minimized)
                    end
                end)
            end
        end

        object.SetMinimized = function(arg, arg2)
            if arg ~= object then
                arg2 = arg

                if arg2 == nil then
                    arg2 = not flag3
                end
            elseif arg2 == nil then
                arg2 = not flag3
                fn42(arg2 == true)
                return
            end

            fn42(arg2 == true)
        end

        object.MinimizeButton.Activated:Connect(function()
            fn42(not flag3)
        end)

        local v11 = object:Theme()

        local Frame = h("Frame", {
            Name = "BlurOverlay",
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Visible = false,
            Active = true,
            ZIndex = 40,
            Children = {
                corner(radius.Window),
                h("TextButton", {
                    Name = "ClickBlocker",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    ZIndex = 40,
                }),
            },
        }, object.Body)

        local Frame2 = h("Frame", {
            Name = "ConfirmDialog",
            BackgroundColor3 = v11.Body,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 340, 0, 180),
            Visible = false,
            Active = true,
            ZIndex = 41,
            Children = { corner(radius.Window) },
        }, Frame)

        tLabel("Are you sure?", {
            Anchor = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 28),
            Size = UDim2.new(1, -48, 0, 22),
            Font = Enum.Font.GothamBold,
            TextSize = 17,
            Color = v11.Text,
            Align = Enum.TextXAlignment.Center,
            ZIndex = 42,
            Parent = Frame2,
        })

        tLabel("Close and destroy interface?", {
            Anchor = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 58),
            Size = UDim2.new(1, -48, 0, 18),
            Font = Enum.Font.Gotham,
            TextSize = 13,
            Color = v11.SubText,
            Align = Enum.TextXAlignment.Center,
            ZIndex = 42,
            Parent = Frame2,
        })

        local yes = fn37(object, Frame2, "Yes", {
            Kind = "danger",
            Name = "ConfirmButton",
            Anchor = Vector2.new(0, 1),
            Position = UDim2.new(0, 24, 1, -24),
            Size = UDim2.new(0.5, -30, 0, 40),
        })

        local no = fn37(object, Frame2, "No", {
            Kind = "quiet",
            Name = "CancelButton",
            Anchor = Vector2.new(1, 1),
            Position = UDim2.new(1, -24, 1, -24),
            Size = UDim2.new(0.5, -30, 0, 40),
        })

        yes.Parent.ZIndex = 42
        no.ZIndex = 42

        local function fn43(visible)
            Frame.Visible = visible
            Frame2.Visible = visible

            if visible then
                motor.CancelAll(Frame2)
                Frame2.Position = UDim2.new(0.5, 0, 0.5, 16)
                motor.Tween(Frame2, { Position = UDim2.new(0.5, 0, 0.5, 0) }, 0.26, "Quint.Out")
            end
        end

        object.CloseButton.Activated:Connect(function()
            if flag3 then
                fn42(false)
            end

            fn39()
            fn43(true)
        end)

        yes.Activated:Connect(function()
            fn43(false)
            object:DestroyWithSticker()
        end)

        no.Activated:Connect(function()
            fn43(false)
        end)

        object:InitOptions()

        local lazyOverlay, v12, v13, openCredits, closeCredits, creditsOpen = object:MakeLazyOverlay(
            "Credits",
            v3.Icons.users,
            460,
            440,
            nil,
            function(arg)
                object:BuildCredits(arg)
            end,
            "The people behind this script",
            { Ripple = true }
        )

        object.OpenCredits = openCredits
        object.CloseCredits = closeCredits
        object.CreditsOpen = creditsOpen

        local lazyOverlay2, v14, v15, openSettings, closeSettings, settingsOpen = object:MakeLazyOverlay(
            "Settings",
            v3.Icons.settings,
            500,
            480,
            nil,
            function(arg)
                object:BuildSettings(arg)
            end,
            "Interface, themes and performance"
        )

        object.OpenSettings = openSettings
        object.CloseSettings = closeSettings
        object.SettingsOpen = settingsOpen

        local lazyOverlay3, v16, v17, openNoticeCenter, closeNoticeCenter, noticeCenterOpen = object:MakeLazyOverlay(
            "Notifications",
            v3.Icons.bell,
            520,
            500,
            nil,
            function(arg)
                object:BuildNotificationCenter(arg)
            end,
            "Everything the script has told you"
        )

        object.OpenNoticeCenter = openNoticeCenter
        object.CloseNoticeCenter = closeNoticeCenter
        object.NoticeCenterOpen = noticeCenterOpen

        local lazyOverlay4, v18, v19, openSaveManager, closeSaveManager, saveManagerOpen = object:MakeLazyOverlay(
            "Save Manager",
            v3.Icons.save,
            540,
            500,
            nil,
            function(arg)
                object:BuildSaveManager(arg)
            end,
            "Keep and restore your configurations"
        )

        object.OpenSaveManager = openSaveManager
        object.CloseSaveManager = closeSaveManager
        object.SaveManagerOpen = saveManagerOpen

        local function fn44(arg)
            if flag3 then
                fn42(false)
                task.delay(0.4, arg)
                return
            end

            arg()
        end

        local tbl7 = {
            Credits = { openCredits, closeCredits, creditsOpen },
            Settings = { openSettings, closeSettings, settingsOpen },
            Saves = { openSaveManager, closeSaveManager, saveManagerOpen },
            Notices = { openNoticeCenter, closeNoticeCenter, noticeCenterOpen },
        }

        local function fn45(key)
            if object.OpenDropdown then
                object.OpenDropdown()
            end

            for k, value in pairs(tbl7) do
                if k ~= key and value[3]() then
                    value[2]()
                end
            end

            tbl7[key][1]()
            if key ~= "Notices" then
                return
            end

            task.delay(0.5, function()
                object.Library.Notifications:MarkAllRead()
            end)
        end

        object.CreditsBtn.Activated:Connect(function()
            fn44(function()
                fn45("Credits")
            end)
        end)

        object.SettingsBtn.Activated:Connect(function()
            fn44(function()
                fn45("Settings")
            end)
        end)

        if object.NoticeBtn then
            object.NoticeBtn.Activated:Connect(function()
                fn44(function()
                    fn45("Notices")
                end)
            end)
        end

        object.SaveManagerBtn.Activated:Connect(function()
            fn44(function()
                fn45("Saves")

                if object.RefreshSaveManager then
                    object:RefreshSaveManager()
                end
            end)
        end)
    end

    index2.BuildNotificationCenter = function(arg, arg2)
        local v10 = arg
        local v11 = arg:Theme()
        local radius = v.Radius
        local TextService2 = game:GetService("TextService")
        local count = 0

        local function fn39()
            count += 1
            return 286264821, count
        end

        local str2 = "all"
        local enabled = v10.Save:Get("_opt_NoticeList", false) == true
        local fn40
        local parent = v3.card(arg, arg2, { Name = "NoticeBar", Height = 44, Order = table.pack(fn39())[2] })
        local n15 = 497763161

        local function fn41(name, key, arg3, arg4, arg5, arg6, arg7)
            local button = { Name = name }
            local accent

            if arg5 then
                accent = v11.Accent or v11.Tile
            else
                accent = v11.Tile
            end

            button.BackgroundColor3 = accent
            button.BorderSizePixel = 0
            button.AutoButtonColor = false
            button.Text = ""
            local vector2

            if arg7 then
                vector2 = Vector2.new(1, 0.5)
            else
                vector2 = Vector2.new(0, 0.5)
            end

            button.AnchorPoint = vector2
            local udim2

            if arg7 then
                udim2 = UDim2.new(1, -arg3, 0.5, 0) or UDim2.new(0, arg3, 0.5, 0)
            else
                udim2 = UDim2.new(0, arg3, 0.5, 0)
            end

            button.Position = udim2
            button.Size = UDim2.fromOffset(arg4, 30)
            button.ZIndex = 4
            button.Children = { corner(radius.Chip) }
            local TextButton = h("TextButton", button, parent)
            local label = v2.label
            local guiObject = { Size = UDim2.new(1, 0, 1, 0), Font = Enum.Font.GothamBold, TextSize = 12 }
            local onAccent

            if arg5 then
                onAccent = v11.OnAccent or v11.SubText
            else
                onAccent = v11.SubText
                guiObject.Color = onAccent
                guiObject.Align = Enum.TextXAlignment.Center
                guiObject.Truncate = true
                guiObject.ZIndex = 5
                guiObject.Parent = TextButton
                label(key, guiObject)
                v3.ripple(TextButton)
                TextButton.Activated:Connect(arg6)
                n15 = 497763160
                return 450241595, TextButton
            end

            guiObject.Color = onAccent
            guiObject.Align = Enum.TextXAlignment.Center
            guiObject.Truncate = true
            guiObject.ZIndex = 5
            guiObject.Parent = TextButton
            label(key, guiObject)
            v3.ripple(TextButton)
            TextButton.Activated:Connect(arg6)
            n15 = 497763160
            return 450241595, TextButton
        end

        local v12 = v2.label("", {
            Name = "NoticeCount",
            Position = UDim2.new(0, 14, 0, 0),
            Size = UDim2.new(0, 220, 0, 44),
            Font = Enum.Font.GothamMedium,
            TextSize = 12,
            Color = v11.Mute,
            Align = Enum.TextXAlignment.Left,
            Truncate = true,
            ZIndex = 4,
            Parent = parent,
        })

        fn41("ClearAll", "CLEAR ALL", 14, 96, false, function()
            v10.Library.Notifications:ClearLog()
        end, true)

        local TextButton = h("TextButton", {
            Name = "EnableList",
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -122, 0.5, 0),
            Size = UDim2.new(0, 84, 0, 30),
            ZIndex = 5,
        }, parent)

        local Enable
        local Frame
        local v13
        local v14

        local function fn42(visible, arg3)
            local v15 = v10:Theme()
            local guiObject = {}
            local text

            if visible then
                text = v15.Text or v15.SubText
            else
                text = v15.SubText
            end

            guiObject.TextColor3 = text

            if arg3 ~= false then
                motor.Tween(Enable, guiObject, 0.16, "Quad.Out")
            else
                motor.Set(Enable, guiObject)
            end

            local guiObject2 = Frame
            local accent

            if visible then
                accent = v15.Accent or v15.Track
            else
                accent = v15.Track
            end

            guiObject2.BackgroundColor3 = accent
            v14.Visible = visible
            local v16 = v13
            local accent2

            if visible then
                accent2 = v15.Accent or v15.Line
            else
                accent2 = v15.Line
            end

            v16.Color = accent2
            local v17 = v13
            local transparency

            if visible then
                transparency = 0
            else
                transparency = 0.45
            end

            v17.Transparency = transparency
        end

        local guiObject = { Name = "Box" }
        local accent

        if enabled then
            accent = v11.Accent or v11.Track
        else
            accent = v11.Track
        end

        guiObject.BackgroundColor3 = accent
        guiObject.BorderSizePixel = 0
        guiObject.AnchorPoint = Vector2.new(0, 0.5)
        guiObject.Position = UDim2.new(0, 2, 0.5, 0)
        guiObject.Size = UDim2.new(0, 18, 0, 18)
        guiObject.ZIndex = 5
        guiObject.Children = { corner(radius.Small) }
        Frame = h("Frame", guiObject, TextButton)
        local accent2, n16

        if enabled then
            accent2 = v11.Accent

            if accent2 then
                n16 = 0
            else
                accent2 = v11.Line

                if enabled then
                    n16 = 0
                else
                    n16 = 0.45
                end
            end
        else
            accent2 = v11.Line

            if enabled then
                n16 = 0
            else
                n16 = 0.45
            end
        end

        v13 = stroke(accent2, n16, 1)
        v13.Parent = Frame

        v14 = v3.icon(Frame, v3.Icons.check, 14, v11.OnAccent, {
            Name = "Check",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Visible = enabled,
            ZIndex = 6,
        })

        Enable = v2.label("Enable", {
            Name = "Label",
            Position = UDim2.new(0, 26, 0, 0),
            Size = UDim2.new(1, -26, 1, 0),
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            Color = v11.Text,
            Align = Enum.TextXAlignment.Left,
            Truncate = true,
            ZIndex = 5,
            Parent = TextButton,
        })

        fn42(enabled, false)

        TextButton.Activated:Connect(function()
            enabled = not enabled
            v10.Save:ElementSave("_opt_NoticeList", enabled)
            v10.Library.Notifications:SetEnabled(enabled)
            fn42(enabled)
            fn40()
        end)

        v10.Library.Notifications.Enabled = enabled
        local v15 = v3.card(arg, arg2, { Name = "NoticeFilters", Height = 46, Order = table.pack(fn39())[2] })
        local tbl7 = {}

        local function fn43()
            for k, value in pairs(tbl7) do
                local flag3 = k == str2
                local tween = motor.Tween
                local frame = value.Frame
                local guiObject2 = {}
                local accent3

                if flag3 then
                    accent3 = v11.Accent or v11.Track
                else
                    accent3 = v11.Track
                end

                guiObject2.BackgroundColor3 = accent3
                tween(frame, guiObject2, 0.18, "Quad.Out")
                local tween2 = motor.Tween
                local label = value.Label
                local guiObject3 = {}
                local onAccent

                if flag3 then
                    onAccent = v11.OnAccent or v11.SubText
                else
                    onAccent = v11.SubText
                    guiObject3.TextColor3 = onAccent
                    tween2(label, guiObject3, 0.18, "Quad.Out")
                    continue
                end

                guiObject3.TextColor3 = onAccent
                tween2(label, guiObject3, 0.18, "Quad.Out")
            end
        end

        local v16, v17, v18 = ipairs({
            { "all", "All" },
            { "success", "Success" },
            { "warning", "Warning" },
            { "error", "Error" },
            { "info", "Info" },
        })

        local n17 = 12

        for _, value in v16, v17, v18 do
            local v19 = value[1]
            local v20 = value[2]
            local n18 = math.max(
                52,
                math.floor(TextService2:GetTextSize(v20, 12, Enum.Font.GothamBold, Vector2.new(400, 40)).X) + 22
            )

            local TextButton2 = h("TextButton", {
                Name = "Chip_" .. v19,
                BackgroundColor3 = v11.Track,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, n17, 0.5, 0),
                Size = UDim2.fromOffset(n18, 28),
                ZIndex = 4,
                Children = { corner(radius.Small) },
            }, v15)

            local label = v2.label(v20, {
                Size = UDim2.new(1, 0, 1, 0),
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                Color = v11.SubText,
                Align = Enum.TextXAlignment.Center,
                Truncate = true,
                ZIndex = 5,
                Parent = TextButton2,
            })

            v3.ripple(TextButton2)

            TextButton2.Activated:Connect(function()
                str2 = v19
                fn43()
                fn40()
            end)

            tbl7[v19] = { Frame = TextButton2, Label = label }
            n17 = n17 + n18 + 6
        end

        fn43()

        local Frame2 = h("Frame", {
            Name = "NoticeList",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = table.pack(fn39())[2],
            Children = { h("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }) },
        }, arg2)

        local v19 = v2.label("", {
            Name = "Empty",
            Size = UDim2.new(1, 0, 0, 120),
            Font = Enum.Font.GothamMedium,
            TextSize = 13,
            Color = v11.Mute,
            Align = Enum.TextXAlignment.Center,
            TextWrapped = true,
            ZIndex = 3,
            LayoutOrder = 1,
            Parent = Frame2,
        })

        v19.Visible = false

        local function fn44(at)
            local n18 = os.time() - (tonumber(at) or os.time())

            if not (n18 < 5) then
                if not (n18 < 60) then
                    if not (n18 < 3600) then
                        if not (n18 < 86400) then
                            return math.floor(n18 / 86400) .. "d ago"
                        end
                        return math.floor(n18 / 3600) .. "h ago"
                    end

                    return math.floor(n18 / 60) .. "m ago"
                end

                return n18 .. "s ago"
            end

            return "just now"
        end

        local tbl8 = { success = "Good", warning = "Warn", error = "Bad", info = "Accent" }
        local tbl9 = { success = "Success", warning = "Warning", error = "Error", info = "Info" }

        fn40 = function()
            local log = v10.Library.Notifications.Log or {}
            Frame2.Visible = enabled
            v19.Visible = false

            if enabled then
                v19.Position = UDim2.new(0, 0, 0, 0)
                v19.Visible = false
                local v20, v21, v22 = ipairs(Frame2:GetChildren())

                for _, value in v20, v21, v22 do
                    if value:IsA("GuiObject") and value ~= v19 then
                        value:Destroy()
                    end
                end

                local v23, v24, v25 = ipairs(log)
                local count2 = 0

                for _, value in v23, v24, v25 do
                    local v26 = string.lower(tostring(value.Type or "info"))

                    if str2 == "all" or str2 == v26 then
                        count2 += 1
                        local guiObject2 = v3.card(v10, Frame2, { Name = "NoticeRow", Height = 62, Order = count2 })

                        guiObject2.MouseEnter:Connect(function()
                            motor.Tween(guiObject2, { BackgroundColor3 = v11.Tile }, 0.14, "Quad.Out")
                        end)

                        guiObject2.MouseLeave:Connect(function()
                            motor.Tween(guiObject2, { BackgroundColor3 = v11.Card }, 0.18, "Quad.Out")
                        end)

                        local v27 = v11[tbl8[v26] or "Accent"]

                        h("Frame", {
                            Name = "Edge",
                            BackgroundColor3 = v27,
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, 0, 0, 10),
                            Size = UDim2.new(0, 3, 0, 42),
                            ZIndex = 3,
                            Children = { corner(0, 1) },
                        }, guiObject2)

                        v3.iconTile(
                            v10,
                            guiObject2,
                            value.Icon or v3.Icons.bell,
                            30,
                            { Position = UDim2.new(0, 14, 0, 16), Fill = v11.Track, Color = v27 }
                        )

                        v2.label(value.Title or "", {
                            Name = "Title",
                            Position = UDim2.new(0, 56, 0, 12),
                            Size = UDim2.new(1, -140, 0, 18),
                            Font = Enum.Font.GothamBold,
                            TextSize = 13,
                            Color = v11.Text,
                            Align = Enum.TextXAlignment.Left,
                            Truncate = true,
                            ZIndex = 3,
                            Parent = guiObject2,
                        })

                        v2.label(value.Description or "", {
                            Name = "Desc",
                            Position = UDim2.new(0, 56, 0, 30),
                            Size = UDim2.new(1, -140, 0, 16),
                            Font = Enum.Font.Gotham,
                            TextSize = 12,
                            Color = v11.Mute,
                            Align = Enum.TextXAlignment.Left,
                            Truncate = true,
                            ZIndex = 3,
                            Parent = guiObject2,
                        })

                        v2.label(fn44(value.At), {
                            Name = "Stamp",
                            AnchorPoint = Vector2.new(1, 0),
                            Position = UDim2.new(1, -16, 0, 12),
                            Size = UDim2.new(0, 70, 0, 16),
                            Font = Enum.Font.GothamMedium,
                            TextSize = 11,
                            Color = v11.Mute,
                            Align = Enum.TextXAlignment.Right,
                            Truncate = true,
                            ZIndex = 3,
                            Parent = guiObject2,
                        })

                        v2.label(tbl9[v26] or "Info", {
                            Name = "KindTag",
                            AnchorPoint = Vector2.new(1, 0),
                            Position = UDim2.new(1, -16, 0, 30),
                            Size = UDim2.new(0, 70, 0, 16),
                            Font = Enum.Font.GothamBold,
                            TextSize = 11,
                            Color = v27,
                            Align = Enum.TextXAlignment.Right,
                            Truncate = true,
                            ZIndex = 3,
                            Parent = guiObject2,
                        })
                    end
                end

                local v26 = v12
                local text

                if #log ~= 1 then
                    text = #log .. " notifications"
                else
                    text = "1 notification"
                end

                v26.Text = text
                v19.Visible = count2 == 0
                local noticeBadgePaint = v19
                local text2

                if #log ~= 0 then
                    repeat
                        text2 = "No notifications match this filter."
                        noticeBadgePaint.Text = text2
                        noticeBadgePaint = v10.NoticeBadgePaint
                    until text2 ~= "0"
                else
                    text2 = "Nothing here yet. Toasts you receive will stack up in this list."
                    noticeBadgePaint.Text = text2
                    noticeBadgePaint = v10.NoticeBadgePaint

                    if text2 == "0" then
                        repeat
                            text2 = "No notifications match this filter."
                            noticeBadgePaint.Text = text2
                            noticeBadgePaint = v10.NoticeBadgePaint
                        until text2 ~= "0"
                    end
                end

                if noticeBadgePaint then
                    pcall(v10.NoticeBadgePaint)
                    return
                end
                return
            end

            local v20 = v12
            local text

            if #log ~= 1 then
                text = #log .. " notifications"
            else
                text = "1 notification"
            end

            v20.Text = text
            v19.Text = 'The list is switched off. Tick "Enable" in the bar above to see your history.'
            v19.Position = UDim2.new(0, 0, 0, 46)
            v19.Visible = true

            if v10.NoticeBadgePaint then
                pcall(v10.NoticeBadgePaint)
            end
        end

        fn40()

        if arg.UnsubNoticeLog then
            arg.UnsubNoticeLog()
        end

        arg.UnsubNoticeLog = arg.Library.Notifications:SubscribeLog(function()
            if enabled then
                if arg.NoticeCenterOpen and arg.NoticeCenterOpen() then
                    fn40()
                    return
                end
                return
            end

            local log = v10.Library.Notifications.Log or {}
            local v20 = v12
            local text

            if #log ~= 1 then
                text = #log .. " notifications"
            else
                text = "1 notification"
            end

            v20.Text = text
        end)
    end

    index2.PanelOpen = function(arg)
        if arg.ActivePanel and arg.ActivePanel.IsOpen and arg.ActivePanel.IsOpen() then
            return true
        end

        for _, item in ipairs({ arg.CreditsOpen, arg.SettingsOpen, arg.SaveManagerOpen, arg.NoticeCenterOpen }) do
            if type(item) ~= "function" then
                continue
            end
            local ok, result = pcall(item)
            if ok and result then
                return true
            end
        end

        return false
    end

    index2.RefreshHeader = function(arg)
        local visible = arg.Minimized == true
        local visible2 = arg.SearchOpen == true
        local tabContainer = arg.TabContainer
        local searchField = arg.SearchField
        local visible3 = not visible
        arg.SearchBarFrame.Visible = visible3
        arg.SettingsBtn.Visible = visible3

        if arg.NoticeBtn then
            arg.NoticeBtn.Visible = visible3
        end

        if visible then
            arg.SaveManagerBtn.Visible = false
            arg.CreditsBtn.Visible = false

            if arg.NoticeBtn then
                arg.NoticeBtn.Visible = false
            end

            arg.SettingsBtn.Visible = false
        elseif arg.PendingHeaderReflow then
            arg.PendingHeaderReflow = false

            task.defer(function()
                if arg.LayoutHeader then
                    arg:LayoutHeader()
                end
            end)
        else
            arg.CreditsBtn.Visible = true
            arg.SaveManagerBtn.Visible = true
        end

        arg.StatsPills.Visible = visible

        local function fn39(visible4)
            if tabContainer.Visible ~= visible4 then
                tabContainer.Visible = visible4

                if visible4 then
                    task.delay(0.05, function()
                        if arg.SearchActiveFrame then
                            local v10 = arg.PageOwner[arg.SearchActiveFrame]

                            if v10 and tabContainer.Visible then
                                arg:RevealTab(v10.Button)
                            end
                        end
                    end)

                    return
                end

                return
            end
        end

        if not searchField then
            if not visible then
                visible3 = not visible2
            end

            fn39(visible3)
            return
        end

        visible2 = visible2 and visible3
        local searchX = arg.SearchX or 252
        local searchW = arg.SearchW or 380
        local udim2 = UDim2.new(0, searchX, 0.5, 0)
        local udim22 = UDim2.fromOffset(searchW, 40)
        motor.CancelAll(searchField)
        local searchFieldIcon = arg.SearchFieldIcon
        local searchBox = arg.SearchBox

        if searchFieldIcon then
            motor.CancelAll(searchFieldIcon)
        end

        if not visible and visible2 ~= searchField.Visible then
            local flag3 = motor.Lite == true
            local n15 = math.min(44, searchW)
            local udim23 = UDim2.new(0, searchX + searchW - n15, 0.5, 0)
            local udim24 = UDim2.fromOffset(n15, 40)
            fn39(true)

            if visible2 then
                searchField.Position = udim23
                searchField.Size = udim24
                searchField.Visible = true

                if searchFieldIcon and not flag3 then
                    searchFieldIcon.ImageTransparency = 1
                    motor.Tween(searchFieldIcon, { ImageTransparency = 0 }, 0.18, "Sine.Out")
                end

                if searchBox and not flag3 then
                    local v10 = arg:Theme()
                    searchBox.PlaceholderColor3 = v10.Card
                    motor.Tween(searchBox, { PlaceholderColor3 = v10.Mute }, 0.22, "Sine.Out")
                end

                local tween = motor.Tween
                local tbl7 = { Position = udim2, Size = udim22 }
                local n16

                if flag3 then
                    n16 = 0.16
                else
                    n16 = 0.26
                end

                local str2

                if flag3 then
                    str2 = "Quint.Out"
                else
                    str2 = "Cubic.Out"
                end

                tween(searchField, tbl7, n16, str2, function()
                    if arg.SearchOpen and not arg.Minimized then
                        fn39(false)
                    end
                end)

                return
            end

            searchField.Position = udim2
            searchField.Size = udim22
            local tween = motor.Tween
            local tbl7 = { Position = udim23, Size = udim24 }
            local n16

            if flag3 then
                n16 = 0.14
            else
                n16 = 0.2
            end

            tween(searchField, tbl7, n16, "Cubic.InOut", function()
                if arg.SearchOpen then
                    return
                end
                searchField.Visible = false
                searchField.Position = udim2
                searchField.Size = udim22
            end)

            return
        end

        searchField.Visible = visible2
        searchField.Position = udim2
        searchField.Size = udim22

        if not visible then
            visible3 = not visible2
        end

        fn39(visible3)

        if searchFieldIcon then
            searchFieldIcon.ImageTransparency = 0
        end
    end

    local function fn39()
        local ok, result = pcall(function()
            local serverStatsItem = game:GetService("Stats").Network.ServerStatsItem

            if serverStatsItem then
                serverStatsItem = serverStatsItem:FindFirstChild("Data Ping")
                if serverStatsItem then
                    return (serverStatsItem:GetValue())
                end
            end

            return serverStatsItem
        end)

        if ok then
            local num = tonumber(result)
            if num then
                return num
            end
        end

        return nil
    end

    index2.SamplePerf = function(arg)
        local perf = arg.Perf
        local now = os.clock()
        local n15 = now - perf.last

        if n15 > 0.2 and perf.frames > 0 then
            perf.fps = math.clamp(perf.frames / n15, 1, 999)
        end

        perf.frames = 0
        perf.last = now
        perf.ping = fn39() or perf.ping

        for k in pairs(perf.subs) do
            pcall(k.fn, perf.fps, perf.ping)
        end
    end

    index2.StopPerf = function(arg)
        local perf = arg.Perf

        if perf then
            perf.token = perf.token + 1

            if perf.beat then
                perf.beat:Disconnect()
                perf.beat = nil
            end
        end
    end

    index2.SubscribePerf = function(arg, arg2)
        local perf = arg.Perf
        local tbl7 = { fn = arg2 }
        perf.subs[tbl7] = true
        perf.count = perf.count + 1

        if perf.count == 1 and not arg.Cleaned then
            local now = os.clock()
            perf.frames = 0
            perf.last = now

            local function fn40()
                if perf.beat or not arg.UIVisible then
                    return
                end
                local now2 = os.clock()
                perf.frames = 0
                perf.last = now2

                perf.beat = RunService.Heartbeat:Connect(function()
                    perf.frames = perf.frames + 1
                end)
            end

            fn40()
            perf.token = perf.token + 1
            local token = perf.token

            task.spawn(function()
                while true do
                    if perf.token ~= token then
                        return
                    end
                    task.wait(1)
                    if perf.token ~= token then
                        break
                    end

                    if arg.UIVisible then
                        fn40()
                        arg:SamplePerf()
                    else
                        if perf.beat then
                            perf.beat:Disconnect()
                            perf.beat = nil
                        end

                        local now2 = os.clock()
                        perf.frames = 0
                        perf.last = now2
                    end
                end
            end)
        end

        pcall(arg2, perf.fps, perf.ping)

        return function()
            if perf.subs[tbl7] then
                perf.subs[tbl7] = nil
                perf.count = perf.count - 1
                if perf.count ~= 0 then
                    return
                end
                arg:StopPerf()
            end
        end
    end

    local tbl7 = { ServerOwner = "Warn", MainDeveloper = "AccentLight", Tester = "Good" }

    local function fn40(arg, role)
        local v10 = tbl7[role]
        if v10 then
            return arg[v10]
        end

        if role ~= "WebDesigner" then
            return arg.AccentLight
        end
        return c(100, 200, 255)
    end

    index2.BuildCredits = function(arg, parent)
        local credits = arg.Config.Credits or {}
        local v10 = arg:Theme()
        local n15 = #credits
        local n16, textXAlignment

        if n15 ~= 0 then
            n16 = 715420202
            v3.sectionTitle(arg, parent, "Contributors", 0)
            textXAlignment = ipairs

            if n15 ~= 0 then
                local v11, v12, v13 = textXAlignment(credits)

                for k, value in v11, v12, v13 do
                    local role = value.Role or "Developer"
                    local name = value.Name or "Unknown"
                    local url = value.Url or ""
                    local n17

                    if url ~= "" then
                        n17 = 124
                    else
                        n17 = 20
                    end

                    local parent2 = v3.card(arg, parent, { Name = "CreditCard", Height = 68, Order = k })

                    local Frame = h("Frame", {
                        Name = "Avatar",
                        BackgroundColor3 = v10.Well,
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 16, 0.5, 0),
                        Size = UDim2.new(0, 40, 0, 40),
                        Children = { corner(0, 1) },
                    }, parent2)

                    v2.label(string.upper(string.sub(tostring(name), 1, 1)), {
                        Size = UDim2.new(1, 0, 1, 0),
                        Font = Enum.Font.GothamBlack,
                        TextSize = 17,
                        Color = fn40(v10, role),
                        Align = Enum.TextXAlignment.Center,
                        Parent = Frame,
                    })

                    v2.label(name, {
                        Position = UDim2.new(0, 68, 0, 14),
                        Size = UDim2.new(1, -(68 + n17), 0, 20),
                        Font = Enum.Font.GothamBold,
                        TextSize = 15,
                        Color = v10.Text,
                        Truncate = true,
                        Parent = parent2,
                    })

                    v2.label(role, {
                        Position = UDim2.new(0, 68, 0, 36),
                        Size = UDim2.new(1, -(68 + n17), 0, 16),
                        Font = Enum.Font.GothamMedium,
                        TextSize = 13,
                        Color = fn40(v10, role),
                        Truncate = true,
                        Parent = parent2,
                    })

                    if url ~= "" then
                        local v14 = url

                        local TextButton = h("TextButton", {
                            Name = "CopyLink",
                            AnchorPoint = Vector2.new(1, 0.5),
                            BackgroundColor3 = v10.Well,
                            BorderSizePixel = 0,
                            Position = UDim2.new(1, -16, 0.5, 0),
                            Size = UDim2.new(0, 96, 0, 32),
                            AutoButtonColor = false,
                            Text = "",
                            Children = { corner(v.Radius.Chip) },
                        }, parent2)

                        local guiObject = v2.label("COPY LINK", {
                            Size = UDim2.new(1, 0, 1, 0),
                            Font = Enum.Font.GothamBold,
                            TextSize = 12,
                            Color = fn40(v10, role),
                            Align = Enum.TextXAlignment.Center,
                            Parent = TextButton,
                        })

                        v3.ripple(TextButton)

                        TextButton.Activated:Connect(function()
                            pcall(function()
                                (setclipboard or toclipboard)(v14)
                            end)

                            guiObject.Text = "COPIED"
                            guiObject.TextColor3 = arg:Theme().Good

                            task.delay(1.4, function()
                                guiObject.Text = "COPY LINK"
                                guiObject.TextColor3 = fn40(arg:Theme(), role)
                            end)

                            arg.Library:Notify(
                                { Title = name, Description = "Profile link copied to clipboard!" },
                                { Time = 2 }
                            )
                        end)
                    end
                end

                return
            end
        else
            n16 = {
                Size = UDim2.new(1, 0, 0, 40),
                Font = Enum.Font.GothamMedium,
                TextSize = 13,
                Color = v10.Mute,
            }

            textXAlignment = Enum.TextXAlignment
        end

        n16.Align = textXAlignment.Center
        n16.Parent = parent
        tLabel("No credits were provided.", n16)
    end

    local tbl8 = {
        { Name = "Default" },
        { Name = "Gotham", Regular = "Gotham", Bold = "GothamBold" },
        { Name = "Source Sans", Regular = "SourceSans", Bold = "SourceSansBold" },
        { Name = "Arial", Regular = "Arial", Bold = "ArialBold" },
        { Name = "Roboto", Regular = "Roboto", Bold = "Roboto" },
        { Name = "Ubuntu", Regular = "Ubuntu", Bold = "Ubuntu" },
        { Name = "Nunito", Regular = "Nunito", Bold = "Nunito" },
        { Name = "Titillium", Regular = "TitilliumWeb", Bold = "TitilliumWeb" },
        { Name = "Oswald", Regular = "Oswald", Bold = "Oswald" },
        { Name = "Jura", Regular = "Jura", Bold = "Jura" },
        { Name = "Merriweather", Regular = "Merriweather", Bold = "Merriweather" },
        { Name = "Code", Regular = "Code", Bold = "Code" },
        { Name = "Roboto Mono", Regular = "RobotoMono", Bold = "RobotoMono" },
    }

    local tbl9 = {
        Gotham = "Regular",
        GothamMedium = "Regular",
        SourceSans = "Regular",
        SourceSansLight = "Regular",
        Arial = "Regular",
        GothamBold = "Bold",
        GothamBlack = "Bold",
        SourceSansBold = "Bold",
        SourceSansSemibold = "Bold",
        ArialBold = "Bold",
    }

    local obj3 = setmetatable({}, { __mode = "k" })
    local obj4 = setmetatable({}, { __mode = "k" })
    local tbl10 = {}
    local v10, v11, v12 = ipairs(tbl8)

    for _, value in v10, v11, v12 do
        tbl10[value.Name] = value
    end

    local function fn41(regular)
        return fn13(Enum.Font, regular)
    end

    local function fn42(descendant)
        local isTextLabel = descendant:IsA("TextLabel")

        if not isTextLabel then
            isTextLabel = descendant:IsA("TextButton")
            if not isTextLabel then
                return (descendant:IsA("TextBox"))
            end
        end

        return isTextLabel
    end

    local function fn43(descendant, arg)
        if fn42(descendant) then
            if v2.KeepFont[descendant] then
                return
            end
            local font = obj3[descendant]

            if not font then
                font = descendant.Font
                obj3[descendant] = font
            end

            local v13 = tbl9[font.Name]

            if arg and arg.Regular and v13 then
                local regular

                if v13 ~= "Bold" then
                    regular = arg.Regular
                else
                    regular = arg.Bold or arg.Regular
                end

                font = fn41(regular) or font
            end

            if descendant.Font ~= font then
                descendant.Font = font
                return
            end
        end
    end

    local function fn44(item, callback)
        if item then
            if obj4[item] then
                return
            end
            obj4[item] = true

            item.DescendantAdded:Connect(function(descendant)
                local v13 = callback()

                if v13 and v13.Regular and fn42(descendant) then
                    task.defer(function()
                        if descendant.Parent then
                            fn43(descendant, callback())
                        end
                    end)
                end
            end)
        end
    end

    local function fn45(arg, arg2, title, arg3, arg4, arg5, arg6, callback, callback2, order)
        local v13

        local function set(arg7)
            v13.Show((arg7 - arg3) / (arg4 - arg3), false)
            v13.SetValueText(callback(arg7), true)
        end

        v13 = v3.slider(arg, arg2, {
            Name = "MiniSlider",
            Title = title,
            Text = callback(arg6),
            Order = order,
            Editable = false,
            Ratio = (arg6 - arg3) / (arg4 - arg3),
            OnInput = function(arg7, arg8)
                local n15 = math.floor(
                    math.clamp(math.floor((arg3 + (arg4 - arg3) * arg7) / arg5 + 0.5) * arg5, arg3, arg4) * 1000 + 0.5
                ) / 1000
                set(n15)
                callback2(n15, arg8)
            end,
        })

        return { Frame = v13.Frame, Set = set }
    end

    index2.MakePicker = function(arg, arg2, arg3, callback, callback2, callback3, arg4, arg5)
        local n15 = arg4 or 180
        local v13 = arg:Theme()

        local Frame = h("Frame", {
            Name = "Picker",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = arg5 or 0,
            Children = { v2.listLayout(6) },
        }, arg2)

        local button = v3.card(arg, Frame, { Button = true, Name = "PickerHead", Height = 52, Order = 1 })

        tLabel(arg3, {
            Position = UDim2.new(0, 16, 0, 0),
            Size = UDim2.new(0.41999998688697815, 0, 1, 0),
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            Color = v13.Text,
            Truncate = true,
            Parent = button,
        })

        local v14 = v2.label("", {
            Anchor = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -44, 0.5, 0),
            Size = UDim2.new(0.57999998331069946, -56, 0, 18),
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            Color = v13.AccentLight,
            Align = Enum.TextXAlignment.Right,
            Truncate = true,
            Parent = button,
        })

        local v15 = v3.icon(
            button,
            v3.Icons.right,
            16,
            v13.SubText,
            { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -24, 0.5, 0) }
        )

        local ScrollingFrame = h("ScrollingFrame", {
            Name = "Options",
            BackgroundColor3 = v13.Card,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 0),
            CanvasSize = UDim2.new(),
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = v13.Line,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            Visible = false,
            LayoutOrder = 2,
            Children = { corner(v.Radius.Card), v2.padding(8, 8, 8, 8), v2.listLayout(4) },
        }, Frame)

        local flag3 = false
        local object = { Frame = Frame }

        local function fn46(visible)
            flag3 = visible
            ScrollingFrame.Visible = visible
            local tween = motor.Tween
            local tbl11 = {}
            local rotation

            if visible then
                rotation = 90
            else
                rotation = 0
            end

            tbl11.Rotation = rotation
            tween(v15, tbl11, 0.2, "Quint.Out")
        end

        object.Refresh = function()
            local v16 = callback()
            local v17, text = callback2()
            local v18 = arg:Theme()
            text = text or "-"
            local v19, v20, v21 = ipairs(ScrollingFrame:GetChildren())

            for _, value in v19, v20, v21 do
                if value:IsA("TextButton") then
                    value:Destroy()
                end
            end

            local v22, v23, v24 = ipairs(v16)
            local flag4 = false

            for k, value in v22, v23, v24 do
                local flag5 = value.Value == v17

                if flag5 then
                    text = value.Label
                    flag4 = value.Translate == true
                end

                if flag3 then
                    local button2 = {}
                    local accent

                    if flag5 then
                        accent = v18.Accent or v18.Tile
                    else
                        accent = v18.Tile
                    end

                    button2.BackgroundColor3 = accent
                    local backgroundTransparency

                    if flag5 then
                        backgroundTransparency = 0.78
                    else
                        backgroundTransparency = 1
                    end

                    button2.BackgroundTransparency = backgroundTransparency
                    button2.BorderSizePixel = 0
                    button2.Size = UDim2.new(1, 0, 0, 34)
                    button2.Text = value.Label
                    local gothamBold

                    if flag5 then
                        gothamBold = Enum.Font.GothamBold or Enum.Font.GothamMedium
                    else
                        gothamBold = Enum.Font.GothamMedium
                    end

                    button2.Font = gothamBold
                    button2.TextSize = 13
                    button2.TextXAlignment = Enum.TextXAlignment.Left
                    button2.AutoButtonColor = false
                    local accentLight

                    if flag5 then
                        accentLight = v18.AccentLight or v18.SubText
                    else
                        accentLight = v18.SubText
                    end

                    button2.TextColor3 = accentLight
                    button2.LayoutOrder = k
                    button2.Children = { corner(v.Radius.Chip), v2.padding(0, 0, 0, 14) }
                    local TextButton = h("TextButton", button2, ScrollingFrame)

                    if value.Translate then
                        tRegister(TextButton, value.Label)
                    end

                    TextButton.Activated:Connect(function()
                        fn46(false)
                        callback3(value.Value, value.Label)
                        object.Refresh()
                    end)
                end
            end

            local v25 = ScrollingFrame
            local udim2 = UDim2.new
            local n16

            if flag3 then
                n16 = math.min(n15, #v16 * 38 + 16) or 0
            else
                n16 = 0
            end

            v25.Size = udim2(1, 0, 0, n16)
            if flag4 then
                tSet(v14, text)
                return
            end
            tRegister(v14, nil)
            v14.Text = text
        end

        object.Close = function()
            fn46(false)
        end

        button.Activated:Connect(function()
            fn46(not flag3)
            object.Refresh()
        end)

        object.Refresh()
        return object
    end

    index2.InitOptions = function(object)
        local optAutoSave = object.Save:Get("_opt_AutoSave", true)

        object.Save.IsAutoSave = function()
            return optAutoSave
        end

        object.GetAutoSave = function()
            return optAutoSave
        end

        object.SetAutoSave = function(arg)
            optAutoSave = arg == true
            object.Save:Save("_opt_AutoSave", optAutoSave)

            if object.AutoSaveSwitch then
                object.AutoSaveSwitch.Set(optAutoSave)
            end
        end

        object:SetBackgroundOpacity(
            object.Save:Get("_opt_BackgroundOpacity", object.DefaultBackgroundOpacity or 0.5),
            true
        )
        object:SetBackground(object.Save:Get("_opt_Background", object.DefaultBackground or ""), true)
        object:SetFontPreset(object.Save:Get("_opt_Font", object.DefaultFont or "Default"), true)
        local optLanguage = object.Save:Get("_opt_Language", object.DefaultLanguage or "en")

        if optLanguage ~= "en" then
            object:SetLanguage(optLanguage, true)
        end

        object:SetLite(object.Save:Get("_opt_Lite", false), true)
    end

    index2.BuildSettings = function(object, arg)
        local count = 0

        local function fn46()
            count += 1
            return count
        end

        local function fn47(title, description, callback, callback2)
            local v13 = v3.toggleRow(
                object,
                arg,
                {
                    Name = "MiniToggle",
                    Title = title,
                    Description = description,
                    State = callback(),
                    Order = fn46(),
                    Height = 60,
                }
            )

            v13.Frame.Activated:Connect(function()
                local flag3 = not callback()
                callback2(flag3)
                v13.Switch.Set(flag3)
            end)

            return 490153997, v13.Frame, v13.Switch
        end

        local sectionTitle = v3.sectionTitle
        local v13 = fn46()
        sectionTitle(object, arg, "General", v13)

        local function fn48()
            return object.GetAutoSave()
        end

        local function fn49(arg2)
            object.SetAutoSave(arg2)
        end

        local v14 = table.pack(fn47("Auto Save changes", "Store your settings as you change them", fn48, fn49))
        object.AutoSaveSwitch = v14[3]

        local function fn50()
            return object.Lite == true
        end

        local v15 = table.pack(fn47("Performance mode", "No animations; hide extra artwork", fn50, function(arg2)
            object:SetLite(arg2)
        end))

        object.LiteSwitch = v15[3]
        local button = v3.card(object, arg, { Button = true, Name = "UIKeybind", Height = 60, Order = fn46() })
        v3.cardText(object, button, "UI Keybind", "Press a key to show or hide the window", { Right = 136 })

        local parent = v3.chipBox(object, button, {
            Anchor = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -16, 0.5, 0),
            Size = UDim2.new(0, 108, 0, 30),
        })

        object.KeybindValueLabel = v2.label(object.UIKeybindCode.Name, {
            Size = UDim2.new(1, -12, 1, 0),
            Position = UDim2.new(0, 6, 0, 0),
            Font = Enum.Font.GothamBold,
            TextSize = 13,
            Color = object:Theme().AccentLight,
            Align = Enum.TextXAlignment.Center,
            Truncate = true,
            ZIndex = 4,
            Parent = parent,
        })

        button.Activated:Connect(function()
            object.UIKeybindListening = true
            object.KeybindValueLabel.Text = "..."
        end)

        local uiScale

        object.ScaleSliderSet = function(arg2)
            if uiScale then
                uiScale.Set(arg2)
            end
        end

        local uiScaleMin = object.UIScaleMin
        local uiScaleMax = object.UIScaleMax
        local n15 = math.clamp(
            tonumber(object.Save:Get("_opt_UIScale", object.UIScaleDefault)) or object.UIScaleDefault,
            object.UIScaleMin,
            object.UIScaleMax
        )

        local function fn51(arg2)
            return math.floor(arg2 * 100 + 0.5) .. "%"
        end

        local function fn52(preferredScale, arg2)
            if arg2 then
                object.CommitScaleJob = nil
                object.PendingScale = nil
                object:ApplyUIScale(preferredScale)
            else
                object.PreferredScale = preferredScale
                object.DesignScale = preferredScale
                object:SetUIScalePreview(preferredScale)
                object:CommitUIScaleSoon(preferredScale)
            end

            if object.ScaleSliderSet then
                object.ScaleSliderSet(preferredScale)
            end
        end

        local v16 = fn46()
        uiScale = fn45(object, arg, "UI Scale", uiScaleMin, uiScaleMax, 0.05, n15, fn51, fn52, v16)

        local guiObject = v2.label("", {
            Name = "ScaleApplied",
            Size = UDim2.new(1, -32, 0, 18),
            Position = UDim2.new(0, 16, 0, 0),
            Font = Enum.Font.GothamMedium,
            TextSize = 12,
            Color = object:Theme().SubText,
            Truncate = true,
            LayoutOrder = fn46(),
            ZIndex = 3,
        }, arg)

        object.ScaleAppliedLabel = guiObject

        local function paintScaleApplied()
            local currentEffectiveScale = object.CurrentEffectiveScale or object.DesignScale or object.UIScaleDefault
            local num = tonumber(object.Save:Get("_opt_UIScale", nil))

            if num then
                if not (math.abs(num - currentEffectiveScale) > 0.005) then
                    guiObject.Text =
                        string.format("Saved and rendered at %d%%", math.floor(currentEffectiveScale * 100 + 0.5))
                    guiObject.TextColor3 = object:Theme().SubText
                    return
                end

                guiObject.Text = string.format(
                    "Saved %d%% - this screen renders %d%%",
                    math.floor(num * 100 + 0.5),
                    math.floor(currentEffectiveScale * 100 + 0.5)
                )
                guiObject.TextColor3 = object:Theme().AccentLight
                return
            end

            guiObject.Text =
                string.format("Rendering at %d%% (not saved yet)", math.floor(currentEffectiveScale * 100 + 0.5))
            guiObject.TextColor3 = object:Theme().SubText
        end

        paintScaleApplied()
        table.insert(object.ResizeHooks, paintScaleApplied)
        object.PaintScaleApplied = paintScaleApplied

        object.GetScaleReadout = function()
            return paintScaleApplied
        end

        v3.sectionTitle(object, arg, "Theme Manager", fn46(), 8)
        local tbl11 = {}

        local function fn53()
            local v17 = object:Theme()

            for k, value in pairs(tbl11) do
                for _, swatche in ipairs(value.swatches) do
                    swatche.frame.BackgroundColor3 = swatche.color
                end

                local visible = object.ThemeName == k
                local parts = value.parts
                local role

                if visible then
                    role = "Tile"
                else
                    role = "Card"
                end

                parts.Role = role
                value.card.BackgroundColor3 = v17[value.parts.Role]
                local name = value.name
                local accentLight

                if visible then
                    accentLight = v17.AccentLight or v17.Text
                else
                    accentLight = v17.Text
                    name.TextColor3 = accentLight
                    value.active.Visible = visible
                    value.apply.Visible = not visible
                    continue
                end

                name.TextColor3 = accentLight
                value.active.Visible = visible
                value.apply.Visible = not visible
            end
        end

        local v17, v18, v19 =
            ipairs({ "Default Quantum", "Purple", "Crimson", "Ocean", "Emerald", "Sunset", "Christmas" })

        for _, value in v17, v18, v19 do
            local player = object.Library.Themes[value]
            local button2, parts =
                v3.card(object, arg, { Button = true, Name = "ThemeCard", Height = 54, Order = fn46() })
            local swatches = {}
            local v20, v21, v22 = ipairs(player.PreviewColors)

            for k, value2 in v20, v21, v22 do
                swatches[k] = {
                    color = value2,
                    frame = h("Frame", {
                        BackgroundColor3 = value2,
                        BorderSizePixel = 0,
                        Position = UDim2.new(0, 16 + (k - 1) * 15, 0.5, -10),
                        Size = UDim2.new(0, 20, 0, 20),
                        ZIndex = k,
                        Children = { corner(0, 1) },
                    }, button2),
                }
            end

            tbl11[value] = {
                card = button2,
                parts = parts,
                name = tLabel(player.DisplayName, {
                    Position = UDim2.new(0, 90, 0, 0),
                    Size = UDim2.new(1, -180, 1, 0),
                    Font = Enum.Font.GothamBold,
                    TextSize = 14,
                    Color = object:Theme().Text,
                    Parent = button2,
                }),
                active = tLabel("Active", {
                    Anchor = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -16, 0.5, 0),
                    Size = UDim2.new(0, 72, 0, 20),
                    Font = Enum.Font.GothamBold,
                    TextSize = 13,
                    Align = Enum.TextXAlignment.Right,
                    Parent = button2,
                    Color = object:Theme().AccentLight,
                }),
                apply = tLabel("Apply", {
                    Anchor = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -16, 0.5, 0),
                    Size = UDim2.new(0, 72, 0, 20),
                    Font = Enum.Font.GothamBold,
                    TextSize = 13,
                    Align = Enum.TextXAlignment.Right,
                    Parent = button2,
                    Color = object:Theme().Mute,
                }),
                swatches = swatches,
            }

            button2.Activated:Connect(function()
                if object.ThemeName ~= value then
                    object:ApplyTheme(value)
                    object.Library:Notify(
                        { Title = "Theme Manager", Description = value .. " theme applied." },
                        { Time = 2 }
                    )
                    return
                end
            end)
        end

        fn53()
        table.insert(object.ThemeHooks, fn53)
        object:BuildAppearance(arg, fn46)
    end

    index2.SetLite = function(arg, arg2, arg3)
        local lite = arg2 == true
        arg.Lite = lite
        motor.Lite = lite

        if lite then
            if arg.Intro and arg.Intro.Visible then
                arg:StopIntro()

                if arg.OnIntroFinished then
                    task.defer(arg.OnIntroFinished)
                end
            end

            if arg.OpenScan then
                motor.CancelAll(arg.OpenScan)
                arg.OpenScan.Visible = false
            end
        end

        if not arg3 then
            arg.Save:Save("_opt_Lite", lite)
        end

        if arg.LiteSwitch then
            arg.LiteSwitch.Set(lite, false)
        end

        if arg.UpdateLiteProfile then
            arg.UpdateLiteProfile(lite)
        end

        arg:BuildChristmasHorns()

        if arg.OnLite then
            arg:OnLite(lite)
        end
    end

    index2.SetLanguage = function(arg, arg2, arg3)
        local languages = tbl5.Languages
        local v13

        for k, language in pairs(languages) do
            if arg2 ~= language then
                if arg2 == k then
                    v13 = language
                end
            else
                v13 = language
            end
        end

        if v13 then
            tbl5.Notify = function(description)
                arg.Library:Notify({ Title = "Language", Description = description, Type = "warning" }, { Time = 5 })
            end

            fn34(v13)

            if not arg3 then
                arg.Save:Save("_opt_Language", v13)
                local library = arg.Library
                local v14 = library
                local notify = library.Notify
                local options = { Title = "Language" }
                local description

                if v13 ~= "en" then
                    description = "Translating the interface..."
                else
                    description = "Interface restored to English."
                end

                options.Description = description
                notify(v14, options, { Time = 2 })
            end

            if arg.LanguagePicker then
                arg.LanguagePicker.Refresh()
                return true
            end
            return true
        end

        return false
    end

    index2.SetFontPreset = function(arg, key, arg2)
        local fontPreset = tbl10[key]

        if fontPreset then
            arg.FontPreset = fontPreset
            arg.Library.FontPreset = fontPreset

            for _, item in ipairs({ arg.ScreenGui, arg.Library.Notifications.GUI }) do
                fn44(item, function()
                    return arg.Library.FontPreset
                end)

                for _, descendant in ipairs(item:GetDescendants()) do
                    fn43(descendant, fontPreset)
                end
            end

            if not arg2 then
                arg.Save:Save("_opt_Font", fontPreset.Name)
                arg.Library:Notify({ Title = "Font", Description = fontPreset.Name .. " font applied." }, { Time = 2 })
            end

            if arg.FontPicker then
                arg.FontPicker.Refresh()
            end

            if arg.TopFrame then
                arg:LayoutHeader()
                return true
            end
            return true
        end

        return false
    end

    local str2 = "@bubbles"

    index2.PaintBackground = function(arg)
        if arg.BackgroundTint then
            arg.BackgroundTint.BackgroundTransparency = arg.BackgroundOpacity or 0.5
        end
    end

    index2.BackgroundProblem = function(arg)
        if arg.BackgroundMedia then
            return nil
        end
        return "No background is selected. Pick an image or video above, or enter an asset ID."
    end

    index2.SetBackgroundOpacity = function(arg, arg2, arg3)
        local backgroundOpacity = math.clamp(tonumber(arg2) or 0.5, 0.1, 1)
        arg.BackgroundOpacity = backgroundOpacity
        arg:PaintBackground()

        if not arg3 then
            arg.Save:Save("_opt_BackgroundOpacity", backgroundOpacity)
        end

        if arg.BackgroundSlider then
            arg.BackgroundSlider.Set(backgroundOpacity)
        end
    end

    index2.SetBackground = function(arg, arg2, arg3)
        local backgroundHolder = arg.BackgroundHolder

        if backgroundHolder then
            local backgroundPath = v2.Trim(arg2 or "")

            if backgroundPath == str2 then
                backgroundPath = ""
            end

            if arg.BackgroundMedia then
                arg.BackgroundMedia:Destroy()
                arg.BackgroundMedia = nil
            end

            arg.BackgroundPath = backgroundPath
            backgroundHolder.Visible = false

            if backgroundPath ~= "" then
                local v13 = v7.PathToAsset(backgroundPath, arg.Library.RootFolder or arg.Library.Save.FolderName)

                if v13 then
                    local v14 = v7.IsVideo(backgroundPath)
                    local guiObject = { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 1 }
                    local name

                    if v14 then
                        name = "BackgroundVideo"
                    else
                        name = "BackgroundImage"
                    end

                    guiObject.Name = name
                    guiObject.Children = { corner(10) }
                    local str3

                    if v14 then
                        guiObject.Video = v13
                        guiObject.Looped = true
                        guiObject.Volume = 0
                        guiObject.Playing = true
                        str3 = "VideoFrame"
                    else
                        local crop = Enum.ScaleType.Crop
                        guiObject.Image = v13
                        guiObject.ScaleType = crop
                        str3 = "ImageLabel"
                    end

                    arg.BackgroundMedia = h(str3, guiObject, backgroundHolder)
                    backgroundHolder.Visible = true
                end
            end

            if arg.BackgroundTexture then
                arg.BackgroundTexture.Visible = arg.TextureEnabled
            end

            arg:PaintBackground()

            if not arg3 then
                arg.Save:Save("_opt_Background", backgroundPath)
            end

            if arg.BackgroundPicker then
                arg.BackgroundPicker.Refresh()
            end

            local flag3 = arg.BackgroundMedia ~= nil
            if flag3 then
                return flag3
            end
            return backgroundPath == ""
        end

        return false
    end

    index2.BuildAppearance = function(arg, arg2, callback)
        local sectionTitle = v3
        local flag3 = not not sectionTitle
        local v13, str3, n15, v14

        if flag3 then
            sectionTitle = sectionTitle.sectionTitle
            v13 = callback()
            str3 = "Appearance"
            n15 = 8
            v14 = arg
            flag3 = arg2
        end

        sectionTitle(v14, flag3, str3, v13, n15)

        arg.LanguagePicker = arg:MakePicker(arg2, "Language", function()
            local tbl11 = {}

            for k in pairs(tbl5.Languages) do
                tbl11[#tbl11 + 1] = k
            end

            table.sort(tbl11, function(a, b)
                if a ~= "English" then
                    if b ~= "English" then
                        return a < b
                    end
                    return a == "English"
                end

                return b ~= "English"
            end)

            local tbl12 = {}

            for i, item in ipairs(tbl11) do
                tbl12[i] = { Label = item, Value = tbl5.Languages[item] }
            end

            return tbl12
        end, function()
            local current = tbl5.Current
            if current then
                return current
            end
            return "en"
        end, function(arg3)
            arg:SetLanguage(arg3)
        end, 170, callback())

        local function fn46()
            local tbl11 = {}

            for i, item in ipairs(tbl8) do
                tbl11[i] = { Label = item.Name, Value = item.Name, Translate = item.Name == "Default" }
            end

            return tbl11
        end

        local function fn47()
            return (arg.FontPreset or tbl8[1]).Name
        end

        local function fn48(arg3)
            arg:SetFontPreset(arg3)
        end

        arg.FontPicker = arg:MakePicker(arg2, "Font", fn46, fn47, fn48, 170, callback())
        local backgroundFolder = arg.BackgroundFolder

        pcall(function()
            if isfolder and makefolder then
                if not isfolder(arg.Save.FolderName) then
                    makefolder(arg.Save.FolderName)
                end

                if not isfolder(backgroundFolder) then
                    makefolder(backgroundFolder)
                end
            end
        end)

        local function fn49()
            local tbl11 = { { Label = "None", Value = "", Translate = true } }
            local v15, v16, v17 = ipairs(v7.ListImages(backgroundFolder))

            for _, value in v15, v16, v17 do
                tbl11[#tbl11 + 1] = { Label = value:match("([^/\\]+)$") or value, Value = value }
            end

            local v18, v19, v20 = ipairs(v7.ListVideos(backgroundFolder))

            for _, value in v18, v19, v20 do
                tbl11[#tbl11 + 1] = { Label = (value:match("([^/\\]+)$") or value) .. " (video)", Value = value }
            end

            return tbl11
        end

        local function fn50()
            local backgroundPath = arg.BackgroundPath
            if backgroundPath then
                return backgroundPath, "Custom"
            end
            return "", "Custom"
        end

        local function fn51(arg3)
            arg:SetBackground(arg3)
        end

        arg.BackgroundPicker = arg:MakePicker(arg2, "Background", fn49, fn50, fn51, 170, callback())
        local v15 = arg:Theme()
        local v16 = v3.card(arg, arg2, { Name = "BackgroundRow", Height = 52, Order = callback() })

        local TextBox = h("TextBox", {
            Name = "BackgroundInput",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 16, 0, 0),
            Size = UDim2.new(1, -32, 1, 0),
            Font = Enum.Font.GothamMedium,
            TextSize = 13,
            TextColor3 = v15.Text,
            PlaceholderText = "Asset ID, URL or file path",
            PlaceholderColor3 = v15.Mute,
            Text = "",
            ClearTextOnFocus = false,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            ZIndex = 3,
        }, v16)

        TextBox.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                arg:SetBackground(TextBox.Text)
                TextBox.Text = ""
            end
        end)

        arg.BackgroundInput = TextBox

        arg.BackgroundSlider = fn45(
            arg,
            arg2,
            "Background Opacity",
            0.1,
            1,
            0.05,
            arg.Save:Get("_opt_BackgroundOpacity", arg.DefaultBackgroundOpacity or 0.5),
            function(arg3)
                return math.floor(arg3 * 100 + 0.5) .. "%"
            end,
            function(arg3, arg4)
                arg:SetBackgroundOpacity(arg3, not arg4)

                if arg4 then
                    local backgroundHinted = arg.BackgroundHinted
                    arg4 = not backgroundHinted

                    if not backgroundHinted then
                        arg4 = arg:BackgroundProblem()
                    end
                end

                if arg4 then
                    arg.BackgroundHinted = true
                    arg.Library:Notify({ Title = "Background", Description = arg4, Type = "info" }, { Time = 4 })
                end
            end,
            callback()
        )

        arg.LanguagePicker.Refresh()
    end

    index2.BuildSaveManager = function(arg, parent)
        local save = arg.Save
        local str3 = "[Auto]"
        local tbl11 = { Load = 58, Update = 66, Copy = 54, Delete = 62 }
        local n15 = 6
        local n16 = 14
        local n17 = n16 + tbl11.Load + tbl11.Update + tbl11.Copy + tbl11.Delete + 18 + 12
        local n18 = 484 - n17

        local tbl12 = {
            empty = "Paste a config code first",
            unrecognised = "That is not a QH-Config code",
            invalid = "That config code is damaged",
        }

        local function fn46(description, arg2)
            arg.Library:Notify(
                { Title = "Save Manager", Description = description, Type = arg2 or "success" },
                { Time = 2 }
            )
        end

        local function fn47(arg2, arg3)
            local v13 = utf8.offset(arg2, arg3 + 1)

            if v13 then
                local str4 = arg2:sub(1, v13 - 1)
                if str4 then
                    return str4
                end
            end

            return arg2
        end

        v3.text(arg, "Snapshots of every setting. Name one, load it any time, or share it as a code.", "Sub", {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Wrapped = true,
            VAlign = Enum.TextYAlignment.Top,
            LayoutOrder = 1,
            Parent = parent,
        })

        local v13 = v3.card(arg, parent, { Name = "NewSave", Height = 108, Order = 2 })

        local v14, v15 = v3.input(arg, v13, {
            Name = "NamePill",
            BoxName = "NameInput",
            Placeholder = "Save name (optional)",
            Position = UDim2.new(0, 14, 0, 12),
            Size = UDim2.new(1, -158, 0, 36),
        })

        local v16, v17 = v3.input(arg, v13, {
            Name = "CodePill",
            BoxName = "CodeInput",
            Placeholder = "Paste a QH-Config code to import",
            Position = UDim2.new(0, 14, 0, 60),
            Size = UDim2.new(1, -158, 0, 36),
        })

        local createSave = fn37(arg, v13, "Create Save", {
            Name = "CreateSave",
            Anchor = Vector2.new(1, 0),
            Position = UDim2.new(1, -14, 0, 12),
            Size = UDim2.new(0, 120, 0, 36),
        })

        local import = fn37(arg, v13, "Import", {
            Name = "ImportButton",
            Kind = "quiet",
            Fill = "Well",
            TextRole = "Text",
            Anchor = Vector2.new(1, 0),
            Position = UDim2.new(1, -14, 0, 60),
            Size = UDim2.new(0, 120, 0, 36),
        })

        local v18, v19 = v3.badge(arg, v3.sectionTitle(arg, parent, "Saved configurations", 3, 6), "0", {
            Name = "SaveCount",
            Anchor = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -4, 0, 21),
            Size = UDim2.new(0, 28, 0, 18),
        })

        local Frame = h("Frame", {
            Name = "SaveList",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 4,
            Children = { v2.listLayout(8, false, Enum.HorizontalAlignment.Center) },
        }, parent)

        local tbl13 = {}
        local refreshSaveManager

        local function fn48(value, k, arg2)
            local v20 = arg:Theme()
            local flag3 = value.Name == str3
            local flag4 = not flag3

            if not flag3 then
                flag4 = save.ActiveProfile == value.Name
            end

            local guiObject = v3.card(arg, Frame, { Name = "SaveRow", Height = 64, Order = k })
            table.insert(tbl13, guiObject)
            local str4, n19

            if flag3 then
                str4 = "AUTO"
                n19 = 42
            else
                if flag4 then
                    str4 = "LOADED"
                else
                    str4 = nil
                end

                n19 = 60
            end

            local n20 = 199536095

            local Frame2 = h("Frame", {
                Name = "Head",
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 16, 0, 11),
                Size = UDim2.new(1, -(16 + n17), 0, 20),
                Children = {
                    h("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }),
                },
            }, guiObject)

            local label = v2.label
            local name = value.Name

            local tbl14 = {
                Name = "SaveName",
                Size = UDim2.new(0, 0, 0, 18),
                AutomaticSize = Enum.AutomaticSize.X,
                Font = Enum.Font.GothamBold,
                TextSize = 14,
                Color = v20.Text,
                Truncate = true,
                LayoutOrder = 1,
                Parent = Frame2,
            }

            local children = {}
            local options = {}
            local vector2 = Vector2.new
            local v21 = n18
            local n21

            if str4 then
                n21 = n19 + 8 or 0
            else
                n21 = 0
            end

            options.MaxSize = vector2(v21 - n21, 18)

            do
                local values = table.pack(h("UISizeConstraint", options))
                table.move(values, 1, values.n, 1, children)
            end

            tbl14.Children = children
            label(name, tbl14)
            local str5, flag5, tbl15, date, count, str6

            if str4 then
                local guiObject2 = { Name = "StateBadge" }
                local accentSoft

                if flag4 then
                    accentSoft = v20.AccentSoft or v20.Well
                else
                    accentSoft = v20.Well
                end

                guiObject2.BackgroundColor3 = accentSoft
                guiObject2.BorderSizePixel = 0
                guiObject2.Size = UDim2.fromOffset(n19, 18)
                guiObject2.LayoutOrder = 2
                guiObject2.Children = { corner(0, 1) }
                str5 = "Frame"
                flag5 = guiObject2
                tbl15 = Frame2
                local parent2 = h(str5, flag5, tbl15)
                local text = v3.text
                local tbl16 = { Size = UDim2.new(1, 0, 1, 0), TextSize = 12 }
                local text2

                if flag4 then
                    text2 = v20.Text

                    if not text2 then
                        str5 = 407739037
                        flag5 = 2415409363 ~= 35522789
                        text2 = v20.SubText
                    end
                else
                    str5 = 407739037
                    flag5 = 2415409363 ~= 35522789
                    text2 = v20.SubText
                end

                tbl16.Color = text2
                tbl16.Align = Enum.TextXAlignment.Center
                tbl16.Parent = parent2
                text(arg, str4, "Tag", tbl16)

                if not (n21 <= -1) then
                    date = value.Date
                    count = value.Count

                    if value.Count ~= 1 then
                        str6 = " settings"
                    else
                        str6 = " setting"
                    end

                    n20 = 173707949
                    str5 = date .. "  ·  " .. count .. str6
                    flag5 = v2.label

                    tbl15 = {
                        Name = "SaveMeta",
                        Position = UDim2.new(0, 16, 0, 35),
                        Size = UDim2.new(1, -(16 + n17), 0, 16),
                    }
                end
            else
                date = value.Date
                count = value.Count

                if value.Count ~= 1 then
                    str6 = " settings"
                else
                    str6 = " setting"
                end

                n20 = 173707949
                str5 = date .. "  ·  " .. count .. str6
                flag5 = v2.label

                tbl15 = {
                    Name = "SaveMeta",
                    Position = UDim2.new(0, 16, 0, 35),
                    Size = UDim2.new(1, -(16 + n17), 0, 16),
                }
            end

            tbl15.Font = Enum.Font.Gotham
            tbl15.TextSize = 12
            tbl15.Color = v20.Mute
            tbl15.Truncate = true
            tbl15.Parent = guiObject
            flag5(str5, tbl15)
            local v22 = n16

            local function fn49(arg3, arg4)
                local udim2 = UDim2.new(1, -v22, 0.5, 0)
                v22 += arg3 + n15
                return bit32.bxor(arg4, 443054708), udim2
            end

            local tbl16 = { Name = "DeleteButton", Ink = "Bad", Width = tbl11.Delete, Anchor = Vector2.new(1, 0.5) }
            local delete = tbl11.Delete
            local v23 = bit32.bxor(n20, 235153869)
            local v24, position = fn49(delete, v23)
            tbl16.Position = position
            tbl16.Confirm = "Sure?"
            local v25 = bit32.bxor(n20, 455930998)

            local function onClick()
                save:DeleteSlot(value.Name)
                local str7 = "Deleted save: " .. value.Name

                if v25 ~= 138364444 then
                    v25 = bit32.bxor(v25, 2364057299)
                end

                fn46(str7, "info")
                refreshSaveManager()
            end

            local v26 = bit32.bxor(n20, 320057962)
            v25 = bit32.bxor(v25, v26)
            tbl16.OnClick = onClick
            local v27 = bit32.bxor(n20, 2962599580)
            fn38(arg, guiObject, "Delete", tbl16)
            local copy = tbl11.Copy
            local tbl17 = { Name = "CopyButton", Width = copy, Anchor = Vector2.new(1, 0.5) }
            local copy2 = tbl11.Copy

            if v27 + 198675150 ~= 125405451 then
                tbl17.Position = table.pack(fn49(copy2, 73317216))[2]

                tbl17.OnClick = function()
                    local text = save:ExportSave(value.Name)
                    if not text then
                        fn46("Nothing to copy", "warning")
                        return
                    end

                    if
                        pcall(function()
                            (setclipboard or toclipboard)(text)
                        end)
                    then
                        fn46("Config code copied")
                        return
                    end

                    v17.Text = text
                    fn46("Clipboard unavailable. The code is in the import box.", "warning")
                end

                fn38(arg, guiObject, "Copy", tbl17)
                tbl17 = { Name = "UpdateButton" }
                copy = tbl11.Update
            end

            tbl17.Width = copy
            tbl17.Anchor = Vector2.new(1, 0.5)
            tbl17.Position = table.pack(fn49(tbl11.Update, 73317216))[2]
            tbl17.Confirm = "Sure?"
            local v28 = bit32.bxor(v24, 175810418)

            local function onClick2()
                save:CreateSave(value.Name)
                local name2 = value.Name

                if v28 ~= 64359170 then
                    v28 = bit32.bxor(v28, 4035665691)
                end

                fn46("Updated save: " .. name2)
                refreshSaveManager(value.Name)
            end

            local v29 = bit32.bxor(v24, 162311280)
            v28 = bit32.bxor(v28, v29)
            tbl17.OnClick = onClick2
            fn38(arg, guiObject, "Update", tbl17)

            fn37(arg, guiObject, "Load", {
                Anchor = Vector2.new(1, 0.5),
                Position = table.pack(fn49(tbl11.Load, 73317216))[2],
                Size = UDim2.fromOffset(tbl11.Load, 30),
                Radius = v.Radius.Chip,
                TextSize = 13,
                Name = "LoadButton",
            }).Activated:Connect(function()
                if save:LoadSlot(value.Name) then
                    fn46("Loaded save: " .. value.Name)
                else
                    fn46("Could not load " .. value.Name, "error")
                end

                refreshSaveManager()
            end)

            if arg2 ~= value.Name or motor.Lite then
                return
            end
            guiObject.BackgroundColor3 = v20.AccentSoft
            motor.Tween(guiObject, { BackgroundColor3 = v20.Card }, 1, "Quad.Out")
        end

        refreshSaveManager = function(arg2)
            local v20, v21, v22 = ipairs(tbl13)

            for _, value in v20, v21, v22 do
                value:Destroy()
            end

            tbl13 = {}
            local v23 = arg:Theme()
            local saves = save:GetSaves()
            v19.Text = tostring(#saves)

            if #saves ~= 0 then
                local list = {}
                local v24, v25, v26 = ipairs(saves)

                for _, value in v24, v25, v26 do
                    if value.Name ~= str3 then
                        table.insert(list, value)
                    else
                        table.insert(list, 1, value)
                    end
                end

                local v27, v28, v29 = ipairs(list)

                for k, value in v27, v28, v29 do
                    fn48(value, k, arg2)
                end

                return
            end

            local Frame2 =
                h("Frame", { Name = "EmptyBox", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 76) }, Frame)

            tRegister(
                v2.label("No saves found", {
                    Name = "EmptyState",
                    Position = UDim2.new(0, 0, 0, 14),
                    Size = UDim2.new(1, 0, 0, 22),
                    Font = Enum.Font.GothamMedium,
                    TextSize = 14,
                    Color = v23.SubText,
                    Align = Enum.TextXAlignment.Center,
                    Parent = Frame2,
                }),
                "No saves found"
            )

            tRegister(
                v2.label("Create one above, or paste a config code to import it.", {
                    Name = "EmptyHint",
                    Position = UDim2.new(0, 0, 0, 38),
                    Size = UDim2.new(1, 0, 0, 18),
                    Font = Enum.Font.Gotham,
                    TextSize = 12,
                    Color = v23.Mute,
                    Align = Enum.TextXAlignment.Center,
                    Parent = Frame2,
                }),
                "Create one above, or paste a config code to import it."
            )

            table.insert(tbl13, Frame2)
        end

        local function fn49()
            local v20 = fn47(v2.Trim(v15.Text), 32)

            if v20:lower() ~= ("[Auto]"):lower() then
                local v21 = save
                local createSave2 = save.CreateSave
                local v22, createdSave

                if v20 ~= "" then
                    v22 = save:NextName(v20) or nil
                else
                    v22 = nil
                    createdSave = createSave2(v21, v22)
                    v15.Text = ""
                    fn46("Created save: " .. createdSave)
                    refreshSaveManager(createdSave)
                    return
                end

                createdSave = createSave2(v21, v22)
                v15.Text = ""
                fn46("Created save: " .. createdSave)
                refreshSaveManager(createdSave)
                return
            end

            fn46("That name is reserved for auto save", "warning")
        end

        local function fn50()
            local importedSave, v20 = save:ImportSave(v17.Text)

            if importedSave then
                v17.Text = ""
                fn46("Imported save: " .. importedSave)
                refreshSaveManager(importedSave)
                return
            end

            fn46(tbl12[v20] or "Import failed", "warning")
        end

        createSave.Activated:Connect(fn49)
        import.Activated:Connect(fn50)

        v15.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                fn49()
            end
        end)

        v17.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                fn50()
            end
        end)

        arg.RefreshSaveManager = refreshSaveManager
        refreshSaveManager()
    end

    index2.SetupSearch = function(arg)
        local v13 = arg:Theme()
        local radius = v.Radius
        arg.SearchMode = false
        arg.SearchOpen = false
        arg.SearchActiveFrame = nil
        arg.PreSearchFrame = nil
        arg.LastSearchMatches = {}
        arg.SearchHistory = arg.Save:Get("_opt_SearchHistory", {})
        local n15 = 44

        local function fn46()
            local searchX = arg.SearchX

            if not searchX then
                searchX = arg.TabX
                if not searchX then
                    return 252
                end
            end

            return searchX
        end

        local function fn47()
            local max = math.max
            local searchW = arg.SearchW

            if not searchW then
                searchW = arg.TabW
                if not searchW then
                    return max(380, 320)
                end
            end

            return max(searchW, 320)
        end

        local TextButton = h("TextButton", {
            Name = "SearchBarFrame",
            BackgroundColor3 = v13.Tile,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            Size = UDim2.new(0, 32, 0, 32),
            LayoutOrder = 0,
            Children = { corner(radius.Tile) },
        }, arg.TopBar)

        arg.SearchBarFrame = TextButton
        arg.SearchToggleBtn = TextButton
        arg.SearchIcon = v3.icon(
            TextButton,
            v3.Icons.search,
            16,
            v13.SubText,
            { Name = "SearchIcon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0) }
        )
        local v14 = stroke(v13.Line, 0, 1)
        v14.Name = "Edge"

        local Frame = h("Frame", {
            Name = "SearchField",
            BackgroundColor3 = v13.Card,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 8,
            AnchorPoint = arg.TabContainer.AnchorPoint,
            Position = UDim2.new(0, arg.SearchX or 252, 0.5, 0),
            Size = UDim2.fromOffset(arg.SearchW or 380, 40),
            ClipsDescendants = true,
            Children = { corner(v.Radius.Card), v14 },
        }, arg.TopFrame)

        arg.SearchField = Frame

        arg.SearchFieldIcon = v3.icon(Frame, v3.Icons.search, 16, v13.AccentLight, {
            Name = "FieldIcon",
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 16, 0.5, 0),
            ZIndex = 9,
        })

        arg.SearchBox = h("TextBox", {
            Name = "SearchBox",
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 44, 0, 0),
            Size = UDim2.new(1, -124, 1, 0),
            Font = Enum.Font.GothamMedium,
            PlaceholderText = "Search controls...",
            PlaceholderColor3 = v13.Mute,
            Text = "",
            TextColor3 = v13.Text,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
            ClearTextOnFocus = false,
            ClipsDescendants = true,
            ZIndex = 9,
        }, Frame)

        arg.SearchCountBadge = h("TextLabel", {
            Name = "SearchCount",
            BackgroundColor3 = v13.Accent,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -46, 0.5, 0),
            Size = UDim2.new(0, 26, 0, 18),
            Font = Enum.Font.GothamBold,
            Text = "0",
            TextColor3 = v13.OnAccent,
            TextSize = 12,
            Visible = false,
            ZIndex = 10,
            Children = { corner(0, 1) },
        }, Frame)

        arg.SearchClearBtn = h("TextButton", {
            Name = "SearchClear",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -14, 0.5, 0),
            Size = UDim2.new(0, 24, 0, 24),
            Font = Enum.Font.GothamBold,
            Text = "×",
            TextColor3 = v13.SubText,
            TextSize = 20,
            Visible = false,
            ZIndex = 10,
            AutoButtonColor = false,
            Children = { corner(0, 1) },
        }, Frame)

        local Frame2 = h("Frame", {
            Name = "SearchHistoryFrame",
            BackgroundColor3 = v13.Body,
            BorderSizePixel = 0,
            Visible = false,
            ZIndex = 50,
            Position = UDim2.fromOffset(fn46(), 58),
            Size = UDim2.fromOffset(fn47(), 0),
            ClipsDescendants = true,
            Children = { corner(14), stroke(v13.Line, 0, 1) },
        }, arg.Body)

        arg.SearchHistoryFrame = Frame2

        local v15 = v2.label("", {
            Name = "PanelHeader",
            Position = UDim2.new(0, 18, 0, 11),
            Size = UDim2.new(1, -36, 0, 16),
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            Color = v13.Mute,
            ZIndex = 51,
            Parent = Frame2,
        })

        local ScrollingFrame = h("ScrollingFrame", {
            Name = "SearchTreeScroll",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = true,
            Visible = false,
            Position = UDim2.new(0, 6, 0, 34),
            Size = UDim2.new(1, -12, 0, 0),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = v13.Line,
            ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            ZIndex = 51,
            Children = { v2.listLayout(2, false, Enum.HorizontalAlignment.Center), v2.padding(2, 4, 2, 4) },
        }, Frame2)

        arg.SearchTreeScroll = ScrollingFrame
        local hovering = false
        local flag3 = false

        Frame2.MouseEnter:Connect(function()
            hovering = true
        end)

        Frame2.MouseLeave:Connect(function()
            hovering = false
        end)

        local function hideSearchPanel()
            motor.CancelAll(Frame2)
            Frame2.Visible = false
            ScrollingFrame.Visible = false
            hovering = false
            flag3 = false
        end

        arg.HideSearchPanel = hideSearchPanel

        local function fn48()
            for _, child in ipairs(ScrollingFrame:GetChildren()) do
                if child:IsA("GuiObject") then
                    child:Destroy()
                end
            end
        end

        local v16
        local v17

        local function fn49(text, arg2)
            v16 = text
            v17 = arg2
            v15.Text = text
            local n16 = math.min(arg2, n15 * 7 + 12, math.max(arg.BaseH - 58 - 34 - 8 - 12, n15 * 2))
            ScrollingFrame.Size = UDim2.new(1, -12, 0, n16)
            ScrollingFrame.Visible = true
            Frame2.Position = UDim2.fromOffset(fn46(), 58)
            motor.CancelAll(Frame2)

            if not Frame2.Visible then
                Frame2.Size = UDim2.fromOffset(fn47(), 0)
            end

            Frame2.Visible = true
            motor.Tween(Frame2, { Size = UDim2.fromOffset(fn47(), 34 + n16 + 8) }, 0.16, "Quint.Out")
        end

        arg:AddResizeHook(function()
            if Frame2.Visible and v17 then
                fn49(v16, v17)
            end
        end)

        local function fn50(i, arg2)
            local TextButton2 = h("TextButton", {
                Name = "Result",
                BackgroundColor3 = arg:Theme().Tile,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = "",
                Size = UDim2.new(1, 0, 0, arg2),
                LayoutOrder = i,
                ZIndex = 52,
                Children = { corner(radius.Tile) },
            }, ScrollingFrame)

            TextButton2.InputBegan:Connect(function(input)
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                    if input.UserInputType ~= Enum.UserInputType.Touch then
                        return
                    end
                    flag3 = true
                    return
                end

                flag3 = true
            end)

            return TextButton2
        end

        local function fn51(arg2, arg3)
            if #arg3 < 2 then
                return false
            end
            local count = 1

            for match in arg2:gmatch("%w+") do
                if match:sub(1, 1) ~= arg3:sub(count, count) then
                    continue
                end
                count += 1
                if not (#arg3 < count) then
                    continue
                end
                return true
            end

            return false
        end

        local function fn52(arg2, arg3)
            if #arg3 < 3 then
                return false
            end
            local str3 = arg3:sub(1, 1)
            local pos = arg2:find(str3, 1, true)

            if pos then
                while true do
                    local count = 2
                    local v18 = pos

                    for i = pos + 1, #arg2 do
                        if #arg3 < count then
                            break
                        end

                        if arg2:sub(i, i) == arg3:sub(count, count) then
                            count += 1
                            v18 = i
                        end
                    end

                    if not (#arg3 < count) or not (v18 - pos + 1 <= #arg3 + 2) then
                        pos = arg2:find(str3, pos + 1, true)
                        if pos then
                            continue
                        end
                        return false
                    end

                    break
                end

                return true
            end

            return false
        end

        local function fn53(arg2)
            local list = {}

            for match in string.gmatch(string.lower(arg2), "%S+") do
                table.insert(list, match)
            end

            return list
        end

        local function fn54(entry, arg2)
            local str3 = arg2:lower()
            local str4 = (entry.title or ""):lower()
            local str5 = (entry.menuTitle or ""):lower()
            local str6 = (entry.tabTitle or ""):lower()
            local str7 = str6 .. " " .. str5 .. " " .. str4

            if str4 ~= str3 then
                local n16 = 0

                if str4:sub(1, #str3) == str3 then
                    n16 = 160
                end

                local n17

                if str4:find(str3, 1, true) then
                    n17 = math.max(n16, 120)
                else
                    n17 = n16
                end

                local n18

                if str5:find(str3, 1, true) then
                    n18 = math.max(n17, 90)
                else
                    n18 = n17
                end

                local n19

                if str6:find(str3, 1, true) then
                    n19 = math.max(n18, 70)
                else
                    n19 = n18
                end

                local v18 = fn53(str3)

                if #v18 > 1 then
                    local v19, v20, v21 = ipairs(v18)
                    local n20 = 0
                    local flag4 = true

                    for _, value in v19, v20, v21 do
                        if str7:find(value, 1, true) then
                            n20 += 25
                        else
                            flag4 = false
                        end
                    end

                    if flag4 then
                        n19 = math.max(n19, 100 + n20)
                    end
                end

                local n20

                if fn51(str4, str3) then
                    n20 = math.max(n19, 55)
                else
                    n20 = n19
                end

                if fn52(str4, str3) then
                    return (math.max(n20, 45))
                end
                return n20
            end

            return 200
        end

        local function fn55(text)
            local str3 = text:gsub("^%s+", ""):gsub("%s+$", "")
            if str3 == "" then
                return
            end

            if #str3 < 2 then
                return
            end

            for i = #arg.SearchHistory, 1, -1 do
                if arg.SearchHistory[i] == str3 then
                    table.remove(arg.SearchHistory, i)
                end
            end

            table.insert(arg.SearchHistory, 1, str3)

            if #arg.SearchHistory > 8 then
                table.remove(arg.SearchHistory, 9)
            end

            arg.Save:Save("_opt_SearchHistory", arg.SearchHistory)
        end

        local function fn56(lastSearchMatches, arg2)
            fn48()
            local v18 = arg:Theme()

            if #lastSearchMatches ~= 0 then
                local n16 = math.min(#lastSearchMatches, 20)

                for i = 1, n16 do
                    local lastSearchMatche = lastSearchMatches[i]
                    local button = fn50(i, 44)

                    v2.label(lastSearchMatche.title or "", {
                        Position = UDim2.new(0, 14, 0, 6),
                        Size = UDim2.new(1, -28, 0, 18),
                        Font = Enum.Font.GothamBold,
                        TextSize = 14,
                        Color = v18.Text,
                        Truncate = true,
                        ZIndex = 53,
                        Parent = button,
                    })

                    v2.label((lastSearchMatche.tabTitle or "") .. "  ›  " .. (lastSearchMatche.menuTitle or ""), {
                        Position = UDim2.new(0, 14, 0, 25),
                        Size = UDim2.new(1, -28, 0, 14),
                        Font = Enum.Font.Gotham,
                        TextSize = 12,
                        Color = v18.Mute,
                        Truncate = true,
                        ZIndex = 53,
                        Parent = button,
                    })

                    button.Activated:Connect(function()
                        flag3 = false
                        arg:NavigateToSearchEntry(lastSearchMatche)
                        hideSearchPanel()
                    end)
                end

                local n17 = #lastSearchMatches
                local str3

                if #lastSearchMatches ~= 1 then
                    str3 = " results"
                else
                    str3 = " result"
                end

                fn49(n17 .. str3, n16 * (n15 + 2) + 4)
                return
            end

            v2.label('Nothing matches "' .. arg2 .. '". Try another word.', {
                Name = "NoResults",
                Size = UDim2.new(1, 0, 0, 36),
                Font = Enum.Font.Gotham,
                TextSize = 13,
                Color = v18.Mute,
                Align = Enum.TextXAlignment.Center,
                ZIndex = 52,
                Parent = ScrollingFrame,
            })

            fn49("No results", 40)
        end

        local function fn57()
            if #arg.SearchHistory == 0 then
                hideSearchPanel()
                return
            end
            fn48()
            local v18 = arg:Theme()

            for i, item in ipairs(arg.SearchHistory) do
                local button = fn50(i, 36)
                v3.icon(
                    button,
                    v3.Icons.clock,
                    14,
                    v18.Mute,
                    { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), ZIndex = 53 }
                )

                v2.label(item, {
                    Position = UDim2.new(0, 40, 0, 0),
                    Size = UDim2.new(1, -54, 1, 0),
                    Font = Enum.Font.GothamMedium,
                    TextSize = 14,
                    Color = v18.SubText,
                    Truncate = true,
                    ZIndex = 53,
                    Parent = button,
                })

                button.Activated:Connect(function()
                    flag3 = false
                    arg.SearchBox.Text = item
                    arg:DoSearch(item)
                    hideSearchPanel()
                end)
            end

            fn49("Recent searches", #arg.SearchHistory * 38 + 4)
        end

        arg.DoSearch = function(arg2, arg3)
            local str3 = arg3:lower():gsub("^%s+", ""):gsub("%s+$", "")
            arg2.SearchClearBtn.Visible = str3 ~= ""

            if str3 ~= "" then
                if not arg2.SearchMode then
                    arg2.SearchMode = true
                    arg2.PreSearchFrame = arg2.SearchActiveFrame
                end

                local v18, v19, v20 = ipairs(arg2.SearchRegistry)

                for _, value in v18, v19, v20 do
                    value.elementFrame.Visible = false
                end

                local v21, v22, v23 = ipairs(arg2.StaticElements)

                for _, value in v21, v22, v23 do
                    value.Visible = false
                end

                local v24, v25, v26 = ipairs(arg2.Tabs)

                for _, value in v24, v25, v26 do
                    arg2:PaintTab(value, false, true)
                end

                local list = {}
                local v27, v28, v29 = ipairs(arg2.SearchRegistry)

                for k, entry in v27, v28, v29 do
                    local score = fn54(entry, str3)

                    if score > 0 then
                        table.insert(list, { entry = entry, score = score, idx = k })
                    end
                end

                table.sort(list, function(a, b)
                    if a.score ~= b.score then
                        return a.score > b.score
                    end
                    return a.idx < b.idx
                end)

                arg2.LastSearchMatches = {}
                local v30, v31, v32 = ipairs(list)
                local v33

                for _, value in v30, v31, v32 do
                    local entry = value.entry
                    table.insert(arg2.LastSearchMatches, entry)
                    entry.elementFrame.Visible = true
                    v33 = v33 or entry
                end

                local n16 = #arg2.LastSearchMatches
                arg2.SearchCountBadge.Visible = n16 > 0
                arg2.SearchCountBadge.Text = tostring(n16)
                arg2.SearchCountBadge.Size = UDim2.fromOffset(math.max(26, #tostring(n16) * 8 + 14), 18)
                fn56(arg2.LastSearchMatches, str3)

                if v33 then
                    arg2:RefreshSectionVisibility()
                    arg2:ActivateScroll(v33.scrollFrame, v33.tabButton, nil, true)
                    return
                end

                arg2:HideAllPages()
                return
            end

            arg2.SearchMode = false
            arg2.LastSearchMatches = {}
            arg2.SearchCountBadge.Visible = false
            hideSearchPanel()
            local v18, v19, v20 = ipairs(arg2.SearchRegistry)

            for _, value in v18, v19, v20 do
                value.elementFrame.Visible = true
                value.sectionFrame.Visible = true
                value.sectionScroll.Visible = true
            end

            local v21, v22, v23 = ipairs(arg2.StaticElements)

            for _, value in v21, v22, v23 do
                value.Visible = true
            end

            local v24, v25, v26 = ipairs(arg2.Tabs)

            for _, value in v24, v25, v26 do
                value:LayoutAll()
            end

            local preSearchFrame = arg2.PreSearchFrame
            arg2.PreSearchFrame = nil

            if preSearchFrame then
                local v27 = arg2.PageOwner[preSearchFrame]

                if v27 then
                    arg2:ActivateScroll(preSearchFrame, v27.Button, nil, true)
                end
            end
        end

        local function expandSearch()
            if arg.Minimized and arg.SetMinimized then
                arg.SetMinimized(false)
            end

            if arg.SearchOpen then
                return
            end
            arg.SearchOpen = true
            arg:RefreshHeader()
            local v18 = arg:Theme()
            motor.Tween(TextButton, { BackgroundColor3 = v18.Line }, 0.12, "Quad.Out")
            motor.Tween(arg.SearchIcon, { ImageColor3 = v18.AccentLight }, 0.12, "Quad.Out")
        end

        local function collapseSearch(arg2)
            if arg.SearchOpen then
                if not arg2 then
                    if arg.SearchBox.Text ~= "" then
                        return
                    end

                    if arg.SearchBox:IsFocused() then
                        return
                    end
                end

                arg.SearchOpen = false
                arg:RefreshHeader()
                local v18 = arg:Theme()
                motor.Tween(TextButton, { BackgroundColor3 = v18.Tile }, 0.14, "Quad.Out")
                motor.Tween(arg.SearchIcon, { ImageColor3 = v18.SubText }, 0.14, "Quad.Out")
            end
        end

        arg.ExpandSearch = expandSearch
        arg.CollapseSearch = collapseSearch
        local count = 0

        arg.SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
            local text = arg.SearchBox.Text
            arg.SearchClearBtn.Visible = text ~= ""

            if text ~= "" then
                expandSearch()
            end

            count += 1
            local v18 = count

            task.delay(0.08, function()
                if v18 ~= count then
                    return
                end
                arg:DoSearch(text)
                if text ~= "" then
                    return
                end
                hideSearchPanel()
            end)
        end)

        arg.SearchClearBtn.Activated:Connect(function()
            arg.SearchBox.Text = ""
            arg:DoSearch("")
            hideSearchPanel()
            arg.SearchBox:CaptureFocus()
        end)

        TextButton.Activated:Connect(function()
            if arg.SearchOpen and not arg.Minimized then
                arg.SearchBox.Text = ""
                arg:DoSearch("")
                hideSearchPanel()
                collapseSearch(true)
                return
            end

            expandSearch()
            arg.SearchBox:CaptureFocus()
        end)

        arg.SearchBox.Focused:Connect(function()
            motor.Tween(v14, { Color = arg:Theme().Accent }, 0.14, "Quad.Out")
            expandSearch()
            local str3 = arg.SearchBox.Text:gsub("^%s+", ""):gsub("%s+$", "")

            if str3 ~= "" then
                if not (#arg.LastSearchMatches > 0) then
                    hideSearchPanel()
                    return
                end
                fn56(arg.LastSearchMatches, str3)
                return
            end

            fn57()
        end)

        arg.SearchBox.FocusLost:Connect(function(enterPressed)
            motor.Tween(v14, { Color = arg:Theme().Line }, 0.18, "Quad.Out")

            if enterPressed then
                fn55(arg.SearchBox.Text)
            end

            task.delay(0.18, function()
                if arg.SearchBox:IsFocused() then
                    return
                end

                if hovering then
                    return
                end

                if flag3 then
                    return
                end
                hideSearchPanel()
                collapseSearch()
            end)
        end)

        table.insert(arg.ThemeHooks, function(arg2)
            if arg.SearchOpen then
                return
            end
            arg.SearchIcon.ImageColor3 = arg2.SubText
        end)
    end

    local function buildDefaultTab(arg)
        arg.HomeTab = v6.Build(arg)
        if arg.SearchActiveFrame ~= arg.HomeTab.ScrollFrame or not arg.OnPageShown then
            return
        end
        arg:OnPageShown(arg.HomeTab)
    end

    index2.BuildDefaultTab = buildDefaultTab

    index2.SetupOnboarding = function(arg)
        local save = arg.Save
        local config = arg.Config
        local v13, tbl11

        if type(config.UpdateLog) == "table" then
            local updateLog = config.UpdateLog

            if updateLog then
                local v14 = updateLog
                local v15 = tostring
                local version = v14.Version

                if version then
                    v13 = v15(version) or nil
                    tbl11 = {}

                    if type(v14.Notes) ~= "string" or v14.Notes == "" then
                        if type(v14.Notes) == "table" then
                            for _, note in ipairs(v14.Notes) do
                                if type(note) == "string" and note ~= "" then
                                    tbl11[#tbl11 + 1] = note
                                end
                            end
                        end
                    else
                        tbl11[1] = v14.Notes
                    end
                else
                    local v16 = v15(arg.Version)

                    if v16 then
                        v13 = v16
                        tbl11 = {}

                        if type(v14.Notes) ~= "string" or v14.Notes == "" then
                            if type(v14.Notes) == "table" then
                                for _, note in ipairs(v14.Notes) do
                                    if type(note) == "string" and note ~= "" then
                                        tbl11[#tbl11 + 1] = note
                                    end
                                end
                            end
                        else
                            tbl11[1] = v14.Notes
                        end
                    else
                        v13 = nil
                        tbl11 = {}
                    end
                end
            else
                v13 = nil
                tbl11 = {}
            end
        else
            v13 = nil
            tbl11 = {}
        end

        local function fn46()
            local flag3 = v13 ~= nil

            if flag3 then
                flag3 = #tbl11 > 0
                if flag3 then
                    return save:Get("_seenUpdateVersion") ~= v13
                end
            end

            return flag3
        end

        local function fn47(parent, arg2, layoutOrder)
            v3.text(arg, arg2, "Body", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Wrapped = true,
                VAlign = Enum.TextYAlignment.Top,
                LayoutOrder = layoutOrder,
                ZIndex = 23,
                Parent = parent,
            })
        end

        local function fn48(arg2, name, key, order, arg3, arg4)
            local tbl12 = { Name = name }
            local kind

            if arg4 then
                kind = "quiet"
            else
                kind = "primary"
            end

            tbl12.Kind = kind
            tbl12.Size = UDim2.new(1, 0, 0, 40)
            tbl12.Order = order
            fn37(arg, arg2, key, tbl12).Activated:Connect(arg3)
        end

        local v14
        local v15
        local fn49
        local UpdateLogDialog
        local v16
        local str3
        local flag3 = false
        local flag4 = false

        local function fn50()
            if arg.Cleaned then
                flag3 = false
                return
            end

            if fn46() then
                UpdateLogDialog()
                return
            end
            flag3 = false
        end

        local function fn51()
            if save:Get("_tutorialSeen") ~= true then
                save:Save("_tutorialSeen", true)
                save:Flush()
                return
            end
        end

        local function fn52(arg2)
            fn47(arg2, "Would you like a quick guide to the interface? You can skip it and start using the UI now.", 1)

            fn48(arg2, "StartTutorial", "Show Tutorial", 2, function()
                if v15() then
                    str3 = "tutorial"
                    fn51()
                    v14()
                end
            end)

            fn48(arg2, "SkipTutorial", "Skip", 3, function()
                if v15() then
                    str3 = "skip"
                    fn51()
                    v14()
                end
            end, true)
        end

        local function fn53()
            if arg.Cleaned then
                flag3 = false
                return
            end
            fn51()
            if str3 ~= "tutorial" then
                fn50()
                return
            end
            fn49()
        end

        local Frame
        local TextButton
        local TextLabel
        local v17
        local v18
        local understand
        local n15 = 0
        local tbl12 = {}

        local function fn54()
            local v19, v20, v21 = ipairs(tbl12)

            for _, connection in v19, v20, v21 do
                connection:Disconnect()
            end

            tbl12 = {}
        end

        table.insert(arg.CleanupHooks, fn54)

        local tbl13 = {
            {
                Target = function()
                    return arg.HomeTab.Button
                end,
                Text = "Use these tabs to switch pages. Sections are arranged side by side.",
            },
            {
                Target = function()
                    return arg.HomeTab.ScrollFrame:FindFirstChild("Pinned", true)
                end,
                Text = "Pinned controls appear here. Hover to pin, or double-tap a control on touch devices.",
            },
            {
                Target = function()
                    return arg.HomeTab.ScrollFrame:FindFirstChild("QuickRow", true)
                end,
                Text = "Use controls like these by tapping them. Other pages can include sliders, dropdowns and more.",
            },
            {
                Target = function()
                    return arg.SettingsBtn
                end,
                Text = "Open Settings here to change the theme, language, scale and performance mode.",
            },
            {
                Target = function()
                    return arg.SaveManagerBtn
                end,
                Text = "Use Save Manager to create, load and share your settings.",
            },
        }

        local function fn55()
            if Frame and Frame.Visible then
                if arg.Cleaned then
                    return
                end
                local guiObject = tbl13[n15].Target()
                local n16 = math.max(arg.UIScale.Scale, 0.01)
                local baseW = arg.BaseW
                local baseH = arg.BaseH
                local n17 = baseW / 2
                local n18 = 48

                if guiObject and guiObject.AbsoluteSize.X > 0 and guiObject.AbsoluteSize.Y > 0 then
                    n17 = (guiObject.AbsolutePosition.X - arg.Body.AbsolutePosition.X + guiObject.AbsoluteSize.X / 2)
                        / n16
                    n18 = (guiObject.AbsolutePosition.Y - arg.Body.AbsolutePosition.Y + guiObject.AbsoluteSize.Y / 2)
                        / n16
                end

                local n19 = math.clamp(n17, 15, baseW - 15)
                local n20 = math.clamp(n18, 15, baseH - 15)
                local n21 = math.min(340, baseW - 24)
                local flag5 = n20 < baseH / 2
                local n22

                if flag5 then
                    n22 = math.min(n20 + 42, baseH - 150 - 10) or math.max(n20 - 150 - 42, 10)
                else
                    n22 = math.max(n20 - 150 - 42, 10)
                end

                local n23 = math.clamp(n19 - n21 / 2, 10, baseW - n21 - 10)
                Frame.Size = UDim2.fromOffset(n21, 150)
                Frame.Position = UDim2.fromOffset(n23, n22)
                local v19 = TextLabel
                local udim2 = UDim2.fromOffset
                local n24 = n19 - 16
                local n25

                if flag5 then
                    n25 = math.max(n20 + 6, n22 - 31) or math.min(n20 - 37, n22 + 150)
                else
                    n25 = math.min(n20 - 37, n22 + 150)
                end

                v19.Position = udim2(n24, n25)
                local v20 = TextLabel
                local text

                if flag5 then
                    text = "↑"
                else
                    text = "↓"
                end

                v20.Text = text
            end
        end

        local function fn56()
            fn54()

            if Frame then
                Frame.Visible = false
                TextButton.Visible = false
                TextLabel.Visible = false
            end

            fn50()
        end

        local function fn57()
            tSet(v17, tbl13[n15].Text)
            tSet(v18, "Step " .. n15 .. " of " .. #tbl13)
            fn54()

            local function fn58(arg2, key)
                if arg2 then
                    tbl12[#tbl12 + 1] = arg2:GetPropertyChangedSignal(key):Connect(fn55)
                end

                return 146398042
            end

            local v19 = tbl13[n15].Target()
            fn58(v19, "AbsolutePosition")
            fn58(v19, "AbsoluteSize")
            fn58(arg.Body, "AbsolutePosition")
            fn58(arg.Body, "AbsoluteSize")
            fn58(arg.UIScale, "Scale")
            fn55()
        end

        fn49 = function()
            if not Frame then
                local v19 = arg:Theme()

                TextButton = h("TextButton", {
                    Name = "TutorialBlocker",
                    Visible = false,
                    Active = true,
                    AutoButtonColor = false,
                    Text = "",
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BackgroundTransparency = 0.55,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 20,
                    Children = { corner(v.Radius.Window) },
                }, arg.Body)

                TextLabel = h("TextLabel", {
                    Name = "TutorialArrow",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, 32, 0, 32),
                    Font = Enum.Font.GothamBold,
                    TextSize = 28,
                    TextColor3 = v19.Accent,
                    Text = "↑",
                    ZIndex = 23,
                }, arg.Body)

                Frame = h("Frame", {
                    Name = "TutorialDialog",
                    Visible = false,
                    Active = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = v19.BodyLit,
                    Size = UDim2.new(0, 340, 0, 150),
                    ZIndex = 21,
                    Children = { corner(v.Radius.Window) },
                }, arg.Body)

                v18 = v3.text(arg, "Step 1 of 5", "DialogSub", {
                    Position = UDim2.new(0, 16, 0, 12),
                    Size = UDim2.new(1, -32, 0, 18),
                    ZIndex = 22,
                    Parent = Frame,
                })

                v17 = v3.text(arg, "", "Body", {
                    Position = UDim2.new(0, 16, 0, 34),
                    Size = UDim2.new(1, -32, 0, 58),
                    Wrapped = true,
                    VAlign = Enum.TextYAlignment.Top,
                    ZIndex = 22,
                    Parent = Frame,
                })

                understand = fn37(arg, Frame, "Understand", {
                    Name = "UnderstandTutorial",
                    Kind = "primary",
                    Position = UDim2.new(0, 16, 1, -48),
                    Size = UDim2.new(1, -32, 0, 36),
                })

                understand.Parent.ZIndex = 22
                understand.Parent.Face.ZIndex = 23
                understand.ZIndex = 24

                understand.Activated:Connect(function()
                    if Frame.Visible then
                        if not (#tbl13 <= n15) then
                            n15 += 1
                            fn57()
                            return
                        end

                        fn56()
                    end
                end)
            end

            if not arg:IsTabActive(arg.HomeTab) then
                arg:OpenPage(arg.HomeTab.ScrollFrame, arg.HomeTab.Button)
            end

            n15 = 1
            local v19 = TextLabel
            local v20 = Frame
            TextButton.Visible = true
            v19.Visible = true
            v20.Visible = true
            fn57()
        end

        local function fn58(arg2)
            fn47(arg2, "Version " .. v13, 1)

            for i, item in ipairs(tbl11) do
                fn47(arg2, "• " .. item, i + 1)
            end

            fn48(arg2, "CloseUpdateLog", "Got It", #tbl11 + 2, function()
                v16()
            end)
        end

        local function fn59()
            if arg.Cleaned then
                flag3 = false
                return
            end
            save:Save("_seenUpdateVersion", v13)
            save:Flush()
            flag3 = false
        end

        local function fn60(name, ...)
            local v19 = table.pack(...)
            local v20

            local function fn61()
                if not v20 then
                    v20 = table.pack(arg:MakeOverlay(table.unpack(v19, 1, v19.n)))
                    local v21 = v20[3]
                    v20[1].Name = name
                    v21.Name = "OnboardingBlocker"
                end

                v20[4]()
            end

            local function fn62()
                if v20 then
                    v20[5]()
                end
            end

            local function fn63()
                local flag5 = v20 ~= nil
                if flag5 then
                    return (v20[6]())
                end
                return flag5
            end

            return fn61, fn62, fn63
        end

        local TutorialPrompt
        TutorialPrompt, v14, v15 =
            fn60("TutorialPrompt", "Welcome", v3.Icons.info, 460, 360, fn53, fn52, "A quick introduction")
        UpdateLogDialog, v16 = fn60("UpdateLogDialog", "Update Log", v3.Icons.info, 500, 480, fn59, fn58, "What's new")

        arg.OnIntroFinished = function()
            if flag4 then
                return
            end

            if flag3 then
                return
            end

            if arg.Cleaned then
                return
            end

            if config.Tutorial ~= false then
                if save:Get("_tutorialSeen") == true and not fn46() then
                    return
                end
            elseif not fn46() then
                return
            end

            flag4 = true

            task.spawn(function()
                while not arg.Cleaned and (not arg.UIVisible or arg.Minimized or arg:PanelOpen() or arg.OpenDropdown) do
                    task.wait(0.25)
                end

                flag4 = false
                if arg.Cleaned then
                    return
                end

                if config.Tutorial ~= false then
                    if save:Get("_tutorialSeen") == true and not fn46() then
                        return
                    end
                elseif not fn46() then
                    return
                end

                flag3 = true
                str3 = nil

                if config.Tutorial ~= false then
                    if save:Get("_tutorialSeen") ~= true then
                        TutorialPrompt()
                        return
                    end
                    fn50()
                    return
                end

                fn50()
            end)
        end
    end

    index2.StopIntro = function(arg)
        arg.IntroToken = (arg.IntroToken or 0) + 1

        if arg.Intro then
            local v13, v14, v15 = ipairs(arg.Intro:GetDescendants())

            for _, value in v13, v14, v15 do
                if value:IsA("GuiObject") then
                    motor.CancelAll(value)
                end
            end

            arg.Intro.Visible = false
        end
    end

    local function sealIntro(arg)
        if arg.Lite then
            return
        end

        if arg.Intro and arg.IntroLeft and arg.IntroRight then
            if arg.Minimized or arg.Minimizing then
                arg:StopIntro()
                if arg.OnIntroFinished then
                    task.defer(arg.OnIntroFinished)
                    return
                end
                return
            end

            arg:StopIntro()
            local intro = arg.Intro
            local introLeft = arg.IntroLeft
            local introRight = arg.IntroRight
            local introToken = arg.IntroToken
            intro.Visible = true

            if arg.IntroHint then
                arg.IntroHint.Visible = false
            end

            if arg.IntroCover then
                arg.IntroCover.Visible = false
            end

            introLeft.Position = UDim2.new(-0.5, 0, 0, 0)
            introRight.Position = UDim2.new(0.5, 0, 0, 0)
            local v13, v14, v15 = ipairs(arg.IntroImages or {})

            for _, value in v13, v14, v15 do
                value.ImageTransparency = 0.08
            end

            local v16, v17, v18 = ipairs(arg.IntroEdges or {})

            for _, guiObject in v16, v17, v18 do
                guiObject.BackgroundTransparency = 0.45
            end

            local v19, v20, v21 = ipairs(arg.IntroCracks or {})

            for _, guiObject in v19, v20, v21 do
                guiObject.BackgroundTransparency = 0.08
            end

            motor.Tween(introLeft, { Position = UDim2.new(0, 0, 0, 0) }, 0.22, "Quint.Out")
            motor.Tween(introRight, { Position = UDim2.new(0, 0, 0, 0) }, 0.22, "Quint.Out")
            local v22, v23, v24 = ipairs(arg.IntroCracks or {})

            for _, value in v22, v23, v24 do
                motor.Tween(value, { BackgroundTransparency = 1 }, 0.2, "Quad.Out")
            end

            local v25, v26, v27 = ipairs(arg.IntroEdges or {})

            for _, value in v25, v26, v27 do
                motor.Tween(value, { BackgroundTransparency = 1 }, 0.2, "Sine.Out")
            end

            local v28, v29, v30 = ipairs(arg.IntroImages or {})

            for _, value in v28, v29, v30 do
                motor.Tween(value, { ImageTransparency = 0.72 }, 0.22, "Sine.Out")
            end

            task.delay(0.24, function()
                if introToken == arg.IntroToken and not arg.UIVisible and intro.Parent then
                    intro.Visible = false
                end
            end)
        end
    end

    index2.SealIntro = sealIntro

    index2.PlayIntro = function(arg)
        if arg.Lite then
            return
        end

        if arg.Body and arg.HomeTab then
            if arg.Minimized then
                if arg.OnIntroFinished then
                    task.defer(arg.OnIntroFinished)
                    return
                end
                return
            end

            if not arg.Intro then
                local v13 = arg:Theme()

                local TextButton = h("TextButton", {
                    Name = "AvatarIntro",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = "",
                    AutoButtonColor = false,
                    Active = true,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 70,
                    Children = { corner(v.Radius.Window) },
                }, arg.Body)

                arg.Intro = TextButton

                local CanvasGroup = h("CanvasGroup", {
                    Name = "IntroMask",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    ClipsDescendants = true,
                    ZIndex = 70,
                    Children = { corner(v.Radius.Window) },
                }, TextButton)

                local tbl11 = { 0, -7, 6, -8, 7, -6, 8, -5, 0 }
                local tbl12 = { { 0, 0, 0.5, -140, 1, 0, 0 } }

                for i = 1, 8 do
                    tbl12[#tbl12 + 1] = { 0.5, -140 + (i - 1) * 35, 0, 35, 0, -(i - 1) * 35, tbl11[i] }
                end

                tbl12[#tbl12 + 1] = { 0.5, 140, 0.5, -140, 0, -280, 0 }
                arg.IntroImages = {}
                arg.IntroEdges = {}

                local function fn46(name, arg2)
                    local Frame = h("Frame", {
                        Name = name,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, 0),
                        ZIndex = 71,
                    }, CanvasGroup)

                    local v14, v15, v16 = ipairs(tbl12)

                    for _, value in v14, v15, v16 do
                        local v17 = value[7]

                        local guiObject = {
                            Name = "ShardSlice",
                            BackgroundColor3 = v13.Body,
                            BorderSizePixel = 0,
                            ClipsDescendants = true,
                        }

                        local udim2 = UDim2.new
                        local n15, n16

                        if arg2 then
                            n15 = 0
                            n16 = 0
                        else
                            n15 = 0.5
                            n16 = v17
                        end

                        guiObject.Position = udim2(n15, n16, value[1], value[2])
                        local udim22 = UDim2.new
                        local n17

                        if arg2 then
                            n17 = v17 or -v17
                        else
                            n17 = -v17
                        end

                        guiObject.Size = udim22(0.5, n17, value[3], value[4])
                        guiObject.ZIndex = 71
                        local Frame2 = h("Frame", guiObject, Frame)

                        local guiObject2 = {
                            Name = "Avatar",
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Image = v3.Logo,
                            ScaleType = Enum.ScaleType.Fit,
                            ImageTransparency = 1,
                        }

                        local udim23 = UDim2.new
                        local n18

                        if arg2 then
                            n18 = 1
                        else
                            n18 = 0
                        end

                        guiObject2.Position = udim23(n18, -130 - v17, value[5], value[6])
                        guiObject2.Size = UDim2.new(0, 260, 0, 280)
                        guiObject2.ZIndex = 72
                        local ImageLabel = h("ImageLabel", guiObject2, Frame2)

                        local guiObject3 = {
                            Name = "SoftEdge",
                            BackgroundColor3 = v13.BodyLit,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                        }

                        local udim24 = UDim2.new
                        local n19, n20

                        if arg2 then
                            n19 = 1
                            n20 = -10
                        else
                            n19 = 0
                            n20 = 0
                        end

                        guiObject3.Position = udim24(n19, n20, 0, 0)
                        guiObject3.Size = UDim2.new(0, 10, 1, 0)
                        guiObject3.ZIndex = 73
                        local children = {}
                        local tbl13 = { Rotation = 0 }
                        local numberSequence = NumberSequence.new
                        local tbl14 = {}
                        local new = NumberSequenceKeypoint.new
                        local n21

                        if arg2 then
                            n21 = 1
                        else
                            n21 = 0
                        end

                        local v18 = new(0, n21)
                        local new2 = NumberSequenceKeypoint.new
                        local n22

                        if arg2 then
                            n22 = 0
                        else
                            n22 = 1
                        end

                        local v19 = table.pack(new2(1, n22))
                        tbl14[1] = v18

                        do
                            local values = table.pack(table.unpack(v19, 1, v19.n))
                            table.move(values, 1, values.n, 2, tbl14)
                        end

                        tbl13.Transparency = numberSequence(tbl14)

                        do
                            local values = table.pack(h("UIGradient", tbl13))
                            table.move(values, 1, values.n, 1, children)
                        end

                        guiObject3.Children = children
                        local Frame3 = h("Frame", guiObject3, Frame2)
                        arg.IntroImages[#arg.IntroImages + 1] = ImageLabel
                        arg.IntroEdges[#arg.IntroEdges + 1] = Frame3
                    end

                    return Frame, 524834327
                end

                arg.IntroLeft = fn46("LeftShard", true)
                arg.IntroRight = fn46("RightShard", false)

                arg.IntroCover = h("ImageLabel", {
                    Name = "IntactAvatar",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = v3.Logo,
                    ScaleType = Enum.ScaleType.Fit,
                    ImageTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 260, 0, 280),
                    ZIndex = 74,
                }, CanvasGroup)

                arg.IntroCracks = {}

                for i = 1, 8 do
                    local v14 = tbl11[i]
                    local v15 = tbl11[i + 1]

                    arg.IntroCracks[#arg.IntroCracks + 1] = h("Frame", {
                        Name = "Crack",
                        BorderSizePixel = 0,
                        BackgroundColor3 = v13.AccentLight,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0.5, v14 - 1, 0.5, -140 + (i - 1) * 35),
                        Size = UDim2.new(0, 2, 0, 35),
                        ZIndex = 75,
                    }, CanvasGroup)

                    arg.IntroCracks[#arg.IntroCracks + 1] = h("Frame", {
                        Name = "Crack",
                        BorderSizePixel = 0,
                        BackgroundColor3 = v13.AccentLight,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0.5, math.min(v14, v15) - 1, 0.5, -140 + i * 35 - 1),
                        Size = UDim2.fromOffset(math.abs(v15 - v14) + 2, 2),
                        ZIndex = 75,
                    }, CanvasGroup)
                end

                arg.IntroHint = v3.text(arg, "Tap to skip", "Cap", {
                    Name = "IntroHint",
                    TextSize = 12,
                    TextTransparency = 0.2,
                    Align = Enum.TextXAlignment.Center,
                    Anchor = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -14),
                    Size = UDim2.new(0, 150, 0, 20),
                    ZIndex = 74,
                    Parent = TextButton,
                })

                TextButton.Activated:Connect(function()
                    arg:StopIntro()

                    if arg.OnIntroFinished then
                        arg.OnIntroFinished()
                    end
                end)
            end

            arg:StopIntro()
            local introToken = arg.IntroToken
            local intro = arg.Intro
            local introLeft = arg.IntroLeft
            local introRight = arg.IntroRight
            introLeft.Position = UDim2.new(0, 0, 0, 0)
            introRight.Position = UDim2.new(0, 0, 0, 0)
            local introCover = arg.IntroCover
            local introCover2 = arg.IntroCover
            arg.IntroCover.Image = v3.Logo
            introCover.ImageTransparency = 1
            introCover2.Visible = true
            local v13, v14, v15 = ipairs(arg.IntroImages)

            for _, guiObject in v13, v14, v15 do
                guiObject.Image = v3.Logo
                guiObject.ImageTransparency = 1
            end

            local v16, v17, v18 = ipairs(arg.IntroEdges)

            for _, guiObject in v16, v17, v18 do
                guiObject.BackgroundTransparency = 1
            end

            arg.IntroHint.Visible = true
            local v19, v20, v21 = ipairs(arg.IntroCracks)

            for _, guiObject in v19, v20, v21 do
                guiObject.BackgroundTransparency = 1
            end

            intro.Visible = true

            task.spawn(function()
                local heroAvatar = arg.HomeTab.ScrollFrame:FindFirstChild("HeroAvatar", true)

                for i = 1, 12 do
                    if introToken ~= arg.IntroToken then
                        return
                    end

                    if arg.Cleaned then
                        return
                    end

                    if arg.UIVisible then
                        if arg.Lite then
                            return
                        end

                        if heroAvatar and heroAvatar.Image ~= "" and heroAvatar.Image ~= v3.Icons.user then
                            break
                        end
                        task.wait(0.1)
                        continue
                    end

                    return
                end

                if introToken ~= arg.IntroToken then
                    return
                end

                if arg.Cleaned then
                    return
                end

                if arg.UIVisible then
                    if arg.Lite then
                        return
                    end
                    heroAvatar = heroAvatar and heroAvatar.Image

                    if type(heroAvatar) ~= "string" then
                        heroAvatar = v3.Logo
                    elseif heroAvatar ~= "" then
                        if heroAvatar == v3.Icons.user then
                            heroAvatar = v3.Logo
                        end
                    else
                        heroAvatar = v3.Logo
                    end

                    arg.IntroCover.Image = heroAvatar
                    motor.Tween(arg.IntroCover, { ImageTransparency = 0 }, 0.24, "Sine.Out")
                    local v22, v23, v24 = ipairs(arg.IntroImages)

                    for _, guiObject in v22, v23, v24 do
                        guiObject.Image = heroAvatar
                        motor.Tween(guiObject, { ImageTransparency = 0 }, 0.24, "Sine.Out")
                    end

                    task.wait(0.48)
                    if introToken ~= arg.IntroToken then
                        return
                    end

                    if arg.Cleaned then
                        return
                    end

                    if arg.UIVisible then
                        if arg.Lite then
                            return
                        end
                        local v25, v26, v27 = ipairs(arg.IntroCracks)

                        for _, value in v25, v26, v27 do
                            motor.Tween(value, { BackgroundTransparency = 0.1 }, 0.12, "Quad.Out")
                        end

                        local v28, v29, v30 = ipairs(arg.IntroEdges)

                        for _, value in v28, v29, v30 do
                            motor.Tween(value, { BackgroundTransparency = 0.5 }, 0.12, "Sine.Out")
                        end

                        task.wait(0.16)
                        if introToken ~= arg.IntroToken then
                            return
                        end

                        if arg.Cleaned then
                            return
                        end

                        if arg.UIVisible then
                            if arg.Lite then
                                return
                            end
                            arg.IntroHint.Visible = false
                            arg.IntroCover.Visible = false
                            local v31, v32, v33 = ipairs(arg.IntroCracks)

                            for _, value in v31, v32, v33 do
                                motor.Tween(value, { BackgroundTransparency = 1 }, 0.25, "Quad.Out")
                            end

                            motor.Tween(introLeft, { Position = UDim2.new(-0.5, 0, 0, 0) }, 0.42, "Quint.InOut")
                            motor.Tween(introRight, { Position = UDim2.new(0.5, 0, 0, 0) }, 0.42, "Quint.InOut")
                            task.wait(0.46)

                            if introToken == arg.IntroToken then
                                arg:StopIntro()

                                if arg.OnIntroFinished then
                                    arg.OnIntroFinished()
                                end
                            end
                        end
                    end
                end
            end)
        end
    end

    index2.Reveal = function(arg, arg2, arg3)
        local toggleTransitionToken = arg3 or arg.ToggleTransitionToken or 0
        motor.Finish(arg.Body)
        motor.CancelAll(arg.Curtain)

        if arg.OpenScan then
            motor.CancelAll(arg.OpenScan)
            arg.OpenScan.Visible = false
        end

        arg.Body.BackgroundTransparency = arg.Save:Get("_opt_UITransparency", 0)
        local position = arg.Body.Position

        if arg.Lite or arg.Minimized or arg.Minimizing then
            motor.CancelAll(arg.Body)
            arg.Body.Position = position
            arg.Curtain.Visible = false
            arg.Body.Visible = true
        else
            arg.Body.Position = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset + 16)
            arg.Curtain.BackgroundTransparency = 0
            arg.Curtain.Visible = true
            arg.Body.Visible = true
            motor.Tween(arg.Body, { Position = position }, 0.45, "Quint.Out")

            if arg.OpenScan then
                arg.OpenScan.Position = UDim2.new(0, 12, 0, 0)
                arg.OpenScan.BackgroundTransparency = 0.2
                arg.OpenScan.Visible = true
                motor.Tween(
                    arg.OpenScan,
                    { Position = UDim2.new(0, 12, 1, -2), BackgroundTransparency = 1 },
                    0.34,
                    "Sine.InOut"
                )
            end

            motor.Tween(arg.Curtain, { BackgroundTransparency = 1 }, 0.34, "Sine.Out", function()
                local v13 = toggleTransitionToken
                local toggleTransitionToken2 = arg.ToggleTransitionToken

                if toggleTransitionToken2 then
                    if v13 ~= toggleTransitionToken2 then
                        return
                    end
                elseif v13 ~= 0 then
                    return
                end

                arg.Curtain.Visible = false

                if arg.OpenScan then
                    arg.OpenScan.Visible = false
                end
            end)
        end

        if arg.Lite or arg.Minimized or arg.Minimizing then
            if arg.OnIntroFinished then
                task.defer(arg.OnIntroFinished)
            end
        else
            arg:PlayIntro()
        end

        if arg.OnReveal then
            arg:OnReveal(arg2)
        end
    end

    index2.PresentUI = function(arg)
        arg.ToggleClose.Visible = true
        arg.ToggleLogo.Visible = true
        arg.UIVisible = true
        arg.Body.Visible = true
        arg:ClampBody()
        arg:Reveal(false)
        arg:ScheduleRefreshAllLayouts()
    end

    local function fn46(arg)
        if type(arg) ~= "number" then
            if type(arg) ~= "string" then
                return ""
            end

            if arg ~= "" then
                local v13 = tbl[arg]
                if v13 then
                    return v13
                end
                local v14 = v3.Icons[arg]
                if v14 then
                    return v14
                end

                if arg:find("rbx", 1, true) and arg then
                    return arg
                end
                return ""
            end

            return ""
        end

        return "rbxassetid://" .. tostring(arg)
    end

    local function fn47(arg, arg2)
        return h("ScrollingFrame", {
            Name = arg2 or "TabPage",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 2,
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            ScrollBarThickness = 0,
            ScrollBarImageTransparency = 1,
            ScrollingDirection = Enum.ScrollingDirection.X,
            ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            Visible = false,
            Children = {
                h("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 18),
                }),
            },
        }, arg.Container)
    end

    local function fn48(arg, arg2, guiObject, arg3)
        local v13 = math.ceil(fn35(guiObject.Text, guiObject.TextSize, guiObject.Font))
        local n15 = n12 * 2 + (arg3 and n14 + n13 or 0) + v13
        guiObject.Size = UDim2.new(0, v13, 1, 0)
        arg2.Size = UDim2.new(1, 0, 1, 0)
        arg.Size = UDim2.fromOffset(n15, 34)
    end

    index2.AddTab = function(arg, arg2, arg3, arg4)
        if type(arg2) == "table" then
            arg3 = arg2.Icon or arg2[2] or arg3

            if arg2.Condition ~= nil then
                arg4 = arg2.Condition
            end

            arg2 = arg2.Title or arg2.Name or arg2.Text or arg2[1]
        end

        if not fn15(arg4) then
            return obj
        end

        local title = tostring(arg2 or "Tab")
        local v13 = arg:Theme()
        local image = fn46(arg3)
        local hasIcon = image ~= ""
        local order = #arg.Tabs + 1

        local button = h("TextButton", {
            Name = "Tab",
            BackgroundColor3 = v13.Card,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            Size = UDim2.fromOffset(n12 * 2, 34),
            LayoutOrder = order,
            ZIndex = 4,
            Children = { corner(v.Radius.Tile) },
        }, arg.TabScroll)

        -- MoveIndicator parents the sliding highlight into "Rail"
        local rail = h("Frame", {
            Name = "Rail",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 1,
        }, button)

        local content = h("Frame", {
            Name = "Content",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 3,
            Children = {
                h("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, n13),
                }),
            },
        }, button)

        local icon

        if hasIcon then
            icon = v3.icon(content, image, n14, v13.SubText, { Name = "Icon", LayoutOrder = 1, ZIndex = 5 })
        end

        local label = tLabel(title, {
            Name = "Label",
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            Color = v13.SubText,
            Size = UDim2.new(0, 0, 1, 0),
            ZIndex = 5,
            Parent = content,
        })
        label.LayoutOrder = 2
        label.TextXAlignment = Enum.TextXAlignment.Center

        local function resize()
            fn48(button, rail, label, hasIcon)
        end

        resize()

        local scrollFrame = fn47(arg, "TabPage_" .. order)
        local tab = setmetatable({}, index3)
        tab.Window = arg
        tab.Title = title
        tab.Button = button
        tab.Label = label
        tab.Icon = icon
        tab.ScrollFrame = scrollFrame
        tab.Sections = {}

        table.insert(arg.Tabs, tab)
        arg.PageOwner[scrollFrame] = tab

        -- language or font changes alter the text width
        arg:Bind(label:GetPropertyChangedSignal("Text"), resize)
        arg:Bind(label:GetPropertyChangedSignal("Font"), resize)

        arg:Bind(button.Activated, function()
            arg:BumpAction()
            arg:OpenPage(tab.LastPage or scrollFrame, button)
        end)

        table.insert(arg.ThemeHooks, function()
            if button.Parent then
                arg:PaintTab(tab, tab.Shown == "active", true)

                if icon then
                    local theme = arg:Theme()
                    icon.ImageColor3 = tab.Shown == "active" and theme.AccentLight or theme.SubText
                end
            end
        end)

        if icon then
            arg:Bind(label:GetPropertyChangedSignal("TextColor3"), function()
                local theme = arg:Theme()
                icon.ImageColor3 = tab.Shown == "active" and theme.AccentLight or theme.SubText
            end)
        end

        arg:PaintTab(tab, false, true)

        if arg.FirstTab then
            arg.FirstTab = false
            arg:ActivateScroll(scrollFrame, button, nil, true)
        end

        if arg.TopFrame then
            arg:LayoutHeader()
        end

        return tab
    end

    index2.BumpAction = function(arg)
        arg.Stats.actions = arg.Stats.actions + 1
    end

    index2.TrackActive = function(arg, arg2)
        table.insert(arg.ActiveFns, arg2)
        arg:ActiveChanged()
        return arg2
    end

    index2.ActiveChanged = function(arg)
        if arg.OnActiveChanged then
            arg:OnActiveChanged()
        end
    end

    local function fn49(arg)
        local str3

        if arg ~= 1 then
            str3 = " functions"
        else
            str3 = " function"
        end

        return arg .. str3
    end

    index2.IsBulkOffEligible = function(self, arg)
        return arg.BulkOff ~= false
    end

    index2.TurnAllOff = function(arg)
        local turnedOff = {}
        local v13, v14, v15 = ipairs(arg.ActiveFns)

        for _, value in v13, v14, v15 do
            local ok, result = pcall(value.Get)

            if ok and result and arg:IsBulkOffEligible(value) then
                turnedOff[#turnedOff + 1] = value
            end
        end

        if #turnedOff ~= 0 then
            local v16, v17, v18 = ipairs(turnedOff)

            for _, value in v16, v17, v18 do
                pcall(value.Set, false)
            end

            arg.TurnedOff = turnedOff

            arg.Library:Notify({
                Title = "Active Functions",
                Description = "Turned off " .. fn49(#turnedOff) .. ".",
                Icon = "power",
                Buttons = {
                    {
                        Text = "Undo",
                        Callback = function()
                            arg:RestoreActive()
                        end,
                    },
                },
            }, { Time = 8 })

            arg:ActiveChanged()
            return #turnedOff
        end

        return 0
    end

    index2.RestoreActive = function(arg)
        local turnedOff = arg.TurnedOff
        arg.TurnedOff = nil
        local v13 = ipairs
        turnedOff = turnedOff or {}
        local count = 0

        for _, value in v13(turnedOff) do
            local ok, result = pcall(value.Get)

            if ok and not result then
                pcall(value.Set, true)
                count += 1
            end
        end

        if count > 0 then
            arg.Library:Notify({
                Title = "Active Functions",
                Description = "Switched " .. fn49(count) .. " back on.",
                Icon = "power",
            }, { Time = 2 })
        end

        arg:ActiveChanged()
        return count
    end

    index2.Track = function(arg, arg2)
        if arg2 then
            table.insert(arg.Connections, arg2)
            return arg2
        end
        return arg2
    end

    index2.Bind = function(arg, arg2, arg3)
        return arg:Track(arg2:Connect(arg3))
    end

    index2.Cleanup = function(arg)
        if arg.Cleaned then
            return
        end
        arg.Cleaned = true
        arg.Destroyed = true
        arg:StopIntro()

        if arg.OpenScan then
            motor.CancelAll(arg.OpenScan)
        end

        if arg.Curtain then
            motor.CancelAll(arg.Curtain)
        end

        local v13, v14, v15 = ipairs(arg.CleanupHooks)

        for _, value in v13, v14, v15 do
            pcall(value)
        end

        arg.CleanupHooks = {}
        local v16, v17, v18 = ipairs(arg.Connections)

        for _, connection in v16, v17, v18 do
            pcall(connection.Disconnect, connection)
        end

        arg.Connections = {}
        arg.Save:Flush()
        local windows = arg.Library.Windows

        for i = #windows, 1, -1 do
            if windows[i] == arg then
                table.remove(windows, i)
            end
        end

        arg:StopPerf()

        if arg.Save and arg.Save.Flush then
            pcall(arg.Save.Flush, arg.Save)
        end

        if arg.Lite then
            local v19, v20, v21 = ipairs(windows)
            local lite = false

            for _, value in v19, v20, v21 do
                if value.Lite then
                    lite = true
                end
            end

            motor.Lite = lite
        end
    end

    index2.DestroyWithSticker = function(arg)
        if arg.DestroyingWithSticker then
            return
        end

        if arg.Body and arg.Body.Parent then
            arg.DestroyingWithSticker = true

            local Frame = h("Frame", {
                Name = "DestroyCrySticker",
                BackgroundColor3 = Color3.new(1, 1, 1),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -12, 0, -14),
                Size = UDim2.new(0, 44, 0, 44),
                Rotation = 14,
                ZIndex = 95,
                Active = false,
                Children = { corner(13), stroke(arg:Theme().Accent, 0.2, 1.5) },
            }, arg.Body)

            local UIScale = h("UIScale", { Scale = 0.35 }, Frame)

            local TextLabel = h("TextLabel", {
                Name = "CryingFace",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                Text = "😭",
                Font = Enum.Font.GothamBold,
                TextSize = 28,
                TextTransparency = 1,
                TextColor3 = Color3.fromRGB(35, 30, 45),
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
                ZIndex = 96,
                Active = false,
            }, Frame)

            motor.Tween(
                Frame,
                { Position = UDim2.new(1, -12, 0, 12), Rotation = -7, BackgroundTransparency = 0 },
                0.22,
                "Back.Out"
            )
            motor.Tween(UIScale, { Scale = 1 }, 0.22, "Back.Out")
            motor.Tween(TextLabel, { TextTransparency = 0 }, 0.12, "Sine.Out")

            task.delay(0.58, function()
                if arg.ScreenGui and arg.ScreenGui.Parent then
                    arg:Destroy()
                end
            end)
        end
    end

    index2.Destroy = function(arg)
        if arg.ScreenGui and arg.ScreenGui.Parent then
            arg.ScreenGui:Destroy()
        end

        arg:Cleanup()
    end

    index3.LayoutColumns = function(arg)
        local window = arg.Window
        local list = {}
        local v13, v14, v15 = ipairs(arg.Sections)

        for _, value in v13, v14, v15 do
            if value.Scroll.Visible then
                table.insert(list, value)
            end
        end

        local n15 = math.max(window.ContentW - 24, 1)
        local n16 = math.max(1, math.floor((n15 + 18) / 288))
        local n17 = math.min(math.max(#list, 1), math.min(3, n16))
        local n18 = math.min(math.floor((n15 - 18 * (n17 - 1)) / n17), arg.MaxColumn or 440)
        local v16, v17, v18 = ipairs(list)

        for _, value in v16, v17, v18 do
            value.Scroll.Size = UDim2.new(0, n18, 1, 0)
        end
    end

    index3.LayoutAll = function(arg)
        arg:LayoutColumns()
    end

    index3.DefaultPage = function(arg)
        return arg.ScrollFrame
    end

    index3.AddSection = function(tab, arg)
        if fn15(arg) then
            local window = tab.Window

            local ScrollingFrame = h("ScrollingFrame", {
                Name = "SectionScroll",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Active = true,
                Size = UDim2.new(0, 280, 1, 0),
                LayoutOrder = #tab.Sections + 1,
                ScrollBarThickness = 0,
                ScrollBarImageColor3 = window:Theme().Line,
                ScrollBarImageTransparency = 1,
                ScrollingDirection = Enum.ScrollingDirection.Y,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(),
                ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            }, tab.ScrollFrame)

            local UIListLayout = h("UIListLayout", {
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 18),
            }, ScrollingFrame)

            h(
                "UIPadding",
                { PaddingTop = UDim.new(0, 2), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 28) },
                ScrollingFrame
            )
            local obj5 = setmetatable({}, index4)
            obj5.Tab = tab
            obj5.Window = window
            obj5.Scroll = ScrollingFrame
            obj5.Layout = UIListLayout
            obj5.MenuCount = 0
            table.insert(tab.Sections, obj5)
            tab:LayoutColumns()
            return obj5
        end

        return obj
    end

    index4.AddMenu = function(section, title, arg)
        local icon
        local description

        if type(title) == "table" then
            local title2 = title.Title or title.Name or title.Text or "Section"
            icon = title.Icon
            description = title.Description or title.Desc

            if title.Condition ~= nil then
                arg = title.Condition
            end

            title = title2
        end

        if fn15(arg) then
            local window = section.Window
            local v13 = window:Theme()
            section.MenuCount = section.MenuCount + 1
            local v14 = stroke(v13.Line, 0.72, 1)

            local Frame = h("Frame", {
                Name = "Section",
                BackgroundColor3 = v13.Well,
                BackgroundTransparency = 0.38,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = section.MenuCount,
                ClipsDescendants = false,
                Children = {
                    corner(14),
                    v14,
                    h("UIListLayout", {
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 8),
                    }),
                    v2.padding(10, 10, 12, 10),
                },
            }, section.Scroll)

            local flag3 = type(description) == "string"
            local n15

            if flag3 then
                flag3 = description ~= ""

                if flag3 then
                    n15 = 54
                else
                    n15 = 38
                end
            else
                n15 = 38
            end

            local Frame2 = h("Frame", {
                Name = "SectionHeader",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, n15),
                LayoutOrder = -1,
                ZIndex = 3,
            }, Frame)

            local v15, sliders

            if type(icon) ~= "string" then
                v15 = nil
                sliders = fn46(icon) or v3.Icons.sliders
            else
                v15 = string.lower(icon)

                if v15 then
                    sliders = tbl2[v15] or fn46(icon) or v3.Icons.sliders
                else
                    v15 = nil
                    sliders = fn46(icon) or v3.Icons.sliders
                end
            end

            if sliders == "" then
                sliders = v3.Icons.sliders
            end

            local guiObject, guiObject2 = v3.iconTile(window, Frame2, sliders, 28, {
                Anchor = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 0, 0.5, 0),
                Fill = v13.AccentSoft,
                Color = v13.AccentLight,
                Radius = 9,
                Ratio = 0.56,
            })

            local UIGradient =
                h("UIGradient", { Color = ColorSequence.new(v13.AccentSoft, v13.Accent), Rotation = 45 }, guiObject)
            local v16 = stroke(v13.AccentLight, 0.78, 1)
            v16.Parent = guiObject

            if v15 and not (tbl2[v15] or icon:find("^rbxasset") or icon:match("^%d+$")) then
                tbl3[#tbl3 + 1] = { Name = v15, Image = guiObject2 }

                if not (flag or flag2) then
                    fn17()
                end
            end

            local str3 = title or "Section"
            local guiObject3 = { Name = "SectionTitle", Font = Enum.Font.GothamBold, TextSize = 15, Color = v13.Text }
            local udim2 = UDim2.new
            local n16

            if flag3 then
                n16 = 4
            else
                n16 = 0
            end

            guiObject3.Position = udim2(0, 38, 0, n16)
            local udim22 = UDim2.new
            local n17

            if flag3 then
                n17 = 21
            else
                n17 = n15 - 2
            end

            guiObject3.Size = udim22(1, -42, 0, n17)
            local top

            if flag3 then
                top = Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
            else
                top = Enum.TextYAlignment.Center
            end

            guiObject3.VAlign = top
            guiObject3.Truncate = true
            guiObject3.ZIndex = 4
            guiObject3.Parent = Frame2
            local guiObject4 = tLabel(str3, guiObject3)
            local v17
            local v18

            if flag3 then
                v18 = tLabel(description, {
                    Name = "SectionDescription",
                    Font = Enum.Font.Gotham,
                    TextSize = 11,
                    Color = v13.SubText,
                    Position = UDim2.new(0, 38, 0, 25),
                    Size = UDim2.new(1, -42, 0, 18),
                    Truncate = true,
                    ZIndex = 4,
                    Parent = Frame2,
                })
            else
                v18 = v17
            end

            local Frame3 = h("Frame", {
                Name = "AccentUnderline",
                BackgroundColor3 = v13.AccentLight,
                BackgroundTransparency = 0.48,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 38, 1, -1),
                Size = UDim2.new(1, -42, 0, 1),
                ZIndex = 4,
            }, Frame2)

            table.insert(window.ThemeHooks, function()
                if Frame.Parent then
                    local v19 = window:Theme()
                    Frame.BackgroundColor3 = v19.Well
                    v14.Color = v19.Line
                    guiObject.BackgroundColor3 = v19.AccentSoft
                    UIGradient.Color = ColorSequence.new(v19.AccentSoft, v19.Accent)
                    v16.Color = v19.AccentLight
                    guiObject2.ImageColor3 = v19.AccentLight
                    guiObject4.TextColor3 = v19.Text

                    if v18 then
                        v18.TextColor3 = v19.SubText
                    end

                    Frame3.BackgroundColor3 = v19.AccentLight
                end
            end)

            local obj5 = setmetatable({}, index5)
            obj5.Section = section
            obj5.Window = window
            obj5.Title = title
            obj5.Frame = Frame
            obj5.InnerSection = Frame
            return obj5
        end

        return obj
    end

    index4.addSubTab = function(arg, options, arg2)
        if type(options) == "table" then
            options = options.Name or options.Title or "SubTab"
        end

        return (arg:AddMenu(options or "Main", arg2))
    end

    local function fn50(arg, arg2)
        if arg2 then
            arg.Window.Save:RegisterKey(arg2)
            return arg.Window.Save:Get(arg2, nil)
        end
        return nil
    end

    local function fn51(arg, arg2, arg3)
        if arg2 then
            arg.Window.Save:RegisterControl(arg2, arg3)
        end
    end

    index5.addSubMenu = function(arg, arg2, arg3)
        if type(arg2) == "table" then
            local name = arg2.Name or arg2.Title or arg2.Text or "SubMenu"
            local condition = arg2.Condition

            if condition then
                arg2 = name
                arg3 = condition
            else
                arg2 = name
            end
        end

        if fn15(arg3) then
            local subMenuState = arg.SubMenuState
            local subMenuState2

            if subMenuState then
                subMenuState2 = subMenuState
            else
                subMenuState2 = { Pages = {} }
                arg.SubMenuState = subMenuState2
                local window = arg.Window
                local v13 = window:Theme()
                subMenuState2.BarStroke = stroke(v13.Line, 0.58, 1)

                subMenuState2.Bar = h("Frame", {
                    Name = "MenuSubMenuBar",
                    BackgroundColor3 = v13.Well,
                    BackgroundTransparency = 0.28,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 36),
                    LayoutOrder = 0,
                    ZIndex = 4,
                    Children = { corner(6), subMenuState2.BarStroke },
                }, arg.Frame)

                subMenuState2.Scroll = h("ScrollingFrame", {
                    Name = "MenuSubMenuScroll",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = true,
                    Size = UDim2.new(1, 0, 1, 0),
                    ScrollBarThickness = 0,
                    ScrollBarImageTransparency = 1,
                    ScrollingDirection = Enum.ScrollingDirection.X,
                    AutomaticCanvasSize = Enum.AutomaticSize.X,
                    CanvasSize = UDim2.new(),
                    ClipsDescendants = true,
                    ZIndex = 5,
                    Children = {
                        h("UIListLayout", {
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 5),
                        }),
                        v2.padding(3, 3, 3, 3),
                    },
                }, subMenuState2.Bar)

                subMenuState2.LayoutTabs = function()
                    local n15 = #subMenuState2.Pages

                    if n15 ~= 0 then
                        local n16 = math.clamp(
                            (
                                subMenuState2.Scroll.AbsoluteSize.X / math.max(window.UIScale.Scale, 0.01)
                                - 8
                                - 5 * (n15 - 1)
                            ) / n15,
                            104,
                            196
                        )
                        local v14, v15, v16 = ipairs(subMenuState2.Pages)

                        for _, value in v14, v15, v16 do
                            value.Button.Size = UDim2.fromOffset(n16, 28)
                        end
                    end
                end

                subMenuState2.Reveal = function(arg4, arg5)
                    local scroll = subMenuState2.Scroll
                    local n15 = math.max(window.UIScale.Scale, 0.01)
                    local n16 = (arg4.Button.AbsolutePosition.X - scroll.AbsolutePosition.X) / n15
                    local n17 = arg4.Button.AbsoluteSize.X / n15
                    local n18 = scroll.AbsoluteSize.X / n15
                    local x = scroll.CanvasPosition.X
                    local n19

                    if not (n16 < 0) then
                        if not (n18 < n16 + n17) then
                            n19 = x
                        else
                            n19 = math.max(0, x + n16 + n17 - n18)
                        end
                    else
                        n19 = math.max(0, x + n16)
                    end

                    if not (math.abs(n19 - x) > 0.5) then
                        return
                    end
                    motor.CancelAll(scroll)
                    if arg5 then
                        motor.Tween(scroll, { CanvasPosition = Vector2.new(n19, 0) }, 0.2, "Quad.Out")
                        return
                    end
                    scroll.CanvasPosition = Vector2.new(n19, 0)
                end

                subMenuState2.Select = function(active, arg4)
                    if active then
                        local active2 = subMenuState2.Active
                        subMenuState2.Active = active
                        local v14 = window:Theme()
                        local v15, v16, v17 = ipairs(subMenuState2.Pages)

                        for _, value in v15, v16, v17 do
                            local visible = value == active
                            value.Page.Visible = visible
                            motor.CancelAll(value.Scale)
                            local n15, accentSoft, text

                            if visible then
                                if arg4 then
                                    if active2 ~= active then
                                        value.Scale.Scale = 0.975
                                        local tween = motor.Tween
                                        local scale = value.Scale
                                        local tbl11 = { Scale = 1 }
                                        local n16

                                        if window.Lite then
                                            n16 = 0.16
                                        else
                                            n16 = 0.24
                                        end

                                        tween(scale, tbl11, n16, "Quint.Out")
                                    else
                                        value.Scale.Scale = 1
                                    end
                                else
                                    value.Scale.Scale = 1
                                end

                                n15 = 0.08
                                accentSoft = v14.AccentSoft or v14.Card
                                text = v14.Text or v14.SubText
                            else
                                value.Scale.Scale = 1
                                n15 = 1
                                accentSoft = v14.Card
                                text = v14.SubText
                            end

                            if arg4 then
                                motor.Tween(
                                    value.Button,
                                    { BackgroundColor3 = accentSoft, BackgroundTransparency = n15, TextColor3 = text },
                                    0.18,
                                    "Quad.Out"
                                )
                            else
                                motor.Set(
                                    value.Button,
                                    { BackgroundColor3 = accentSoft, BackgroundTransparency = n15, TextColor3 = text }
                                )
                            end
                        end

                        subMenuState2.Reveal(active, arg4)
                    end
                end

                subMenuState2.Bar:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                    subMenuState2.LayoutTabs()

                    if subMenuState2.Active then
                        subMenuState2.Reveal(subMenuState2.Active, false)
                    end
                end)

                table.insert(window.ThemeHooks, function()
                    if arg.Frame.Parent then
                        local v14 = window:Theme()
                        subMenuState2.Select(subMenuState2.Active, false)
                        subMenuState2.Bar.BackgroundColor3 = v14.Well
                        subMenuState2.BarStroke.Color = v14.Line
                    end
                end)
            end

            local visible = #subMenuState2.Pages == 0

            local Frame = h("Frame", {
                Name = "MenuSubPage",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = #subMenuState2.Pages + 1,
                Visible = visible,
                Children = { v2.listLayout(8, false, Enum.HorizontalAlignment.Left) },
            }, arg.Frame)

            local UIScale = h("UIScale", { Scale = 1 }, Frame)

            local TextButton = h("TextButton", {
                Name = "MenuSubTab",
                BackgroundColor3 = arg.Window:Theme().Card,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = arg2,
                TextColor3 = arg.Window:Theme().SubText,
                Font = Enum.Font.GothamBold,
                TextSize = 12,
                Size = UDim2.new(0, 120, 0, 28),
                AutomaticSize = Enum.AutomaticSize.None,
                TextTruncate = Enum.TextTruncate.AtEnd,
                LayoutOrder = #subMenuState2.Pages + 1,
                ZIndex = 6,
                Children = { corner(5), v2.padding(8, 0, 8, 0) },
            }, subMenuState2.Scroll)

            local tbl11 = { Page = Frame, Button = TextButton, Title = arg2, Scale = UIScale }
            table.insert(subMenuState2.Pages, tbl11)
            subMenuState2.LayoutTabs()

            TextButton.Activated:Connect(function()
                subMenuState2.Select(tbl11, true)
            end)

            TextButton.MouseEnter:Connect(function()
                if subMenuState2.Active ~= tbl11 then
                    motor.Tween(TextButton, { BackgroundTransparency = 0.72 }, 0.14, "Quad.Out")
                    return
                end
            end)

            TextButton.MouseLeave:Connect(function()
                if subMenuState2.Active ~= tbl11 then
                    motor.Tween(TextButton, { BackgroundTransparency = 1 }, 0.14, "Quad.Out")
                    return
                end
            end)

            if visible then
                local v13, v14, v15 = ipairs(arg.Frame:GetChildren())

                for _, value in v13, v14, v15 do
                    if
                        value:IsA("GuiObject")
                        and value ~= subMenuState2.Bar
                        and value ~= Frame
                        and value.Name ~= "SectionHeader"
                    then
                        value.Parent = Frame
                    end
                end

                subMenuState2.Select(tbl11, false)
                arg.InnerSection = Frame

                arg.SubMenuSelect = function()
                    subMenuState2.Select(subMenuState2.Pages[1], false)
                end

                local v16, v17, v18 = ipairs(arg.Window.SearchRegistry)

                for _, value in v16, v17, v18 do
                    if value.sectionFrame == arg.Frame then
                        value.SubMenuSelect = arg.SubMenuSelect
                    end
                end
            end

            local obj5 = setmetatable({}, index5)
            obj5.Section = arg.Section
            obj5.Window = arg.Window
            obj5.Title = arg.Title .. " / " .. arg2
            obj5.Frame = arg.Frame
            obj5.InnerSection = Frame

            obj5.SubMenuSelect = function()
                subMenuState2.Select(tbl11, false)
            end

            return obj5
        end

        return obj
    end

    index5.AddServerBrowser = function(arg, arg2)
        local tbl11

        if type(arg2) ~= "table" or not arg2 then
            tbl11 = {}
        else
            tbl11 = arg2
        end

        local window = arg.Window
        local v13 = window:Theme()

        local columns = tbl11.Columns
            or {
                { Key = "Event", Title = "Event" },
                { Key = "Item", Title = "Item" },
                { Key = "Players", Title = "Players" },
                { Key = "Seen", Title = "Seen" },
                { Key = "Job", Title = "Job" },
            }

        local n15 = math.max(1, #columns)
        local v14 = v3.card(
            window,
            arg.InnerSection,
            { Name = "ServerBrowser", Height = math.max(220, tonumber(tbl11.Height) or 360), Clip = true }
        )
        window:RegisterSearchable(v14, tbl11.Title or "Server Browser", arg, UDim2.new(0, 18, 0, 19))
        v3.text(
            window,
            tbl11.Title or "Server Browser",
            "Head",
            { Position = UDim2.new(0, 40, 0, 8), Size = UDim2.new(1, -52, 0, 22), Parent = v14, ZIndex = 3 }
        )

        local v15 = v3.text(window, "", "Sub", {
            Name = "ServerStatus",
            Position = UDim2.new(0, 12, 0, 33),
            Size = UDim2.new(1, -108, 0, 18),
            Truncate = true,
            Parent = v14,
            ZIndex = 3,
        })

        local TextButton = h("TextButton", {
            Name = "Refresh",
            BackgroundColor3 = v13.Tile,
            BorderSizePixel = 0,
            Position = UDim2.new(1, -92, 0, 27),
            Size = UDim2.new(0, 80, 0, 28),
            Text = tbl11.RefreshText or "Refresh",
            TextColor3 = v13.Text,
            Font = Enum.Font.GothamBold,
            TextSize = 12,
            AutoButtonColor = false,
            ZIndex = 3,
            Children = { corner(8) },
        }, v14)

        tRegister(TextButton, tbl11.RefreshText or "Refresh")

        local TextBox = h("TextBox", {
            Name = "ServerFilter",
            BackgroundColor3 = v13.Well,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 12, 0, 60),
            Size = UDim2.new(1, -24, 0, 36),
            Text = "",
            PlaceholderText = tbl11.Placeholder or "Filter servers...",
            ClearTextOnFocus = false,
            Font = Enum.Font.Gotham,
            TextSize = 13,
            TextColor3 = v13.Text,
            PlaceholderColor3 = v13.Mute,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 3,
            Children = { corner(8), h("UIPadding", { PaddingLeft = UDim.new(0, 12) }) },
        }, v14)

        local Frame = h("Frame", {
            Name = "ServerHeader",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 12, 0, 102),
            Size = UDim2.new(1, -24, 0, 25),
            ZIndex = 2,
        }, v14)

        local n16 = 0.78
        local v16, v17, v18 = ipairs(columns)

        for k, value in v16, v17, v18 do
            v3.text(window, tostring(value.Title or value.Key or ""), "Cap", {
                Position = UDim2.new((k - 1) * n16 / n15, 8, 0, 0),
                Size = UDim2.new(n16 / n15, -8, 1, 0),
                Truncate = true,
                Parent = Frame,
                ZIndex = 3,
            })
        end

        local ScrollingFrame = h("ScrollingFrame", {
            Name = "ServerRows",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 12, 0, 129),
            Size = UDim2.new(1, -24, 1, -141),
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.None,
            ScrollingDirection = Enum.ScrollingDirection.Y,
            ScrollBarThickness = 3,
            ZIndex = 2,
        }, v14)

        local v19 = v3.text(window, "", "Sub", {
            Name = "ServerEmpty",
            Position = UDim2.new(0, 18, 0, 150),
            Size = UDim2.new(1, -36, 0, 50),
            Wrapped = true,
            Align = Enum.TextXAlignment.Center,
            Parent = v14,
            ZIndex = 3,
        })

        local object =
            { Frame = v14, SearchBox = TextBox, Rows = {}, OnJoin = tbl11.OnJoin, OnRefresh = tbl11.OnRefresh }
        local tbl12 = {}
        local count = 0
        local flag3 = false
        local flag4 = false
        local v20
        local flag5 = false
        local flag6 = false
        local n17 = math.max(1, math.floor(tonumber(tbl11.MaxRows) or 100))
        local fn52

        fn52 = function()
            if flag3 then
                return
            end

            if v14.Parent then
                local v21, v22, v23 = ipairs(tbl12)

                for _, value in v21, v22, v23 do
                    value:Destroy()
                end

                tbl12 = {}
                local v24 = string.lower(TextBox.Text or "")
                local v25, v26, v27 = ipairs(object.Rows)
                local count2 = 0
                local n18 = 0

                for _, value in v25, v26, v27 do
                    if type(value) == "table" then
                        local tbl13 = {}
                        local v28, v29, v30 = ipairs(columns)

                        for k, value2 in v28, v29, v30 do
                            local v31 = value[value2.Key]
                            local str3

                            if v31 == nil then
                                str3 = ""
                            else
                                str3 = tostring(v31)
                            end

                            tbl13[k] = str3
                        end

                        if v24 == "" or string.find(string.lower(table.concat(tbl13, " ")), v24, 1, true) then
                            count2 += 1

                            if n18 < n17 then
                                local n19 = n18 + 1

                                local Frame2 = h("Frame", {
                                    Name = "ServerRow",
                                    BackgroundColor3 = v13.Well,
                                    BorderSizePixel = 0,
                                    Position = UDim2.fromOffset(0, n18 * 48),
                                    Size = UDim2.new(1, -4, 0, 42),
                                    ZIndex = 2,
                                    Children = { corner(8) },
                                }, ScrollingFrame)

                                tbl12[#tbl12 + 1] = Frame2
                                local v31, v32, v33 = ipairs(tbl13)

                                for k, value2 in v31, v32, v33 do
                                    v3.plain(window, value2, "Small", {
                                        Position = UDim2.new((k - 1) * n16 / n15, 8, 0, 0),
                                        Size = UDim2.new(n16 / n15, -8, 1, 0),
                                        Truncate = true,
                                        Parent = Frame2,
                                        ZIndex = 3,
                                    })
                                end

                                local button = {
                                    Name = "Join",
                                    BackgroundColor3 = v13.Accent,
                                    BorderSizePixel = 0,
                                    Position = UDim2.new(0.78, 2, 0, 5),
                                    Size = UDim2.new(1 - n16, -8, 0, 32),
                                }

                                local text

                                if v20 == value then
                                    text = "Joining..."
                                else
                                    text = tbl11.JoinText or "Join"
                                end

                                button.Text = text
                                button.TextColor3 = v13.OnAccent
                                button.Font = Enum.Font.GothamBold
                                button.TextSize = 12
                                button.AutoButtonColor = false
                                button.ZIndex = 3
                                button.Children = { corner(7) }
                                local TextButton2 = h("TextButton", button, Frame2)
                                tRegister(TextButton2, TextButton2.Text)
                                v3.ripple(TextButton2)

                                TextButton2.Activated:Connect(function()
                                    if flag3 then
                                        return
                                    end

                                    if v20 then
                                        return
                                    end

                                    if type(object.OnJoin) ~= "function" then
                                        return
                                    end
                                    v20 = value
                                    flag6 = false
                                    fn52()

                                    local function fn53()
                                        local ok, result = pcall(object.OnJoin, value)

                                        if not ok then
                                            warn("[Server Browser Join] " .. tostring(result))
                                        end

                                        local flag7 = not ok

                                        if ok then
                                            flag7 = result == false
                                        end

                                        flag6 = flag7
                                        v20 = nil
                                        if flag3 or not v14.Parent then
                                            return
                                        end
                                        fn52()
                                    end

                                    task.spawn(fn53)
                                end)

                                n18 = n19
                            end
                        end
                    end
                end

                ScrollingFrame.CanvasSize = UDim2.fromOffset(0, n18 * 48)
                local str3

                if flag4 then
                    str3 = "Refreshing servers..."
                elseif flag5 then
                    str3 = "Refresh failed. Try again."
                elseif flag6 then
                    str3 = "Join failed. Try again."
                else
                    str3 = string.format("%d / %d servers", n18, #object.Rows)
                end

                if not (flag4 or flag5 or flag6 or not (n18 < count2)) then
                    str3 = string.format("%d / %d matches", n18, count2)
                end

                tSet(v15, str3)
                v19.Visible = n18 == 0

                if n18 == 0 then
                    local str4

                    if flag4 then
                        str4 = "Looking for servers..."
                    elseif flag5 then
                        str4 = "Could not refresh servers. Try again."
                    elseif v24 ~= "" then
                        str4 = "No servers match your search."
                    else
                        str4 = "No servers available yet. Refresh to check for servers."
                    end

                    tSet(v19, str4)
                end

                local str4

                if flag4 then
                    str4 = "Loading..."
                else
                    str4 = tbl11.RefreshText or "Refresh"
                end

                tSet(TextButton, str4)
            end
        end

        object.SetRows = function(arg3, rows)
            if flag3 then
                return
            end
            count += 1
            flag4 = false
            flag5 = false
            flag6 = false

            if type(rows) ~= "table" then
                rows = {}
            elseif not rows then
                rows = {}
                arg3.Rows = rows
                fn52()
                return
            end

            arg3.Rows = rows
            fn52()
        end

        object.Refresh = function(arg3)
            if flag3 then
                return
            end

            if type(arg3.OnRefresh) ~= "function" then
                return
            end
            count += 1
            local v21 = count
            flag4 = true
            flag5 = false
            fn52()

            task.spawn(function()
                local ok, result = pcall(arg3.OnRefresh, arg3)
                if flag3 then
                    return
                end

                if v14.Parent then
                    if count ~= v21 then
                        return
                    end
                    flag4 = false

                    if ok then
                        if type(result) ~= "table" then
                            fn52()
                            return
                        end
                        arg3:SetRows(result)
                        return
                    end

                    flag5 = true
                    warn("[Server Browser Refresh] " .. tostring(result))
                    fn52()
                end
            end)
        end

        object.Destroy = function()
            if flag3 then
                return
            end
            flag3 = true
            count += 1
            v14:Destroy()
        end

        TextButton.Activated:Connect(function()
            object:Refresh()
        end)

        TextBox:GetPropertyChangedSignal("Text"):Connect(fn52)
        object:SetRows(tbl11.Rows)
        return object
    end

    index5.addServerBrowser = index5.AddServerBrowser

    index5.addButton = function(arg, arg2, userCallback, arg3)
        if type(arg2) == "table" then
            local name = arg2.Name or arg2.Title or arg2.Text or "Button"
            userCallback = arg2.Callback or arg2.Function or userCallback
            arg3 = arg2
            arg2 = name
        end

        arg3 = arg3 or {}

        local callback = userCallback or function() end

        if fn15(arg3.Condition) then
            local window = arg.Window
            local v13 = window:Theme()
            local v14 = fn46(arg3.Icon)
            local card = v3.card
            local innerSection = arg.InnerSection
            local tbl11 = { Button = true, Name = "Button" }
            local height

            if v14 ~= "" then
                height = 58
            else
                height = 48
            end

            tbl11.Height = height
            tbl11.Auto = type(arg3.Description or arg3.Desc) == "string" and (arg3.Description or arg3.Desc) ~= ""
            local button = card(window, innerSection, tbl11)
            window:RegisterSearchable(button, arg2, arg)
            local n15 = 16

            if v14 ~= "" then
                v3.iconTile(
                    window,
                    button,
                    v14,
                    36,
                    { Anchor = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0) }
                )
                n15 = 62
            end

            v3.cardText(window, button, arg2, arg3.Description or arg3.Desc, { Left = n15, Right = 52 })
            local v15 = v3.icon(
                button,
                v3.Icons.right,
                16,
                v13.AccentLight,
                { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), ZIndex = 3 }
            )
            v3.ripple(button)

            button.MouseEnter:Connect(function()
                motor.Tween(v15, { Position = UDim2.new(1, -12, 0.5, 0) }, 0.2, "Quint.Out")
            end)

            button.MouseLeave:Connect(function()
                motor.Tween(v15, { Position = UDim2.new(1, -16, 0.5, 0) }, 0.24, "Quint.Out")
            end)

            button.Activated:Connect(function()
                window:BumpAction()

                motor.Tween(v15, { Position = UDim2.new(1, -7, 0.5, 0) }, 0.08, "Quad.Out", function()
                    motor.Tween(v15, { Position = UDim2.new(1, -12, 0.5, 0) }, 0.2, "Back.Out")
                end)

                pcall(callback)
            end)

            return button
        end

        return obj
    end

    index5.addToggle = function(arg, title2, arg2, userCallback, arg3)
        if type(title2) == "table" then
            local name = title2.Name or title2.Title or title2.Text or "Toggle"

            if title2.Default ~= nil then
                local default = title2.Default

                if default then
                    arg2 = default
                elseif title2.Value ~= nil then
                    arg2 = title2.Value or arg2
                end
            elseif title2.Value ~= nil then
                arg2 = title2.Value or arg2
            end

            userCallback = title2.Callback or title2.Function or userCallback
            arg3 = title2
            title2 = name
        end

        arg3 = arg3 or {}

        local callback2 = userCallback or function() end

        arg2 = arg2 or false

        if fn15(arg3.Condition) then
            local window = arg.Window
            local saveKey = arg3.Flag or arg3.SaveKey or arg3.savekey
            local v13 = fn50(arg, saveKey)

            if v13 == nil then
                v13 = arg2
            end

            local state = v13
            local description = arg3.Description or arg3.Desc
            local v14 = fn46(arg3.Icon)
            local toggleRow = v3.toggleRow
            local innerSection = arg.InnerSection
            local tbl11 = { Name = "Toggle", Title = title2, Description = description }

            if v14 == "" or not v14 then
                v14 = nil
            end

            tbl11.Icon = v14
            tbl11.State = state
            local v15 = toggleRow(window, innerSection, tbl11)
            local frame = v15.Frame
            local switch = v15.Switch
            local searchable = window:RegisterSearchable(frame, title2, arg)
            local list = {}

            local function fn52()
                for _, item in ipairs(list) do
                    if item.Optional then
                        item.Frame.Visible = state
                    end

                    if item.SetInteractable then
                        item.SetInteractable(state)
                    end
                end
            end

            local function fn53(arg4, arg5)
                switch.Set(state, arg5)

                if saveKey then
                    window.Save:ElementSave(saveKey, state)

                    if arg4 ~= false then
                        pcall(callback2, state)
                    end
                elseif arg4 ~= false then
                    pcall(callback2, state)
                    fn52()
                    window:ActiveChanged()
                    return
                end

                fn52()
                window:ActiveChanged()
            end

            fn51(arg, saveKey, {
                Type = "Toggle",
                Default = v13,
                Set = function(arg4, arg5)
                    state = arg4 == true
                    fn53(arg5)
                end,
                Get = function()
                    return state
                end,
            })

            local subToggles = arg3.SubToggles or arg3.subtoggles
            local n15

            if type(subToggles) ~= "table" then
                n15 = 0
            else
                n15 = #subToggles
            end

            window:TrackActive({
                Title = title2,
                Entry = searchable,
                BulkOff = arg3.BulkOff ~= false,
                Multi = n15 > 0,
                SubCount = n15,
                Get = function()
                    return state
                end,
                Set = function(arg4)
                    state = arg4 == true
                    fn53()
                end,
            })

            fn53(nil, false)

            frame.Activated:Connect(function()
                window:BumpAction()
                state = not state
                fn53()
            end)

            local subToggles2 = arg3.SubToggles or arg3.subtoggles

            if type(subToggles2) == "table" then
                local str3 = saveKey or title2:lower():gsub("%s+", "")
                local v16, v17, v18 = ipairs(subToggles2)

                for k, value in v16, v17, v18 do
                    local title = value.Title or value[1] or "Sub Toggle"
                    local default = value.Default or value[2] or false

                    local callback = value.Callback or value[3] or function() end

                    local saveKey2 = value.Flag or value.SaveKey or value.savekey or str3 .. "_sub" .. k
                    local optional = value.Optional == true
                    local v19 = fn50(arg, saveKey2)

                    if v19 == nil then
                        v19 = default
                    end

                    local tbl12 = {
                        Name = "SubToggleHolder",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    }

                    local visible = not optional
                    local v20

                    if optional then
                        v20 = state
                    else
                        v20 = visible
                    end

                    tbl12.Visible = v20
                    tbl12.Children = { v2.padding(0, 0, 4, 16) }
                    local Frame = h("Frame", tbl12, arg.InnerSection)
                    local toggleRow2 = v3.toggleRow
                    local tbl13 = { Name = "SubToggle", Title = title, State = v19 }

                    if optional then
                        visible = state
                    end

                    tbl13.Visible = visible
                    tbl13.Height = 48
                    local v21 = toggleRow2(window, Frame, tbl13)
                    local frame2 = v21.Frame
                    local switch2 = v21.Switch

                    frame2:GetPropertyChangedSignal("Visible"):Connect(function()
                        Frame.Visible = frame2.Visible
                    end)

                    frame2.Active = state
                    window:RegisterSearchable(frame2, title .. " (" .. title2 .. ")", arg)
                    local flag3 = v19

                    local function fn54(arg4, arg5)
                        switch2.Set(flag3, arg5)
                        window.Save:ElementSave(saveKey2, flag3)
                        if arg4 ~= false then
                            pcall(callback, flag3)
                            return
                        end
                    end

                    fn51(arg, saveKey2, {
                        Type = "SubToggle",
                        Default = value.Default or value[2] or false,
                        Set = function(arg4, arg5)
                            flag3 = arg4 == true
                            fn54(arg5)
                        end,
                        Get = function()
                            return flag3
                        end,
                    })

                    local function setInteractable(active, arg4)
                        frame2.Active = active
                        v21.SetEnabled(active, arg4)
                    end

                    frame2.Activated:Connect(function()
                        if state then
                            window:BumpAction()
                            flag3 = not flag3
                            fn54()
                        end
                    end)

                    fn54(nil, false)
                    setInteractable(state, false)
                    table.insert(list, { Frame = frame2, Optional = optional, SetInteractable = setInteractable })
                end
            end

            return {
                Update = function(arg4)
                    state = arg4
                    fn53()
                end,
                Get = function()
                    return state
                end,
                Frame = frame,
            }
        end

        return obj
    end

    index5.addSlider = function(arg, title, arg2, arg3, arg4, userCallback, arg5)
        if type(title) == "table" then
            local name = title.Name or title.Title or title.Text or "Slider"
            arg2 = title.Min or title.Minimum or arg2
            arg3 = title.Max or title.Maximum or arg3

            if title.Default ~= nil then
                local default = title.Default

                if default then
                    arg4 = default
                elseif title.Value ~= nil then
                    arg4 = title.Value or arg4
                end
            elseif title.Value ~= nil then
                arg4 = title.Value or arg4
            end

            userCallback = title.Callback or title.Function or userCallback
            arg5 = title
            title = name
        end

        arg5 = arg5 or {}

        local callback = userCallback or function() end

        local n15 = arg2 or 0
        local n16 = arg3 or 100
        local step = arg5.Step or arg5.Increment or arg5.Precise or 1

        if fn15(arg5.Condition) then
            local saveKey = arg5.Flag or arg5.SaveKey or arg5.savekey
            local v13 = fn50(arg, saveKey)

            if v13 == nil then
                v13 = arg4
            end

            local default = math.clamp(v13 or n15, n15, n16)
            local str3 = tostring(step)
            local n17, str4, n18, fn52, window, v14, v15, frame, value, set

            if select(2, str3:find("%.")) then
                n17 = #str3 - str3:find("%.") or 0
            else
                n17 = 0
                str4 = "%." .. n17 .. "f"
                n18 = math.max(n16 - n15, 1e-09)

                fn52 = function(arg6)
                    return math.floor(arg6 / step + 0.5) * step
                end

                window = arg.Window
                v14 = nil
                v15 = nil

                v14 = v3.slider(window, arg.InnerSection, {
                    Name = "Slider",
                    Title = title,
                    Text = string.format(str4, default),
                    Ratio = (default - n15) / n18,
                    OnInput = function(arg6, arg7)
                        local v16 = fn52(n15 + (n16 - n15) * arg6)
                        if arg7 then
                            return
                        end

                        if v16 ~= v15 then
                            v14.Set(v16, false)
                        end
                    end,
                })

                frame = v14.Frame
                value = v14.Value
                window:RegisterSearchable(frame, title, arg)

                set = function(arg6, arg7, arg8)
                    v15 = arg6
                    v14.Show((arg6 - n15) / n18, arg7)
                    v14.SetValueText(string.format(str4, arg6), true)

                    if saveKey then
                        window.Save:ElementSave(saveKey, arg6)
                    end

                    if arg8 == false then
                        return
                    end
                    pcall(callback, arg6)
                end

                v14.Set = set
                set(default, false)

                value.FocusLost:Connect(function()
                    local num = tonumber(value.Text)
                    if num then
                        set(fn52(math.clamp(num, n15, n16)), true)
                        return
                    end
                    set(default, true)
                end)

                fn51(arg, saveKey, {
                    Type = "Slider",
                    Default = default,
                    Set = function(arg6, arg7)
                        set(math.clamp(tonumber(arg6) or default, n15, n16), true, arg7)
                    end,
                    Get = function()
                        local num = tonumber(value.Text)
                        if num then
                            return num
                        end
                        return default
                    end,
                })

                return {
                    Set = function(arg6)
                        set(fn52(math.clamp(arg6, n15, n16)), true)
                    end,
                    Get = function()
                        local num = tonumber(value.Text)
                        if num then
                            return num
                        end
                        return default
                    end,
                    Frame = frame,
                }
            end

            str4 = "%." .. n17 .. "f"
            n18 = math.max(n16 - n15, 1e-09)

            fn52 = function(arg6)
                return math.floor(arg6 / step + 0.5) * step
            end

            window = arg.Window
            v14 = nil
            v15 = nil

            v14 = v3.slider(window, arg.InnerSection, {
                Name = "Slider",
                Title = title,
                Text = string.format(str4, default),
                Ratio = (default - n15) / n18,
                OnInput = function(arg6, arg7)
                    local v16 = fn52(n15 + (n16 - n15) * arg6)
                    if arg7 then
                        return
                    end

                    if v16 ~= v15 then
                        v14.Set(v16, false)
                    end
                end,
            })

            frame = v14.Frame
            value = v14.Value
            window:RegisterSearchable(frame, title, arg)

            set = function(arg6, arg7, arg8)
                v15 = arg6
                v14.Show((arg6 - n15) / n18, arg7)
                v14.SetValueText(string.format(str4, arg6), true)

                if saveKey then
                    window.Save:ElementSave(saveKey, arg6)
                end

                if arg8 == false then
                    return
                end
                pcall(callback, arg6)
            end

            v14.Set = set
            set(default, false)

            value.FocusLost:Connect(function()
                local num = tonumber(value.Text)
                if num then
                    set(fn52(math.clamp(num, n15, n16)), true)
                    return
                end
                set(default, true)
            end)

            fn51(arg, saveKey, {
                Type = "Slider",
                Default = default,
                Set = function(arg6, arg7)
                    set(math.clamp(tonumber(arg6) or default, n15, n16), true, arg7)
                end,
                Get = function()
                    local num = tonumber(value.Text)
                    if num then
                        return num
                    end
                    return default
                end,
            })

            return {
                Set = function(arg6)
                    set(fn52(math.clamp(arg6, n15, n16)), true)
                end,
                Get = function()
                    local num = tonumber(value.Text)
                    if num then
                        return num
                    end
                    return default
                end,
                Frame = frame,
            }
        end

        return obj
    end

    index5.addDropdown = function(arg, arg2, arg3, arg4, userCallback, arg5)
        if type(arg2) == "table" then
            local name = arg2.Name or arg2.Title or arg2.Text or "Dropdown"

            if arg2.Default ~= nil then
                local default = arg2.Default

                if default then
                    arg3 = default
                elseif arg2.Value ~= nil then
                    arg3 = arg2.Value or arg3
                end
            elseif arg2.Value ~= nil then
                arg3 = arg2.Value or arg3
            end

            arg4 = arg2.Options or arg2.Values or arg4
            userCallback = arg2.Callback or arg2.Function or userCallback
            arg5 = arg2
            arg2 = name
        end

        arg5 = arg5 or {}
        arg3 = arg3 or 1
        local tbl11 = arg4 or {}

        local callback = userCallback or function() end

        local tbl12 = {}

        local function fn52()
            table.clear(tbl12)

            for i, item in ipairs(tbl11) do
                local kind = type(item)

                if kind ~= "string" then
                    if kind ~= "boolean" then
                        if kind == "number" and item == item and tbl12[item] == nil then
                            tbl12[item] = i
                        end
                    elseif tbl12[item] == nil then
                        tbl12[item] = i
                    end
                elseif tbl12[item] == nil then
                    tbl12[item] = i
                end
            end
        end

        local function fn53(arg6)
            local kind = type(arg6)

            if kind ~= "string" then
                if kind ~= "boolean" then
                    if kind == "number" and arg6 == arg6 then
                        local v13 = tbl12[arg6]
                        if v13 and tbl11[v13] == arg6 then
                            return v13
                        end
                    end
                else
                    local v13 = tbl12[arg6]
                    if v13 and tbl11[v13] == arg6 then
                        return v13
                    end
                end
            else
                local v13 = tbl12[arg6]
                if v13 and tbl11[v13] == arg6 then
                    return v13
                end
            end

            local v13 = table.find(tbl11, arg6)
            if v13 then
                fn52()
                return v13
            end
            return v13
        end

        fn52()
        local multi = arg5.Multi or arg5.Multimode or arg5.multimode or false

        if fn15(arg5.Condition) then
            local saveKey = arg5.Flag or arg5.SaveKey or arg5.savekey
            local v13 = fn50(arg, saveKey)
            local v14

            if v13 ~= nil then
                v14 = v13
            else
                v14 = arg3
            end

            local list = {}
            local tbl13 = {}

            local function fn54(arg6)
                if tbl13[arg6] then
                    return
                end
                tbl13[arg6] = true
                table.insert(list, arg6)
            end

            local function fn55(index6)
                if tbl13[index6] then
                    tbl13[index6] = nil

                    for i, item in ipairs(list) do
                        if item ~= index6 then
                            continue
                        end
                        table.remove(list, i)
                        return
                    end
                end
            end

            local function fn56()
                table.clear(list)
                table.clear(tbl13)
            end

            local function fn57()
                local tbl14 = {}

                for _, item in ipairs(list) do
                    tbl14[#tbl14 + 1] = tbl11[item]
                end

                return tbl14
            end

            local function fn58(arg6, arg7)
                local n15 = arg7 or 2

                if #arg6 ~= 0 then
                    if not (#arg6 <= n15) then
                        local tbl14 = {}

                        for i = 1, n15 do
                            tbl14[i] = arg6[i]
                        end

                        return table.concat(tbl14, ", ") .. "  +" .. #arg6 - n15
                    end

                    return table.concat(arg6, ", ")
                end

                return "None"
            end

            local function fn59(arg6)
                if #tbl11 < 1 then
                    return
                end
                local flag3

                if type(arg6) == "number" then
                    flag3 = math.clamp(arg6, 1, #tbl11) or type(arg6) == "string" and fn53(arg6)
                else
                    flag3 = type(arg6) == "string" and fn53(arg6)
                end

                if flag3 then
                    fn54(flag3)
                end
            end

            local n15 = 112121696

            local function fn60()
                if multi then
                    if typeof(v14) ~= "table" then
                        fn59(v14)
                    else
                        for _, item in ipairs(v14) do
                            fn59(item)
                        end
                    end
                else
                    fn59(v14)
                end

                if #list == 0 and #tbl11 > 0 then
                    fn54(1)
                end

                n15 = 112121697
                return 328423797
            end

            fn60()
            local window = arg.Window
            local v15 = window:Theme()
            local n16 = 38
            local n17 = 2
            local frame = v3.card(window, arg.InnerSection, { Name = "DropdownCard", Height = 50 })

            local TextButton = h("TextButton", {
                Name = "Dropdown",
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                Size = UDim2.new(1, 0, 0, 50),
                ZIndex = 2,
                Children = { corner(v.Radius.Card) },
            }, frame)

            window:RegisterSearchable(frame, arg2, arg)

            local function fn61()
                if multi then
                    return fn58(fn57(), 2)
                end
                local v16 = tbl11[list[1]]
                if v16 then
                    return v16
                end
                return "None"
            end

            v3.text(window, arg2, "Head", {
                Position = UDim2.new(0, 16, 0, 0),
                Size = UDim2.new(1, -206, 1, 0),
                Truncate = true,
                ZIndex = 3,
                Parent = TextButton,
            })

            local parent = v3.chipBox(window, TextButton, {
                Name = "SelectedBox",
                Anchor = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -16, 0.5, 0),
                Size = UDim2.new(0, 158, 0, 30),
            })

            local v16 = v2.label(fn61(), {
                Position = UDim2.new(0, 12, 0, 0),
                Size = UDim2.new(1, -38, 1, 0),
                Font = Enum.Font.GothamBold,
                TextSize = 13,
                Color = v15.AccentLight,
                Truncate = true,
                ZIndex = 4,
                Parent = parent,
            })

            v3.icon(parent, v3.Icons.chevrons, 14, v15.SubText, {
                Name = "Chevron",
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -10, 0.5, 0),
                ZIndex = 4,
            })

            local flag3 = arg5.Search == true or arg5.Search ~= false and #tbl11 > 7
            local tbl14 = {}
            local flag4 = true
            local TextBox
            local ScrollingFrame
            local v17
            local str3 = ""
            local v18
            local v19
            local v20

            local function openDropdown() end

            local function fn62(key)
                return tbl13[key] == true
            end

            local function fn63()
                local max = math.max
                local n18 = n16 * 3
                local n19 = math.min(460, math.max(window.BaseH - 24, 240)) - 111
                local n20

                if flag3 then
                    n20 = 46
                else
                    n20 = 0
                end

                local n21 = n19 - n20
                local n22

                if multi then
                    n22 = 42
                else
                    n22 = 0
                end

                return max(n18, n21 - n22)
            end

            local function fn64(arg6, arg7)
                local v21 = window:Theme()
                local visible = fn62(arg6.Index)
                local guiObject = {}
                local accentSoft

                if visible then
                    accentSoft = v21.AccentSoft or v21.Tile
                else
                    accentSoft = v21.Tile
                end

                guiObject.BackgroundColor3 = accentSoft
                local backgroundTransparency

                if visible then
                    if multi then
                        backgroundTransparency = 0.5
                    else
                        backgroundTransparency = 0.68
                    end
                else
                    backgroundTransparency = 1
                end

                guiObject.BackgroundTransparency = backgroundTransparency
                local tbl15 = { TextColor3 = visible and v21.Text or v21.SubText }
                local checkBadge = arg6.CheckBadge

                if checkBadge then
                    checkBadge = { BackgroundColor3 = v21.AccentSoft }
                    local backgroundTransparency2

                    if visible then
                        backgroundTransparency2 = 0.55
                    else
                        backgroundTransparency2 = 1
                    end

                    checkBadge.BackgroundTransparency = backgroundTransparency2
                end

                local checkBadgeStroke = arg6.CheckBadgeStroke

                if checkBadgeStroke then
                    checkBadgeStroke = { Color = v21.AccentLight }
                    local transparency

                    if visible then
                        transparency = 0.6
                    else
                        transparency = 1
                    end

                    checkBadgeStroke.Transparency = transparency
                end

                local label = arg6.Label
                local gothamBold

                if visible then
                    gothamBold = Enum.Font.GothamBold or Enum.Font.GothamMedium
                else
                    gothamBold = Enum.Font.GothamMedium
                end

                label.Font = gothamBold
                local boxFill = arg6.BoxFill

                if boxFill then
                    boxFill = {}
                    local accent

                    if visible then
                        accent = v21.Accent or v21.Well
                    else
                        accent = v21.Well
                    end

                    boxFill.BackgroundColor3 = accent
                    local backgroundTransparency2

                    if visible then
                        backgroundTransparency2 = 0
                    else
                        backgroundTransparency2 = 1
                    end

                    boxFill.BackgroundTransparency = backgroundTransparency2
                end

                local boxStroke = arg6.BoxStroke

                if boxStroke then
                    boxStroke = {}
                    local accentLight

                    if visible then
                        accentLight = v21.AccentLight or v21.Line
                    else
                        accentLight = v21.Line
                    end

                    boxStroke.Color = accentLight
                    local transparency

                    if visible then
                        transparency = 0.08
                    else
                        transparency = 0.24
                    end

                    boxStroke.Transparency = transparency
                end

                if arg7 == false then
                    motor.Set(arg6.Item, guiObject)
                    motor.Set(arg6.Label, tbl15)

                    if boxFill then
                        motor.Set(arg6.BoxFill, boxFill)
                    end

                    if boxStroke then
                        motor.Set(arg6.BoxStroke, boxStroke)
                    end

                    if checkBadge then
                        motor.Set(arg6.CheckBadge, checkBadge)
                    end

                    if checkBadgeStroke then
                        motor.Set(arg6.CheckBadgeStroke, checkBadgeStroke)
                    end
                else
                    motor.Tween(arg6.Item, guiObject, 0.14, "Quad.Out")
                    motor.Tween(arg6.Label, tbl15, 0.14, "Quad.Out")

                    if boxFill then
                        motor.Tween(arg6.BoxFill, boxFill, 0.14, "Quad.Out")
                    end

                    if boxStroke then
                        motor.Tween(arg6.BoxStroke, boxStroke, 0.14, "Quad.Out")
                    end

                    if checkBadge then
                        motor.Tween(arg6.CheckBadge, checkBadge, 0.14, "Quad.Out")
                    end

                    if checkBadgeStroke then
                        motor.Tween(arg6.CheckBadgeStroke, checkBadgeStroke, 0.14, "Quad.Out")
                    end
                end

                if arg6.CheckBadge then
                    arg6.CheckBadge.Visible = visible
                end

                if arg6.BoxFill then
                    arg6.BoxFill.Visible = true
                end

                if arg6.Box then
                    arg6.Check.ImageColor3 = v21.OnAccent
                end

                if arg6.Check.Visible ~= visible then
                    arg6.Check.Visible = visible

                    if visible and arg7 ~= false then
                        local size = arg6.Check.Size
                        arg6.Check.Size = UDim2.new(0, 6, 0, 6)
                        motor.Tween(arg6.Check, { Size = size }, 0.22, "Back.Out")
                    end
                end
            end

            local function fn65(arg6)
                for _, item in ipairs(tbl14) do
                    fn64(item, arg6)
                end
            end

            local function fn66()
                if ScrollingFrame then
                    local v21 = string.lower(str3)
                    local v22, v23, v24 = ipairs(tbl14)
                    local count = 0

                    for _, value in v22, v23, v24 do
                        local visible = v21 == "" or string.find(value.Key, v21, 1, true) ~= nil
                        value.Item.Visible = visible

                        if visible then
                            count += 1
                        end
                    end

                    v17.Visible = count == 0
                    local v25 = v17
                    local text

                    if #tbl11 ~= 0 then
                        text = "No matches"
                    else
                        text = "No options"
                    end

                    v25.Text = text
                    local n18

                    if count ~= 0 then
                        n18 = count * (n16 + n17) - n17
                    else
                        n18 = 44
                    end

                    ScrollingFrame.CanvasSize = UDim2.fromOffset(0, n18)
                    ScrollingFrame.Size = UDim2.new(1, 0, 0, math.min(n18, fn63()))
                end
            end

            local function fn67(arg6)
                if saveKey then
                    window.Save:ElementSave(saveKey, arg6)
                end

                pcall(callback, arg6)
            end

            local function fn68(layoutOrder, item)
                local v21 = window:Theme()
                local visible = fn62(layoutOrder)
                local children = { corner(10) }
                local button = { Name = "Item_" .. layoutOrder }
                local accentSoft

                if visible then
                    accentSoft = v21.AccentSoft or v21.Tile
                else
                    accentSoft = v21.Tile
                end

                button.BackgroundColor3 = accentSoft
                local backgroundTransparency

                if visible then
                    if multi then
                        backgroundTransparency = 0.5
                    else
                        backgroundTransparency = 0.68
                    end
                else
                    backgroundTransparency = 1
                end

                button.BackgroundTransparency = backgroundTransparency
                button.BorderSizePixel = 0
                button.AutoButtonColor = false
                button.Text = ""
                button.Size = UDim2.new(1, -12, 0, 38)
                button.LayoutOrder = layoutOrder
                button.ZIndex = 4
                button.Children = children
                local TextButton2 = h("TextButton", button, ScrollingFrame)
                local n18

                if multi then
                    n18 = 44
                else
                    n18 = 16
                end

                local udim2 = UDim2.new(0, n18, 0, 0)
                local label = v2.label
                local str4 = tostring(item)
                local guiObject = { Name = "Label", Position = udim2, Size = UDim2.new(1, -(n18 + 44), 1, 0) }
                local gothamBold

                if visible then
                    gothamBold = Enum.Font.GothamBold or Enum.Font.GothamMedium
                else
                    gothamBold = Enum.Font.GothamMedium
                end

                guiObject.Font = gothamBold
                guiObject.TextSize = 14
                local text

                if visible then
                    text = v21.Text or v21.SubText
                else
                    text = v21.SubText
                end

                guiObject.Color = text
                guiObject.Truncate = true
                guiObject.ZIndex = 5
                guiObject.Parent = TextButton2
                local tbl15 = {
                    Index = layoutOrder,
                    Item = TextButton2,
                    Label = label(str4, guiObject),
                    Base = udim2,
                    Key = string.lower(tostring(item)),
                }

                if multi then
                    local accentLight, n19

                    if visible then
                        accentLight = v21.AccentLight or v21.Line
                        n19 = 0.08
                    else
                        accentLight = v21.Line
                        n19 = 0.24
                    end

                    tbl15.BoxStroke = stroke(accentLight, n19, 1.25)

                    tbl15.Box = h("Frame", {
                        Name = "Box",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 14, 0.5, 0),
                        Size = UDim2.new(0, 20, 0, 20),
                        ZIndex = 5,
                        Children = { corner(6), tbl15.BoxStroke },
                    }, TextButton2)

                    tbl15.BoxFill = h("Frame", {
                        Name = "Fill",
                        BackgroundColor3 = visible and v21.Accent or v21.Well,
                        BackgroundTransparency = visible and 0 or 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, 0),
                        ZIndex = 5,
                        Children = { corner(6) },
                    }, tbl15.Box)

                    tbl15.Check = v3.icon(tbl15.Box, v3.Icons.check, 12, v21.OnAccent, {
                        Name = "Check",
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Visible = visible,
                        ZIndex = 6,
                    })
                else

                    local accentLight = v21.AccentLight
                    local n19

                    if visible then
                        n19 = 0.6
                    else
                        n19 = 1
                    end

                    tbl15.CheckBadgeStroke = stroke(accentLight, n19, 1)
                    local guiObject2 = { Name = "CheckBadge", BackgroundColor3 = v21.AccentSoft }
                    local backgroundTransparency2

                    if visible then
                        backgroundTransparency2 = 0.55
                    else
                        backgroundTransparency2 = 1
                    end

                    guiObject2.BackgroundTransparency = backgroundTransparency2
                    guiObject2.BorderSizePixel = 0
                    guiObject2.AnchorPoint = Vector2.new(0.5, 0.5)
                    guiObject2.Position = UDim2.new(1, -24, 0.5, 0)
                    guiObject2.Size = UDim2.new(0, 20, 0, 20)
                    guiObject2.Visible = visible
                    guiObject2.ZIndex = 5
                    guiObject2.Children = { corner(7), tbl15.CheckBadgeStroke }
                    tbl15.CheckBadge = h("Frame", guiObject2, TextButton2)

                    tbl15.Check = v3.icon(tbl15.CheckBadge, v3.Icons.check, 12, v21.AccentLight, {
                        Name = "Check",
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Visible = visible,
                        ZIndex = 6,
                    })
                end

                TextButton2.Activated:Connect(function()
                    local index6 = tbl15.Index

                    if multi then
                        if fn62(index6) then
                            fn55(index6)
                        else
                            fn54(index6)
                        end

                        fn64(tbl15)
                        v16.Text = fn61()
                        fn67(fn57())
                        return
                    end

                    fn56()
                    fn54(index6)
                    v16.Text = tbl11[index6]
                    fn65(true)
                    fn67(tbl11[index6])
                    openDropdown()
                end)

                return tbl15
            end

            local function fn69()
                for i, item in ipairs(tbl11) do
                    local v21 = tbl14[i]

                    if v21 then
                        v21.Index = i
                        v21.Key = string.lower(tostring(item))
                        v21.Item.LayoutOrder = i
                        v21.Label.Text = tostring(item)
                        fn64(v21, false)
                    else
                        tbl14[i] = fn68(i, item)
                    end
                end

                local n18 = #tbl14

                for i = n18, #tbl11 + 1, -1 do
                    tbl14[i].Item:Destroy()
                    tbl14[i] = nil
                end

                flag4 = false
            end

            local function fn70()
                if ScrollingFrame then
                    fn69()
                    return
                end
                flag4 = true
            end

            local function fn71()
                if ScrollingFrame then
                    if flag4 then
                        fn69()
                    end

                    fn65(false)
                    fn66()
                end
            end

            local function fn72()
                local count = 0

                for _, item in ipairs(tbl14) do
                    if item.Item.Visible then
                        count += 1

                        if not (count > 9) then
                            motor.CancelAll(item.Label)
                            item.Label.Position = UDim2.new(0, item.Base.X.Offset + 10, 0, 0)
                            item.Label.TextTransparency = 1

                            task.delay(0.05 + count * 0.022, function()
                                if item.Item.Parent then
                                    motor.Tween(
                                        item.Label,
                                        { Position = item.Base, TextTransparency = 0 },
                                        0.26,
                                        "Quint.Out"
                                    )
                                end
                            end)

                            continue
                        end

                        return
                    end
                end
            end

            local function fn73()
                local v21 = list[1]

                if v21 and tbl14[v21] then
                    if v21 ~= 1 then
                        local count = 0

                        for i = 1, v21 - 1 do
                            if tbl14[i].Item.Visible then
                                count += 1
                            end
                        end

                        local offset = ScrollingFrame.Size.Y.Offset
                        local n18 = math.max(0, ScrollingFrame.CanvasSize.Y.Offset - offset)
                        ScrollingFrame.CanvasPosition =
                            Vector2.new(0, math.clamp(count * (n16 + n17) - (offset - n16) / 2, 0, n18))
                        return
                    end

                    ScrollingFrame.CanvasPosition = Vector2.new(0, 0)

                    task.defer(function()
                        if ScrollingFrame and ScrollingFrame.Parent and v20() and list[1] == 1 then
                            ScrollingFrame.CanvasPosition = Vector2.new(0, 0)
                        end
                    end)
                end
            end

            local function fn74(arg6)
                if arg6 ~= (v20() == true) then
                    if arg6 then
                        if window.Minimized then
                            return
                        end

                        if window:PanelOpen() then
                            return
                        end

                        if window.OpenDropdown and window.OpenDropdown ~= openDropdown then
                            window.OpenDropdown()
                        end

                        window.OpenDropdown = openDropdown
                        v18()
                        str3 = ""

                        if TextBox and TextBox.Text ~= "" then
                            TextBox.Text = ""
                        end

                        fn71()
                        fn73()
                        if motor.Lite then
                            return
                        end
                        fn72()
                        return
                    end

                    if window.OpenDropdown == openDropdown then
                        window.OpenDropdown = nil
                    end

                    v19()
                end
            end

            openDropdown = function()
                fn74(false)
            end

            local function fn75(arg6)
                local v21 = window:Theme()

                if flag3 then
                    local v22 = stroke(v21.Accent, 1, 1)
                    v22.Name = "Edge"

                    local Frame = h("Frame", {
                        Name = "SearchWrap",
                        BackgroundColor3 = v21.Tile,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, 36),
                        LayoutOrder = 1,
                        ZIndex = 3,
                        Children = { corner(10), v22 },
                    }, arg6)

                    v3.icon(Frame, v3.Icons.search, 14, v21.Mute, {
                        Name = "Glass",
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 13, 0.5, 0),
                        ZIndex = 4,
                    })

                    TextBox = h("TextBox", {
                        Name = "DropdownSearch",
                        Text = "",
                        PlaceholderText = "Search options...",
                        PlaceholderColor3 = v21.Mute,
                        Position = UDim2.new(0, 36, 0, 0),
                        Size = UDim2.new(1, -48, 1, 0),
                        TextSize = 14,
                        Font = Enum.Font.GothamMedium,
                        TextColor3 = v21.Text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        ClearTextOnFocus = false,
                        ZIndex = 4,
                    }, Frame)

                    TextBox.Focused:Connect(function()
                        motor.Tween(v22, { Transparency = 0.3 }, 0.18, "Quad.Out")
                    end)

                    TextBox.FocusLost:Connect(function()
                        motor.Tween(v22, { Transparency = 1 }, 0.22, "Quad.Out")
                    end)

                    TextBox:GetPropertyChangedSignal("Text"):Connect(function()
                        str3 = TextBox.Text
                        fn66()
                    end)
                end

                ScrollingFrame = h("ScrollingFrame", {
                    Name = "Options",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = true,
                    ZIndex = 3,
                    Size = UDim2.new(1, 0, 0, 0),
                    LayoutOrder = 2,
                    CanvasSize = UDim2.new(),
                    ScrollBarThickness = 3,
                    ScrollBarImageColor3 = v21.Line,
                    ScrollBarImageTransparency = 0.2,
                    ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
                    Children = { v2.listLayout(2, false, Enum.HorizontalAlignment.Center) },
                }, arg6)

                v17 = v3.text(window, "No options", "Cap", {
                    Name = "EmptyOptions",
                    Size = UDim2.new(1, 0, 0, 44),
                    Align = Enum.TextXAlignment.Center,
                    Visible = false,
                    LayoutOrder = 0,
                    ZIndex = 4,
                    Parent = ScrollingFrame,
                })

                if multi then
                    local Frame = h("Frame", {
                        Name = "Footer",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 32),
                        LayoutOrder = 3,
                        ZIndex = 3,
                        Children = {
                            h("UIListLayout", {
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                Padding = UDim.new(0, 8),
                            }),
                        },
                    }, arg6)

                    local button = v3.actionButton(
                        window,
                        Frame,
                        "Clear",
                        { Name = "ClearAll", Variant = "Soft", Order = 1, Height = 30, TextSize = 13 }
                    )
                    local button2 = v3.actionButton(
                        window,
                        Frame,
                        "Done",
                        { Name = "Done", Variant = "Strong", Order = 2, Height = 30, TextSize = 13 }
                    )

                    button.Activated:Connect(function()
                        fn56()
                        fn65(true)
                        v16.Text = fn61()
                        fn67({})
                    end)

                    button2.Activated:Connect(openDropdown)
                end
            end

            local n18

            if flag3 then
                n18 = 46
            else
                n18 = 0
            end

            local n19 = 111 + n18 + (multi and 42 or 0)
            local min = math.min
            local max = math.max
            local n20 = #tbl11
            local flag5 = n19 > 199

            if not flag5 then
                local startH = n19 + min(max(n20, 1) * 40, fn63())
                local pack = table.pack
                local v21 = window
                local makeLazyOverlay = window.MakeLazyOverlay
                local list2 = v3.Icons.list

                local function fn76()
                    if window.OpenDropdown ~= openDropdown then
                        return
                    end
                    window.OpenDropdown = nil
                end

                local str4

                if multi then
                    str4 = "Choose any number of options"
                else
                    str4 = "Choose one option"
                end

                local v22 = pack(
                    makeLazyOverlay(
                        v21,
                        arg2,
                        list2,
                        380,
                        460,
                        fn76,
                        fn75,
                        str4,
                        { MinH = 150, StartH = startH, InsideBody = true }
                    )
                )
                v18 = v22[4]
                v19 = v22[5]
                v20 = v22[6]

                TextButton.Activated:Connect(function()
                    fn74(not v20())
                end)

                local v23 = pcall
                local str5

                if multi then
                    str5 = fn57() or tbl11[list[1]] or "None"
                else
                    str5 = tbl11[list[1]] or "None"
                end

                v23(callback, str5)

                local function fn77()
                    if saveKey then
                        local save = arg.Window.Save
                        local v24 = save
                        local elementSave = save.ElementSave
                        local v25

                        if multi then
                            v25 = fn57() or tbl11[list[1]]
                        else
                            v25 = tbl11[list[1]]
                            elementSave(v24, saveKey, v25)
                            return
                        end

                        elementSave(v24, saveKey, v25)
                    end
                end

                flag5 = {
                    Type = "Dropdown",
                    Default = v14,
                    Set = function(arg6, arg7)
                        if multi then
                            fn56()

                            if type(arg6) == "table" then
                                for _, item in ipairs(arg6) do
                                    local v24 = fn53(item)

                                    if v24 then
                                        fn54(v24)
                                    end
                                end
                            end

                            v16.Text = fn61()
                            fn77()

                            if arg7 ~= false then
                                pcall(callback, fn57())
                            end
                        elseif type(arg6) ~= "string" then
                            if type(arg6) == "number" and arg6 and tbl11[arg6] then
                                fn56()
                                fn54(arg6)
                                v16.Text = tbl11[arg6]
                                fn77()

                                if arg7 ~= false then
                                    pcall(callback, tbl11[arg6])
                                end
                            end
                        else
                            local v24 = fn53(arg6)

                            if v24 then
                                arg6 = v24

                                if tbl11[arg6] then
                                    fn56()
                                    fn54(arg6)
                                    v16.Text = tbl11[arg6]
                                    fn77()

                                    if arg7 ~= false then
                                        pcall(callback, tbl11[arg6])
                                    end
                                end
                            elseif type(arg6) == "number" and arg6 and tbl11[arg6] then
                                fn56()
                                fn54(arg6)
                                v16.Text = tbl11[arg6]
                                fn77()

                                if arg7 ~= false then
                                    pcall(callback, tbl11[arg6])
                                end
                            end
                        end

                        if v20() then
                            fn71()
                        end
                    end,
                    Get = function()
                        local v24

                        if multi then
                            v24 = fn57()

                            if not v24 then
                                v24 = tbl11[list[1]]
                                if not v24 then
                                    return "None"
                                end
                            end
                        else
                            v24 = tbl11[list[1]]
                            if not v24 then
                                return "None"
                            end
                        end

                        return v24
                    end,
                }

                fn51(arg, saveKey, flag5)
                TextButton = { Frame = frame }
            end

            TextButton.Open = function()
                fn74(true)
            end

            TextButton.Close = function()
                fn74(false)
            end

            TextButton.IsOpen = function()
                return v20() == true
            end

            TextButton.Set = function(arg6, arg7, arg8)
                if arg6 ~= TextButton then
                    flag5.Set(arg6, arg7)
                    return
                end
                flag5.Set(arg7, arg8)
            end

            TextButton.Get = function()
                return flag5.Get()
            end

            TextButton.Clear = function()
                fn56()
                v16.Text = "None"

                if v20() then
                    fn71()
                end

                local v21 = pcall
                local tbl15

                if multi then
                    tbl15 = {}
                else
                    tbl15 = "None"
                end

                v21(callback, tbl15)
            end

            TextButton.Refresh = function(arg6, arg7)
                if arg6 ~= TextButton then
                    arg7 = arg6
                end

                local v21 = fn57()

                if type(arg7) ~= "table" or not arg7 then
                    arg7 = {}
                end

                tbl11 = arg7
                fn52()
                fn56()

                local function fn76(arg8)
                    if arg8 then
                        local v22 = fn53(arg8)

                        if v22 then
                            fn54(v22)
                        end
                    end

                    return 282720759
                end

                if multi then
                    local v22, v23, v24 = ipairs(v21)

                    for _, value in v22, v23, v24 do
                        fn76(value)
                    end
                else
                    fn76(v21[1])
                end

                if #list == 0 and #tbl11 > 0 then
                    fn54(1)
                end

                v16.Text = fn61()
                fn70()

                if v20() then
                    fn71()
                end
            end

            TextButton.Rename = function(arg6, arg7)
                if type(arg6) ~= "string" then
                    return false
                end

                if type(arg7) ~= "string" then
                    return false
                end
                local tbl15 = {}
                local flag6 = false

                for i, item in ipairs(tbl11) do
                    local str4 = tostring(item)

                    if string.find(str4, arg6, 1, true) then
                        local v21 = string.gsub(str4, arg6, arg7)

                        if v21 ~= str4 then
                            tbl11[i] = v21
                            flag6 = true

                            if fn62(i) then
                                tbl15[#tbl15 + 1] = v21
                            end
                        end
                    end
                end

                if flag6 then
                    fn52()
                    v16.Text = fn61()
                    fn70()

                    if v20() then
                        fn71()
                    end

                    if not (#tbl15 > 0) then
                        return true
                    end
                    local v21 = pcall
                    local v22

                    if multi then
                        v22 = fn57() or tbl15[1]
                    else
                        v22 = tbl15[1]
                        v21(callback, v22)
                        return true
                    end

                    v21(callback, v22)
                    return true
                end

                return false
            end

            return TextButton
        end

        return obj
    end

    index5.addMultiDropdown = function(arg, arg2, arg3, arg4, arg5, arg6)
        if type(arg2) ~= "table" then
            arg6 = arg6 or {}
            arg6.Multi = true
            arg6.Multimode = true
            return arg:addDropdown(arg2, arg3, arg4, arg5, arg6)
        end

        arg2.Multi = true
        arg2.Multimode = true
        arg2.multimode = true
        return arg:addDropdown(arg2)
    end

    index5.addTextbox = function(arg, arg2, userCallback, arg3, arg4)
        if type(arg2) == "table" then
            local name = arg2.Name or arg2.Title or arg2.Text or "Textbox"
            userCallback = arg2.Callback or arg2.Function or userCallback
            arg3 = arg2.Adjustable or arg2.AdjustableTitle or arg3
            arg4 = arg2
            arg2 = name
        end

        arg4 = arg4 or {}

        local callback = userCallback or function() end

        if fn15(arg4.Condition) then
            local flag3 = arg4.Flag
            local savekey, str3

            if flag3 then
                savekey = flag3
                arg.Window.Save:RegisterKey(savekey)
                str3 = arg.Window.Save:Get(savekey, "") or ""
            else
                local saveKey = arg4.SaveKey

                if saveKey then
                    savekey = saveKey
                    arg.Window.Save:RegisterKey(savekey)
                    str3 = arg.Window.Save:Get(savekey, "") or ""
                else
                    savekey = arg4.savekey

                    if savekey then
                        arg.Window.Save:RegisterKey(savekey)
                        str3 = arg.Window.Save:Get(savekey, "") or ""
                    else
                        str3 = ""
                    end
                end
            end

            local window = arg.Window
            local v13 = window:Theme()
            local v14 = v3.card(window, arg.InnerSection, { Name = "Textbox", Height = 128 })
            window:RegisterSearchable(v14, arg2 or "Textbox", arg)

            v3.text(window, arg2 or "Textbox", "Head", {
                Name = "Title",
                Position = UDim2.new(0, 16, 0, 11),
                Size = UDim2.new(1, -32, 0, 22),
                Truncate = true,
                ZIndex = 3,
                Parent = v14,
            })

            h("Frame", {
                Name = "Divider",
                BackgroundColor3 = v13.Line,
                BackgroundTransparency = 0.35,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 16, 0, 37),
                Size = UDim2.new(1, -32, 0, 1),
                ZIndex = 3,
            }, v14)

            local v15, textBox = v3.input(window, v14, {
                Position = UDim2.new(0, 16, 0, 46),
                Size = UDim2.new(1, -32, 0, 34),
                Placeholder = arg2 or "Enter here...",
                Text = str3,
            })

            local Frame = h("Frame", {
                Name = "Buttons",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, -16, 0, 90),
                Size = UDim2.new(0, 0, 0, 28),
                AutomaticSize = Enum.AutomaticSize.X,
                ZIndex = 4,
                Children = {
                    h("UIListLayout", {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 8),
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }),
                },
            }, v14)

            local button = v3.actionButton(
                window,
                Frame,
                "Clear",
                { Name = "Clear", Variant = "Soft", Order = 1, Height = 28, TextSize = 13 }
            )
            local button2 = v3.actionButton(
                window,
                Frame,
                arg3 or "Confirm",
                { Name = "Join", Variant = "Strong", Order = 2, Height = 28, TextSize = 13 }
            )

            button.Activated:Connect(function()
                textBox.Text = ""

                if savekey then
                    arg.Window.Save:ElementSave(savekey, "")
                end

                textBox:CaptureFocus()
            end)

            button2.Activated:Connect(function()
                window:BumpAction()

                if textBox.Text ~= "" then
                    if savekey then
                        arg.Window.Save:ElementSave(savekey, textBox.Text)
                    end

                    pcall(callback, textBox.Text)
                    return
                end
            end)

            textBox.FocusLost:Connect(function(enterPressed)
                if enterPressed and textBox.Text ~= "" then
                    if savekey then
                        arg.Window.Save:ElementSave(savekey, textBox.Text)
                    end

                    pcall(callback, textBox.Text)
                end
            end)

            if str3 ~= "" then
                task.defer(function()
                    pcall(callback, str3)
                end)
            end

            fn51(arg, savekey, {
                Type = "Textbox",
                Default = "",
                Set = function(arg5, arg6)
                    local text = tostring(arg5 or "")
                    textBox.Text = text
                    if arg6 ~= false then
                        pcall(callback, text)
                        return
                    end
                end,
                Get = function()
                    return textBox.Text
                end,
            })

            return {
                TextBox = textBox,
                Clear = button,
                Join = button2,
                Frame = v14,
                SetText = function(arg5, text)
                    textBox.Text = text or ""
                end,
                GetText = function()
                    return textBox.Text
                end,
            }
        end

        return obj
    end

    index5.addLabel = function(arg, arg2, arg3, arg4)
        if type(arg2) == "table" then
            local name = arg2.Name or arg2.Title or arg2.Text or "Label"
            arg3 = arg2.Description or arg2.Desc or arg2.Content or arg3
            arg4 = arg2
            arg2 = name
        end

        if fn15((arg4 or {}).Condition) then
            local window = arg.Window
            local v13 = window:Theme()
            local v14 = v3.card(window, arg.InnerSection, { Name = "Label", Height = 44, Auto = true })
            window:RegisterStatic(v14)

            local Frame = h("Frame", {
                Name = "Text",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Children = {
                    h("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }),
                    v2.padding(14, 16, 14, 16),
                },
            }, v14)

            local v15 = tLabel(arg2 or "Default Title", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 1,
                Font = Enum.Font.GothamBold,
                TextSize = 14,
                Color = v13.Text,
                Wrapped = true,
                Rich = true,
                VAlign = Enum.TextYAlignment.Top,
                ZIndex = 3,
                Parent = Frame,
            })

            local flag3

            if arg3 then
                flag3 = arg3 ~= ""
            else
                flag3 = arg3
                arg3 = ""
            end

            local guiObject = {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = 2,
                Font = Enum.Font.Gotham,
                TextSize = 13,
                Color = v13.SubText,
                Wrapped = true,
                Rich = true,
                VAlign = Enum.TextYAlignment.Top,
            }

            local visible

            if flag3 then
                visible = true
            else
                visible = false
            end

            guiObject.Visible = visible
            guiObject.ZIndex = 3
            guiObject.Parent = Frame
            local v16 = tLabel(arg3, guiObject)

            return {
                RefreshTitle = function(arg5, arg6)
                    tSet(v15, arg6 or "")
                end,
                RefreshDesc = function(arg5, arg6)
                    tSet(v16, arg6 or "")
                    local v17 = v16
                    local visible2

                    if arg6 then
                        visible2 = arg6 ~= ""
                    else
                        visible2 = false
                        v17.Visible = visible2
                        return
                    end

                    v17.Visible = visible2
                end,
            }
        end

        return obj
    end

    index5.addParagraph = function(arg, arg2, arg3)
        if type(arg2) ~= "table" then
            arg2 = arg2 or "Paragraph"
        else
            local title = arg2.Title or arg2.Name or "Paragraph"
            arg3 = arg2.Content or arg2.Text or arg2.Description or ""
            arg2 = title
        end

        arg3 = arg3 or ""
        local window = arg.Window
        local v13 = window:Theme()
        local instance = v3.card(window, arg.InnerSection, { Name = "Paragraph", Height = 44, Auto = true })
        window:RegisterStatic(instance)

        local Frame = h("Frame", {
            Name = "Text",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Children = {
                h("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4) }),
                v2.padding(14, 16, 14, 16),
            },
        }, instance)

        local v14 = tLabel(arg2, {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 1,
            Wrapped = true,
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            Color = v13.Text,
            VAlign = Enum.TextYAlignment.Top,
            ZIndex = 3,
            Parent = Frame,
        })

        local v15 = tLabel(arg3, {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 2,
            Font = Enum.Font.Gotham,
            TextSize = 13,
            Color = v13.SubText,
            Wrapped = true,
            VAlign = Enum.TextYAlignment.Top,
            ZIndex = 3,
            Parent = Frame,
        })

        return {
            SetTitle = function(arg4, arg5)
                local str3 = tostring(arg5 or "")
                tSet(v14, str3)
            end,
            SetContent = function(arg4, arg5)
                local str3 = tostring(arg5 or "")
                tSet(v15, str3)
            end,
            Instance = instance,
        }
    end

    index5.addLine = function(arg)
        return arg.Window:RegisterStatic(h("Frame", {
            Name = "Line",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 12),
            Children = {
                h("Frame", {
                    BackgroundColor3 = arg.Window:Theme().Line,
                    BackgroundTransparency = 0.35,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(1, -8, 0, 1),
                }),
            },
        }, arg.InnerSection))
    end

    index5.addButtonGrid = function(arg, arg2, arg3)
        local tbl11 = arg3 or {}
        local window = arg.Window
        local v13 = window:Theme()
        local v14 = math.ceil(#tbl11 / 3)
        local flag3, n15

        if arg2 then
            flag3 = arg2 ~= ""

            if flag3 then
                n15 = 44
            else
                n15 = 14
            end
        else
            flag3 = arg2
            n15 = 14
        end

        local parent = v3.card(
            window,
            arg.InnerSection,
            { Name = "ButtonGrid", Height = n15 + v14 * 38 + math.max(v14 - 1, 0) * 8 + 14 }
        )
        window:RegisterSearchable(parent, arg2 or "ButtonGrid", arg)

        if flag3 then
            tLabel(arg2, {
                Position = UDim2.new(0, 16, 0, 13),
                Size = UDim2.new(1, -32, 0, 18),
                Font = Enum.Font.GothamBold,
                TextSize = 14,
                Color = v13.Text,
                Truncate = true,
                ZIndex = 3,
                Parent = parent,
            })
        end

        local v15, v16, v17 = ipairs(tbl11)

        for k, value in v15, v16, v17 do
            local n16 = (k - 1) % 3
            local flag4 = value.Locked == true

            local button = v3.card(window, parent, {
                Button = true,
                Name = "GridButton",
                Radius = v.Radius.Chip,
                Role = "Tile",
                Position = UDim2.new(n16 / 3, 16 - 8 * n16, 0, n15 + math.floor((k - 1) / 3) * 46),
                Size = UDim2.new(0.3333333432674408, -16, 0, 38),
                ZIndex = 3,
            })

            local label = value.Label or "Button " .. k
            local guiObject = {}
            local udim2 = UDim2.new
            local n17

            if flag4 then
                n17 = -24
            else
                n17 = -8
            end

            guiObject.Size = udim2(1, n17, 1, 0)
            guiObject.Position = UDim2.new(0, 4, 0, 0)
            guiObject.Font = Enum.Font.GothamBold
            guiObject.TextSize = 13
            local mute

            if flag4 then
                mute = v13.Mute or v13.SubText
            else
                mute = v13.SubText
            end

            guiObject.Color = mute
            guiObject.Align = Enum.TextXAlignment.Center
            guiObject.Truncate = true
            guiObject.ZIndex = 4
            guiObject.Parent = button
            tLabel(label, guiObject)

            if flag4 then
                v3.icon(button, v3.Icons.lock, 12, v13.Mute, {
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -8, 0.5, 0),
                    ImageTransparency = 0.2,
                    ZIndex = 5,
                })

                v3.ripple(button)

                button.Activated:Connect(function()
                    if typeof(value.LockedCallback) ~= "function" then
                        window.Library:Notify(
                            { Title = "Locked", Description = (value.Label or "This button") .. " is currently locked." },
                            { Time = 2 }
                        )
                        return
                    end
                    value.LockedCallback()
                end)
            else
                v3.ripple(button)

                button.Activated:Connect(function()
                    window:BumpAction()

                    if typeof(value.Callback) == "function" then
                        value.Callback()
                    end
                end)
            end
        end

        return parent
    end

    index5.addKeybind = function(arg, arg2, arg3, userCallback, arg4)
        if type(arg2) == "table" then
            local name = arg2.Name or arg2.Title or arg2.Text or "Keybind"
            arg3 = arg2.Default or arg2.Key or Enum.KeyCode.RightControl

            userCallback = arg2.Callback or arg2.Function or function() end

            arg4 = arg2
            arg2 = name
        end

        arg4 = arg4 or {}

        local callback = userCallback or function() end

        arg3 = arg3 or Enum.KeyCode.RightControl

        if typeof(arg3) == "string" then
            arg3 = fn14(arg3) or Enum.KeyCode.RightControl
        end

        if fn15(arg4.Condition) then
            local flag3 = arg4.Flag
            local savekey, v13

            if flag3 then
                savekey = flag3
                arg.Window.Save:RegisterKey(savekey)
                v13 = fn14(arg.Window.Save:Get(savekey, nil)) or arg3
            else
                local saveKey = arg4.SaveKey

                if saveKey then
                    savekey = saveKey
                    arg.Window.Save:RegisterKey(savekey)
                    v13 = fn14(arg.Window.Save:Get(savekey, nil)) or arg3
                else
                    savekey = arg4.savekey

                    if savekey then
                        arg.Window.Save:RegisterKey(savekey)
                        v13 = fn14(arg.Window.Save:Get(savekey, nil)) or arg3
                    else
                        v13 = arg3
                    end
                end
            end

            local flag4 = false
            local window = arg.Window
            local v14 = window:Theme()
            local v15 = v3.card(window, arg.InnerSection, { Name = "Keybind", Height = 50 })
            window:RegisterSearchable(v15, arg2, arg)

            tLabel(arg2, {
                Position = UDim2.new(0, 16, 0, 0),
                Size = UDim2.new(1, -144, 1, 0),
                Font = Enum.Font.GothamBold,
                TextSize = 14,
                Color = v14.Text,
                Truncate = true,
                ZIndex = 3,
                Parent = v15,
            })

            local TextButton = h("TextButton", {
                BackgroundColor3 = v14.Well,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -14, 0.5, 0),
                Size = UDim2.new(0, 108, 0, 30),
                Font = Enum.Font.GothamBold,
                Text = v13.Name,
                TextColor3 = v14.AccentLight,
                TextSize = 13,
                TextTruncate = Enum.TextTruncate.AtEnd,
                AutoButtonColor = false,
                ZIndex = 4,
                Children = { corner(v.Radius.Chip) },
            }, v15)

            local function fn52(arg5)
                if typeof(arg5) ~= "EnumItem" then
                    local v16 = tostring
                    if arg5 then
                        return v16(arg5)
                    end
                    return v16("None")
                end

                return arg5.Name
            end

            local function fn53(arg5)
                v13 = arg5
                TextButton.Text = fn52(arg5)
                TextButton.TextColor3 = window:Theme().AccentLight

                if savekey then
                    arg.Window.Save:ElementSave(savekey, arg5.Name)
                end

                pcall(callback, arg5)
            end

            local connection
            local count = 0

            local function fn54()
                flag4 = false

                if connection then
                    connection:Disconnect()
                    connection = nil
                end
            end

            TextButton.Activated:Connect(function()
                if flag4 then
                    return
                end
                flag4 = true
                count += 1
                local v16 = count
                TextButton.Text = "..."
                TextButton.TextColor3 = window:Theme().Warn

                connection = UserInputService.InputBegan:Connect(function(input)
                    if input.UserInputType ~= Enum.UserInputType.Keyboard then
                        if
                            input.UserInputType ~= Enum.UserInputType.MouseButton1
                            and input.UserInputType ~= Enum.UserInputType.MouseButton2
                            and input.UserInputType ~= Enum.UserInputType.MouseButton3
                        then
                            return
                        end
                        fn54()
                        fn53(input.UserInputType)
                        return
                    end

                    if input.KeyCode ~= Enum.KeyCode.Unknown then
                        local v17 = fn54
                        fn54()
                        fn53(input.KeyCode)
                    end
                end)

                task.delay(6, function()
                    if flag4 and v16 == count then
                        fn54()
                        TextButton.Text = fn52(v13)
                        TextButton.TextColor3 = window:Theme().AccentLight
                    end
                end)
            end)

            local object = { Type = "Keybind" }
            local name

            if arg3 then
                name = arg3.Name or "RightControl"
            else
                name = "RightControl"
                object.Default = name

                object.Set = function(arg5, arg6)
                    local v16 = fn14(arg5)

                    if v16 then
                        v13 = v16
                        TextButton.Text = fn52(v16)
                        if arg6 ~= false then
                            pcall(callback, v16)
                            return
                        end
                    end
                end

                object.Get = function()
                    if v13 then
                        local name2 = v13.Name
                        if name2 then
                            return name2
                        end
                    end

                    return "None"
                end

                fn51(arg, savekey, object)

                return {
                    Set = function(arg5, arg6)
                        local v16 = fn14(arg6)

                        if v16 then
                            fn53(v16)
                        end
                    end,
                    Get = function()
                        return v13
                    end,
                    Instance = v15,
                }
            end

            object.Default = name

            object.Set = function(arg5, arg6)
                local v16 = fn14(arg5)

                if v16 then
                    v13 = v16
                    TextButton.Text = fn52(v16)
                    if arg6 ~= false then
                        pcall(callback, v16)
                        return
                    end
                end
            end

            object.Get = function()
                if v13 then
                    local name2 = v13.Name
                    if name2 then
                        return name2
                    end
                end

                return "None"
            end

            fn51(arg, savekey, object)

            return {
                Set = function(arg5, arg6)
                    local v16 = fn14(arg6)

                    if v16 then
                        fn53(v16)
                    end
                end,
                Get = function()
                    return v13
                end,
                Instance = v15,
            }
        end

        return obj
    end

    index5.addColorPicker = function(arg, arg2, arg3, userCallback, arg4)
        local name

        if type(arg2) ~= "table" then
            name = arg2
            arg2 = arg4
        else
            name = arg2.Name or arg2.Title or arg2.Text or "Color Picker"
            arg3 = arg2.Default or arg2.Color or arg2.Value or obj2.AccentLight
            userCallback = arg2.Callback or arg2.Function or userCallback
        end

        arg2 = arg2 or {}

        local callback = userCallback or function() end

        local v13 = v2.Hex(arg3, obj2.AccentLight)

        if fn15(arg2.Condition) then
            local saveKey = arg2.Flag or arg2.SaveKey or arg2.savekey
            local v14, v15, v16 = v13:ToHSV()
            local color, n15, n16, n17

            if saveKey then
                arg.Window.Save:RegisterKey(saveKey)
                local v17 = arg.Window.Save:Get(saveKey, nil)

                if v17 then
                    local v18 = v2.Hex(v17, v13)
                    local v19, v20, v21 = v18:ToHSV()
                    color = v18
                    n15 = v19
                    n16 = v20
                    n17 = v21
                else
                    color = v13
                    n15 = v14
                    n16 = v15
                    n17 = v16
                end
            else
                color = v13
                n15 = v14
                n16 = v15
                n17 = v16
            end

            local flag3 = false
            local flag4 = false
            local flag5 = false
            local window = arg.Window
            local v17 = window:Theme()
            local v18 = v3.card(window, arg.InnerSection, { Name = "ColorPickerFrame", Height = 50, Clip = true })
            window:RegisterSearchable(v18, name, arg, UDim2.new(0, 18, 0, 25))

            tLabel(name or "Color Picker", {
                Position = UDim2.new(0, 40, 0, 0),
                Size = UDim2.new(1, -164, 0, 50),
                Font = Enum.Font.GothamBold,
                TextSize = 14,
                Color = v17.Text,
                Truncate = true,
                ZIndex = 3,
                Parent = v18,
            })

            local TextButton = h("TextButton", {
                Name = "ColorPreviewChip",
                BackgroundColor3 = color,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -14, 0, 25),
                Size = UDim2.new(0, 88, 0, 30),
                AutoButtonColor = false,
                Text = "",
                ZIndex = 4,
                Children = { corner(v.Radius.Chip) },
            }, v18)

            local guiObject = v2.label(v2.ToHex(color), {
                Size = UDim2.new(1, 0, 1, 0),
                Font = Enum.Font.Code,
                TextSize = 12,
                Color = fn36(color),
                Align = Enum.TextXAlignment.Center,
                ZIndex = 5,
                Parent = TextButton,
            })

            local tbl11

            local tbl12 = {
                c(239, 68, 68),
                c(249, 115, 22),
                c(234, 179, 8),
                c(34, 197, 94),
                c(6, 182, 212),
                c(59, 130, 246),
                obj2.AccentLight,
                c(255, 255, 255),
            }

            local function fn52()
                return string.format(
                    "RGB: %d, %d, %d",
                    math.floor(color.R * 255),
                    math.floor(color.G * 255),
                    math.floor(color.B * 255)
                )
            end

            local function fn53()
                if tbl11 then
                    tbl11.SVBox.BackgroundColor3 = Color3.fromHSV(n15, 1, 1)
                    tbl11.PickerDot.Position = UDim2.new(n16, 0, 1 - n17, 0)
                    tbl11.HueCursor.Position = UDim2.new(0.5, 0, n15, 0)
                    tbl11.RgbDisplay.Text = fn52()
                end
            end

            local function fn54(arg5)
                color = Color3.fromHSV(n15, n16, n17)
                local text = v2.ToHex(color)
                TextButton.BackgroundColor3 = color
                guiObject.Text = text
                guiObject.TextColor3 = fn36(color)
                fn53()

                if saveKey then
                    arg.Window.Save:ElementSave(saveKey, text)
                end

                if arg5 ~= false then
                    pcall(
                        callback,
                        color,
                        text,
                        { R = math.floor(color.R * 255), G = math.floor(color.G * 255), B = math.floor(color.B * 255) }
                    )
                end
            end

            local function fn55()
                local Frame = h("Frame", {
                    Name = "EditorContainer",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 14, 0, 52),
                    Size = UDim2.new(1, -28, 0, 140),
                    ZIndex = 3,
                }, v18)

                local TextButton2 = h("TextButton", {
                    Name = "SVBox",
                    BackgroundColor3 = Color3.fromHSV(n15, 1, 1),
                    BorderSizePixel = 0,
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(1, -32, 0, 82),
                    ClipsDescendants = true,
                    ZIndex = 4,
                    Children = {
                        corner(4),
                        h("Frame", {
                            Name = "SatLayer",
                            BackgroundColor3 = c(255, 255, 255),
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 1, 0),
                            ZIndex = 5,
                            Children = {
                                corner(4),
                                h("UIGradient", {
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0),
                                        NumberSequenceKeypoint.new(1, 1),
                                    }),
                                }),
                            },
                        }),
                        h("Frame", {
                            Name = "ValLayer",
                            BackgroundColor3 = c(0, 0, 0),
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 1, 0),
                            ZIndex = 6,
                            Children = {
                                corner(4),
                                h("UIGradient", {
                                    Rotation = 90,
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(1, 0),
                                    }),
                                }),
                            },
                        }),
                    },
                }, Frame)

                local Frame2 = h("Frame", {
                    Name = "PickerDot",
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = c(255, 255, 255),
                    BorderSizePixel = 0,
                    Position = UDim2.new(n16, 0, 1 - n17, 0),
                    Size = UDim2.new(0, 10, 0, 10),
                    ZIndex = 8,
                    Children = {
                        corner(0, 1),
                        h("Frame", {
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundColor3 = obj2.Well,
                            BorderSizePixel = 0,
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            Size = UDim2.new(0, 6, 0, 6),
                            ZIndex = 9,
                            Children = { corner(0, 1) },
                        }),
                    },
                }, TextButton2)

                local TextButton3 = h("TextButton", {
                    Name = "HueBar",
                    BackgroundColor3 = c(255, 255, 255),
                    BorderSizePixel = 0,
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 22, 0, 82),
                    ClipsDescendants = true,
                    ZIndex = 4,
                    Children = {
                        corner(4),
                        h("UIGradient", {
                            Rotation = 90,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, c(255, 0, 0)),
                                ColorSequenceKeypoint.new(0.17, c(255, 255, 0)),
                                ColorSequenceKeypoint.new(0.33, c(0, 255, 0)),
                                ColorSequenceKeypoint.new(0.5, c(0, 255, 255)),
                                ColorSequenceKeypoint.new(0.67, c(0, 0, 255)),
                                ColorSequenceKeypoint.new(0.83, c(255, 0, 255)),
                                ColorSequenceKeypoint.new(1, c(255, 0, 0)),
                            }),
                        }),
                    },
                }, Frame)

                local Frame3 = h("Frame", {
                    Name = "HueCursor",
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = c(255, 255, 255),
                    BorderSizePixel = 0,
                    Position = UDim2.new(0.5, 0, n15, 0),
                    Size = UDim2.new(1, 0, 0, 3),
                    ZIndex = 7,
                    Children = { corner(0, 1) },
                }, TextButton3)

                local Frame4 = h("Frame", {
                    Name = "SwatchesRow",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 88),
                    Size = UDim2.new(1, 0, 0, 20),
                    ZIndex = 4,
                    Children = { v2.listLayout(5, true, Enum.HorizontalAlignment.Center) },
                }, Frame)

                local Frame5 = h("Frame", {
                    Name = "InfoRow",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 114),
                    Size = UDim2.new(1, 0, 0, 22),
                    ZIndex = 4,
                }, Frame)

                local rgbDisplay = v2.label(fn52(), {
                    Position = UDim2.new(0, 2, 0, 0),
                    Size = UDim2.new(1, -78, 1, 0),
                    Font = Enum.Font.Code,
                    TextSize = 12,
                    Color = obj2.SubText,
                    ZIndex = 5,
                    Parent = Frame5,
                })

                local TextButton4 = h("TextButton", {
                    Name = "CopyHexBtn",
                    BackgroundColor3 = obj2.Tile,
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.new(0, 70, 0, 20),
                    Font = Enum.Font.GothamBold,
                    Text = "COPY HEX",
                    TextColor3 = obj2.SubText,
                    TextSize = 12,
                    AutoButtonColor = false,
                    ZIndex = 5,
                    Children = { corner(4) },
                }, Frame5)

                tbl11 = {
                    Container = Frame,
                    SVBox = TextButton2,
                    PickerDot = Frame2,
                    HueCursor = Frame3,
                    RgbDisplay = rgbDisplay,
                }
                local v19, v20, v21 = ipairs(tbl12)

                for k, backgroundColor3 in v19, v20, v21 do
                    h("TextButton", {
                        Name = "Preset_" .. k,
                        BackgroundColor3 = backgroundColor3,
                        BorderSizePixel = 0,
                        Size = UDim2.new(0, 18, 0, 18),
                        Text = "",
                        AutoButtonColor = false,
                        LayoutOrder = k,
                        ZIndex = 5,
                        Children = { corner(3) },
                    }, Frame4).Activated:Connect(function()
                        color = backgroundColor3
                        local v22, v23, v24 = color:ToHSV()
                        n15 = v22
                        n16 = v23
                        n17 = v24
                        fn54(true)
                    end)
                end

                TextButton4.Activated:Connect(function()
                    local v22 = v2.ToHex(color)

                    pcall(function()
                        if setclipboard then
                            setclipboard(v22)
                            arg.Window.Library:Notify({
                                Title = "Color Copied",
                                Description = v22 .. " copied to clipboard!",
                            })
                        end
                    end)
                end)

                local function fn56(arg5)
                    local absolutePosition = TextButton2.AbsolutePosition
                    local absoluteSize = TextButton2.AbsoluteSize
                    n16 = math.clamp((arg5.Position.X - absolutePosition.X) / absoluteSize.X, 0, 1)
                    n17 = 1 - math.clamp((arg5.Position.Y - absolutePosition.Y) / absoluteSize.Y, 0, 1)
                    fn54(true)
                end

                local v22
                local v23
                local v24

                local function fn57()
                    if v22 then
                        return
                    end
                    v22 = v3.holdScroll(TextButton2)
                end

                local function fn58(arg5)
                    n15 = math.clamp(
                        (arg5.Position.Y - TextButton3.AbsolutePosition.Y) / math.max(TextButton3.AbsoluteSize.Y, 1),
                        0,
                        1
                    )
                    fn54(true)
                end

                local function fn59(input, key)
                    if v23 then
                        return
                    end

                    if
                        input.UserInputType ~= Enum.UserInputType.MouseButton1
                        and input.UserInputType ~= Enum.UserInputType.Touch
                    then
                        return
                    end
                    v23 = input
                    v24 = key
                    flag4 = key == "SV"
                    flag5 = key == "Hue"
                    fn57()

                    if key ~= "SV" then
                        fn58(input)
                    else
                        fn56(input)
                    end

                    input.Changed:Connect(function()
                        if
                            input.UserInputState ~= Enum.UserInputState.End
                                and input.UserInputState ~= Enum.UserInputState.Cancel
                            or v23 ~= input
                        then
                            return
                        end
                        v23 = nil
                        v24 = nil
                        flag4 = false
                        flag5 = false

                        if v22 then
                            v22()
                        end

                        v22 = nil
                    end)
                end

                TextButton2.InputBegan:Connect(function(input)
                    fn59(input, "SV")
                end)

                TextButton3.InputBegan:Connect(function(input)
                    fn59(input, "Hue")
                end)

                local function fn60(input)
                    local flag6 = v23

                    if v23 then
                        flag6 = v23.UserInputType == Enum.UserInputType.Touch

                        if flag6 then
                            flag6 = input.UserInputType == Enum.UserInputType.Touch
                            if flag6 then
                                return input.TouchId == v23.TouchId
                            end
                        end
                    end

                    return flag6
                end

                local function fn61(arg5)
                    if v24 ~= "SV" then
                        if v24 ~= "Hue" then
                            return
                        end
                        fn58(arg5)
                        return
                    end

                    fn56(arg5)
                end

                arg.Window:Bind(UserInputService.InputChanged, function(input)
                    if
                        v23
                        and v23.UserInputType == Enum.UserInputType.MouseButton1
                        and input.UserInputType == Enum.UserInputType.MouseMovement
                    then
                        fn61(input)
                    end
                end)

                arg.Window:Bind(UserInputService.TouchMoved, function(arg5)
                    if fn60(arg5) then
                        fn61(arg5)
                    end
                end)

                local function fn62(input)
                    if v23 then
                        if
                            input ~= v23
                            and not (
                                v23.UserInputType == Enum.UserInputType.MouseButton1
                                    and input.UserInputType == Enum.UserInputType.MouseButton1
                                or fn60(input)
                            )
                        then
                            return
                        end
                        v23 = nil
                        v24 = nil
                        flag4 = false
                        flag5 = false

                        if v22 then
                            v22()
                        end

                        v22 = nil
                    end
                end

                arg.Window:Bind(UserInputService.InputEnded, fn62)
                arg.Window:Bind(UserInputService.TouchEnded, fn62)
            end

            TextButton.Activated:Connect(function()
                if not tbl11 then
                    fn55()
                end

                flag3 = not flag3
                local tween = motor.Tween
                local tbl13 = {}
                local udim2 = UDim2.new
                local n18

                if flag3 then
                    n18 = 204
                else
                    n18 = 46
                end

                tbl13.Size = udim2(1, 0, 0, n18)
                tween(v18, tbl13, 0.26, "Quint.Out")
            end)

            fn54(false)

            fn51(arg, saveKey, {
                Type = "ColorPicker",
                Default = v2.ToHex(v13),
                Set = function(arg5, arg6)
                    color = v2.Hex(arg5, obj2.AccentLight)
                    local v19, v20, v21 = color:ToHSV()
                    n15 = v19
                    n16 = v20
                    n17 = v21
                    fn54(arg6 ~= false)
                end,
                Get = function()
                    return v2.ToHex(color)
                end,
            })

            return {
                Set = function(arg5, arg6)
                    color = v2.Hex(arg6, obj2.AccentLight)
                    local v19, v20, v21 = color:ToHSV()
                    n15 = v19
                    n16 = v20
                    n17 = v21
                    fn54(true)
                end,
                Get = function()
                    return color
                end,
                GetValue = function()
                    return color
                end,
                GetHex = function()
                    return v2.ToHex(color)
                end,
                Instance = v18,
            }
        end

        return obj
    end

    index5.AddSubMenu = index5.addSubMenu
    index5.AddButton = index5.addButton
    index5.AddToggle = index5.addToggle
    index5.AddSlider = index5.addSlider
    index5.AddDropdown = index5.addDropdown
    index5.AddMultiDropdown = index5.addMultiDropdown
    index5.AddTextBox = index5.addTextbox
    index5.AddTextbox = index5.addTextbox
    index5.AddInput = index5.addTextbox
    index5.addInput = index5.addTextbox
    index5.AddLabel = index5.addLabel
    index5.AddKeybind = index5.addKeybind
    index5.AddLine = index5.addLine
    index5.AddDivider = index5.addLine
    index5.addDivider = index5.addLine
    index5.AddParagraph = index5.addParagraph
    index5.AddButtonGrid = index5.addButtonGrid
    index5.AddColorPicker = index5.addColorPicker

    index.CreateWindow = function(library, arg)
        local config = arg or {}
        local obj5 = setmetatable({}, index2)
        obj5.Library = library
        obj5.Save = library.Save
        obj5.RootFolder = config.RootFolder or library.RootFolder or library.Save.FolderName
        obj5.Config = config
        obj5.Title = config.Title or "Quantum Onyx"
        obj5.Subtitle = config.Subtitle or "Untitled"
        obj5.Version = config.Version or "v1.0"
        obj5.ThemeName = config.Theme or library.ThemeName or "Purple"
        obj5.Tabs = {}
        obj5.SearchRegistry = {}
        obj5.StaticElements = {}
        obj5.Favorites = { List = {}, Entries = {} }
        obj5.FirstTab = true
        obj5.LayoutRefreshRegistry = {}
        obj5.ThemeHooks = {}
        obj5.UIVisible = true
        obj5.Connections = {}
        obj5.CleanupHooks = {}
        obj5.TLabel = tLabel
        obj5.TRegister = tRegister
        obj5.TSet = tSet
        obj5.ActiveFns = {}
        obj5.Stats = { actions = 0, started = os.clock() }
        obj5.Perf = { fps = 0, ping = 0, frames = 0, last = os.clock(), subs = {}, count = 0, token = 0 }
        obj5.DesignW = 900
        obj5.DesignH = 520
        obj5.MinW = 720
        obj5.MinH = 340
        obj5.BaseW = 900
        obj5.BaseH = 520
        obj5.HeaderH = 60
        obj5.Pad = 16
        obj5.MiniW = 480
        obj5.ResizeHooks = {}
        obj5.PageOwner = setmetatable({}, { __mode = "k" })
        obj5.PageBase = setmetatable({}, { __mode = "k" })
        obj5.ContentW = obj5.BaseW - obj5.Pad * 2
        obj5.ContentH = obj5.BaseH - obj5.HeaderH - 8 - obj5.Pad

        if config.SaveFile and type(config.SaveFile) == "string" and config.SaveFile ~= "" then
            library.Save:Flush()
            library.Save._fileName = library.Save:GetFileName(config.SaveFile)
            library.Save.Settings = {}
        end

        library.Save:Load()
        obj5.Favorites.List = library.Save:Get("_favorites", {})
        local activeTheme = library.Save:Get("_activeTheme", nil)

        if type(activeTheme) == "string" and library.Themes[activeTheme] then
            obj5.ThemeName = activeTheme
        end

        if library.Themes[obj5.ThemeName] then
            library.ThemeName = obj5.ThemeName
            fn18(obj5.ThemeName)
        end

        local v13 = obj5:Theme()
        local radius = v.Radius
        obj5.ScreenGui = h("ScreenGui", { Name = v2.RandomName(), ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, hui)
        v2.Protect(obj5.ScreenGui, hui)

        obj5.ScreenGui.Destroying:Connect(function()
            obj5:Cleanup()
        end)

        obj5.UIScaleMin = 0.75
        obj5.FitScaleMin = 0.3
        obj5.UIScaleMax = 1.8
        obj5.UIScaleDefault = 1
        obj5.DesignScale = tonumber(library.Save:Get("_opt_UIScale", nil)) or obj5.UIScaleDefault
        obj5.UIScale = h("UIScale", { Scale = 1 })

        obj5.Body = h("Frame", {
            Name = "Body",
            BackgroundColor3 = v13.Body,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.fromOffset(obj5.BaseW, obj5.BaseH),
            Active = true,
            Children = { corner(radius.Window) },
        }, obj5.ScreenGui)

        v3.tone(obj5.Body, v13.BodyLit, v13.Body, 90)
        obj5.UIScale.Parent = obj5.Body
        obj5:BuildChristmasHorns()
        obj5.BackgroundFolder = config.BackgroundFolder or obj5.RootFolder .. "/Backgrounds"
        obj5.DefaultBackground = config.Background

        if config.Background == false then
            obj5.DefaultBackground = ""
        end

        obj5.DefaultBackgroundOpacity = config.BackgroundOpacity
        obj5.DefaultFont = config.FontPreset or config.Font
        obj5.DefaultLanguage = config.Language

        obj5.BackgroundHolder = h("Frame", {
            Name = "BackgroundHolder",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 0,
            ClipsDescendants = true,
            Visible = false,
            Children = { corner(radius.Window) },
        }, obj5.Body)

        obj5.BackgroundTint = h("Frame", {
            Name = "BackgroundTint",
            BackgroundColor3 = v13.Body,
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 2,
            Children = { corner(radius.Window) },
        }, obj5.BackgroundHolder)

        obj5.BackgroundTexture = h("ImageLabel", {
            Name = "BackgroundTexture",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 1,
            Image = "rbxassetid://922275274",
            ScaleType = Enum.ScaleType.Tile,
            TileSize = UDim2.new(0, 112, 0, 112),
            ImageColor3 = v13.AccentLight,
            ImageTransparency = 0.94,
            Visible = config.BackgroundTexture ~= false,
            Children = { corner(radius.Window) },
        }, obj5.Body)

        obj5.TextureEnabled = config.BackgroundTexture ~= false
        library.Notifications:Init()
        obj5:UpdateAutoScale()

        obj5.TopFrame = h("Frame", {
            Name = "Header",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, obj5.HeaderH),
            ZIndex = 5,
            Active = true,
        }, obj5.Body)

        obj5.TitleLabel = v3.plain(obj5, obj5.Title, "HeaderTitle", {
            Position = UDim2.fromOffset(obj5.Pad, 8),
            Size = UDim2.new(0, 226, 0, 24),
            Truncate = true,
            ZIndex = 5,
            Parent = obj5.TopFrame,
        })

        obj5.SubtitleLabel = v3.plain(obj5, "", "HeaderSub", {
            Position = UDim2.fromOffset(obj5.Pad, 33),
            Size = UDim2.new(0, 226, 0, 17),
            Rich = true,
            Truncate = true,
            ZIndex = 5,
            Parent = obj5.TopFrame,
        })

        obj5:SetSubtitle()

        obj5.TopBar = h("Frame", {
            Name = "TopBar",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, -14, 0.5, 0),
            Size = UDim2.new(0, 0, 0, 32),
            AutomaticSize = Enum.AutomaticSize.X,
            ZIndex = 7,
            Children = {
                h("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 6),
                }),
            },
        }, obj5.TopFrame)

        obj5.SaveManagerBtn = obj5:MakeTopButton("SaveManagerBtn", v3.Icons.save, 10)
        obj5.CreditsBtn = obj5:MakeTopButton("CreditsBtn", v3.Icons.users, 20, false, true)
        obj5.SettingsBtn = obj5:MakeTopButton("SettingsBtn", v3.Icons.settings, 30)
        local topButton, noticeIcon2 = obj5:MakeTopButton("NoticeBtn", v3.Icons.bell, 40)
        obj5.NoticeBtn = topButton
        obj5.NoticeIcon = noticeIcon2

        local Frame = h("Frame", {
            Name = "NoticeBadgePill",
            BackgroundColor3 = obj5:Theme().Bad,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, 3, 0, -2),
            Size = UDim2.new(0, 16, 0, 12),
            Visible = false,
            ZIndex = 9,
            Children = { corner(0, 1) },
        }, obj5.NoticeBtn)

        local guiObject = v2.label("", {
            Name = "NoticeBadge",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            Color = v.onColor(obj5:Theme().Bad, obj5:Theme().Text),
            Align = Enum.TextXAlignment.Center,
            ZIndex = 10,
            Parent = Frame,
        })

        obj5.NoticeBadge = guiObject
        obj5.NoticeBadgePill = Frame

        local function noticeBadgePaint()
            local notifications = obj5.Library.Notifications

            if notifications:IsEnabled() then
                local v14 = notifications:UnreadCount()
                Frame.Visible = v14 > 0
                guiObject.Visible = true
                local v15 = guiObject
                local text

                if not (v14 > 9) then
                    text = tostring(v14)
                else
                    text = "9+"
                end

                v15.Text = text
                guiObject.TextColor3 = v.onColor(obj5:Theme().Bad, obj5:Theme().Text)
                Frame.BackgroundColor3 = obj5:Theme().Bad
                local v16 = Frame
                local udim2 = UDim2.fromOffset
                local n15

                if not (v14 > 9) then
                    n15 = 16
                else
                    n15 = 20
                end

                v16.Size = udim2(n15, 12)

                if obj5.NoticeIcon then
                    local noticeIcon = obj5.NoticeIcon
                    local subText

                    if not (v14 > 0) then
                        subText = obj5:Theme().SubText
                    else
                        subText = obj5:Theme().Text

                        if not subText then
                            subText = obj5:Theme().SubText
                            noticeIcon.ImageColor3 = subText
                            return
                        end
                    end

                    noticeIcon.ImageColor3 = subText
                    return
                end

                return
            end

            Frame.Visible = false
            guiObject.Text = ""
        end

        obj5.NoticeBadgePaint = noticeBadgePaint
        noticeBadgePaint()

        obj5.Library.Notifications:SubscribeLog(function()
            noticeBadgePaint()
        end)

        h(
            "Frame",
            { Name = "Spacer", BackgroundTransparency = 1, Size = UDim2.new(0, 6, 0, 1), LayoutOrder = 90 },
            obj5.TopBar
        )
        local topButton2, minimizeIcon = obj5:MakeTopButton("MinimizeButton", v3.Icons.minus, 100, true)
        obj5.MinimizeButton = topButton2
        obj5.MinimizeIcon = minimizeIcon
        obj5.CloseButton = obj5:MakeTopButton("CloseButton", v3.Icons.close, 101, true)

        obj5.StatsPills = h("Frame", {
            Name = "StatsPills",
            BackgroundTransparency = 1,
            Visible = false,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 252, 0.5, 0),
            Size = UDim2.new(0, 146, 0, 28),
            ZIndex = 5,
            Children = { v2.listLayout(6, true, Enum.HorizontalAlignment.Left) },
        }, obj5.TopFrame)

        local function fn52(name, layoutOrder, key)
            local Frame2 = h("Frame", {
                Name = name,
                BackgroundColor3 = v13.Tile,
                BorderSizePixel = 0,
                LayoutOrder = layoutOrder,
                Size = UDim2.new(0, 60, 0, 24),
                Children = { corner(radius.Chip), stroke(v13.Line, 0.55, 1) },
            }, obj5.StatsPills)

            local v14 = v2.label(key, {
                Size = UDim2.new(1, 0, 1, 0),
                Font = Enum.Font.GothamBold,
                TextSize = 11,
                Color = v13.Mute,
                Align = Enum.TextXAlignment.Center,
                Parent = Frame2,
            })

            Frame2:SetAttribute("PillFor", name)
            return 143219600, v14
        end

        obj5.FpsLabel = table.pack(fn52("FpsPill", 1, "- FPS"))[2]
        obj5.PingLabel = table.pack(fn52("PingPill", 2, "9999 ms"))[2]
        obj5.StatsPillsGap = 8
        obj5.StatsPills.Size = UDim2.new(0, 128, 0, 24)
        obj5.FpsLabel.Text = "000 FPS"
        obj5.PingLabel.Text = "0000 ms"

        obj5.TabContainer = h("Frame", {
            Name = "TabBar",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 252, 0.5, 0),
            Size = UDim2.new(0, 380, 0, 40),
            ZIndex = 5,
        }, obj5.TopFrame)

        obj5.TabScroll = h("ScrollingFrame", {
            Name = "TabScroll",
            Active = true,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            ScrollBarThickness = 0,
            ScrollBarImageTransparency = 1,
            ScrollingDirection = Enum.ScrollingDirection.X,
            AutomaticCanvasSize = Enum.AutomaticSize.X,
            CanvasSize = UDim2.new(),
            ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
            ZIndex = 6,
            ClipsDescendants = true,
            Children = { v2.padding(0, 6, 0, 6) },
        }, obj5.TabContainer)

        obj5.TabLayout = h("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
        }, obj5.TabScroll)

        obj5.TabIndicator = h("Frame", {
            Name = "TabIndicator",
            BorderSizePixel = 0,
            ZIndex = 2,
            Visible = false,
            Size = UDim2.new(1, 0, 1, 0),
            Children = { corner(radius.Tile) },
        })

        v3.tone(obj5.TabIndicator, v13.AccentSoft, v13.AccentDeep, 0)

        v3.tone(
            h("Frame", {
                Name = "Bar",
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 1, -3),
                Size = UDim2.new(0.40000000596046448, 0, 0, 2),
                ZIndex = 3,
                Children = { corner(0, 1) },
            }, obj5.TabIndicator),
            v13.AccentLight,
            v13.Accent,
            0
        )

        obj5.TabScroll.InputChanged:Connect(function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseWheel then
                return
            end

            motor.Tween(obj5.TabScroll, {
                CanvasPosition = Vector2.new(math.max(0, obj5.TabScroll.CanvasPosition.X - input.Position.Z * 70), 0),
            }, 0.15, "Quad.Out")
        end)

        obj5.MainContainer = h("Frame", {
            Name = "Pages",
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(obj5.Pad, obj5.HeaderH + 8),
            Size = UDim2.fromOffset(obj5.ContentW, obj5.ContentH),
            ZIndex = 2,
            ClipsDescendants = true,
        }, obj5.Body)

        obj5.Container = h("Folder", { Name = "Container" }, obj5.MainContainer)

        obj5.PageCurtain = h("Frame", {
            Name = "PageCurtain",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            Active = false,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 3,
            Children = { corner(radius.Window) },
        }, obj5.Body)

        v3.tone(obj5.PageCurtain, v13.BodyLit, v13.Body, 90)

        obj5.Curtain = h("Frame", {
            Name = "Curtain",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Visible = false,
            Active = false,
            ClipsDescendants = true,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 60,
            Children = { corner(radius.Window) },
        }, obj5.Body)

        v3.tone(obj5.Curtain, v13.BodyLit, v13.Body, 90)

        obj5.OpenScan = h("Frame", {
            Name = "OpenScan",
            BackgroundColor3 = v13.AccentLight,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, -24, 0, 2),
            Visible = false,
            Active = false,
            ZIndex = 61,
            Children = {
                corner(0, 1),
                h("UIGradient", {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.2, 0.2),
                        NumberSequenceKeypoint.new(0.5, 0),
                        NumberSequenceKeypoint.new(0.8, 0.2),
                        NumberSequenceKeypoint.new(1, 1),
                    }),
                }),
            },
        }, obj5.Curtain)

        obj5:LayoutHeader()

        if not obj5.Save:Get("_opt_WinPos", nil) then
            motor.CancelAll(obj5.Body)
            obj5.Body.Position = UDim2.new(0.5, 0, 0.5, 0)
        end

        task.defer(function()
            if obj5.TopBar and obj5.TopBar.AbsoluteSize.X > 0 and obj5.TopFrame then
                obj5:LayoutHeader()
                return
            end

            task.delay(0.1, function()
                if obj5.TopBar and obj5.TopBar.AbsoluteSize.X > 0 and obj5.TopFrame then
                    obj5:LayoutHeader()
                end
            end)
        end)

        obj5.ToggleClose = h("Frame", {
            Name = "ToggleClose",
            BackgroundColor3 = v13.Card,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0.016000000759959221, 0, 0.21899999678134918, 0),
            Size = UDim2.new(0, 74, 0, 74),
            Active = true,
            Children = { corner(0, 1) },
        }, obj5.ScreenGui)

        obj5.ToggleUIScale = h("UIScale", { Scale = 1 }, obj5.ToggleClose)

        obj5.ToggleLogo = h("ImageButton", {
            Name = "ToggleLogo",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(1, 0, 1, 0),
            AutoButtonColor = false,
            Image = v3.Logo,
            Active = true,
            Children = { corner(0, 1) },
        }, obj5.ToggleClose)

        obj5.TogglePulseScale = h("UIScale", { Name = "TogglePulseScale", Scale = 1 }, obj5.ToggleLogo)
        local save = obj5.Save

        obj5:Bind(obj5.Body:GetPropertyChangedSignal("Position"), function()
            save.GeomDirty = os.clock()
            if save.GeomJob then
                return
            end

            save.GeomJob = task.delay(2, function()
                save.GeomJob = nil
                if obj5.Minimized then
                    return
                end
                local position = obj5.Body.Position
                save:ElementSave(
                    "_opt_WinPos",
                    { x = position.X.Scale, xo = position.X.Offset, y = position.Y.Scale, yo = position.Y.Offset }
                )
            end)
        end)

        local optWinPos = obj5.Save:Get("_opt_WinPos", nil)

        if type(optWinPos) ~= "table" or not (tonumber(optWinPos.x) or tonumber(optWinPos.y)) then
            motor.CancelAll(obj5.Body)
            obj5.Body.Position = UDim2.new(0.5, 0, 0.5, 0)
        else
            obj5.Body.Position = UDim2.new(
                tonumber(optWinPos.x) or 0.5,
                tonumber(optWinPos.xo) or 0,
                tonumber(optWinPos.y) or 0.5,
                tonumber(optWinPos.yo) or 0
            )
            obj5:ClampBody()
            local position = obj5.Body.Position
            local area = obj5:GetArea()
            local n15 = math.max(obj5.UIScale.Scale, 0.01)
            local n16 = obj5.Body.Size.X.Offset * n15 / 2
            local n17 = obj5.Body.Size.Y.Offset * n15 / 2
            local n18 = area.X * position.X.Scale + position.X.Offset
            local n19 = area.Y * position.Y.Scale + position.Y.Offset

            if not (n18 > n16 and n18 < area.X - n16 and n19 > n17 and n19 < area.Y - n17) then
                motor.CancelAll(obj5.Body)
                obj5.Body.Position = UDim2.new(0.5, 0, 0.5, 0)
            end
        end

        local function bind(arg2, arg3)
            return obj5:Bind(arg2, arg3)
        end

        local function fn53()
            obj5:ClampBody()
        end

        v2.MakeDraggable(obj5.TopFrame, obj5.Body, UserInputService, bind, fn53)
        obj5:SetupToggle()
        obj5:SetupWindowButtons()
        obj5:SetupSearch()
        obj5.ActivePanel = v5.Create(obj5)
        obj5:BuildDefaultTab()
        obj5:SetupOnboarding()
        obj5:UpdateAutoScale()
        local fn54 = obj5
        obj5.PresentUI(fn54)
        local count = 0

        fn54 = function()
            if obj5.Destroyed then
                return
            end
            count += 1
            local screenGui = obj5.ScreenGui
            local absoluteSize

            if screenGui then
                absoluteSize = screenGui.AbsoluteSize or Vector2.new(0, 0)
            else
                absoluteSize = Vector2.new(0, 0)
            end

            if not (absoluteSize.X >= 50) or not (absoluteSize.Y >= 50) then
                if not (count < 40) then
                    return
                end
                task.delay(0.1, fn54)
                return
            end

            obj5:UpdateAutoScale()

            if obj5.LayoutHeader then
                obj5:LayoutHeader()
            end

            obj5:ClampBody()
        end

        task.defer(fn54)
        local currentCamera = workspace.CurrentCamera
        local flag3 = false
        local v14

        local function fn55()
            if obj5.Destroyed then
                return
            end
            local area = obj5:GetArea()
            if v14 and math.abs(area.X - v14.X) < 0.5 and math.abs(area.Y - v14.Y) < 0.5 then
                return
            end
            v14 = area
            obj5:SetUIScalePreview(obj5.PreferredScale or obj5:ScaleFromStored())

            if obj5.LayoutHeader then
                obj5:LayoutHeader()
            end

            obj5:ClampBody()

            if obj5.GetScaleReadout then
                local scaleReadout = obj5:GetScaleReadout()

                if scaleReadout then
                    scaleReadout()
                end
            end
        end

        local function fn56()
            if flag3 then
                return
            end
            flag3 = true

            task.defer(function()
                flag3 = false
                fn55()
            end)
        end

        if currentCamera then
            obj5:Bind(currentCamera:GetPropertyChangedSignal("ViewportSize"), fn56)
        end

        obj5:Bind(obj5.ScreenGui:GetPropertyChangedSignal("AbsoluteSize"), fn56)

        obj5:Bind(obj5.UIScale:GetPropertyChangedSignal("Scale"), function()
            if obj5.LayoutHeader then
                task.defer(function()
                    obj5:LayoutHeader()
                end)
            end
        end)

        table.insert(library.Windows, obj5)
        return obj5
    end

    index.Motor = motor

    index.DestroyGui = function(arg)
        for i = #arg.Windows, 1, -1 do
            arg.Windows[i]:Destroy()
        end
    end

    return index
end

warn("[QuantumOnyx] unsupported environment")
