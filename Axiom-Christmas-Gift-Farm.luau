-- Axiom Christmas Script v2 | Blox Fruits Third Sea
-- Re-run safely; Stop() restores movement, collision and visuals.
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CollectionService = game:GetService("CollectionService")
local player = Players.LocalPlayer
local boxFolder = workspace:WaitForChild("ChristmasGiftBoxes", 12)
assert(boxFolder, "No ChristmasGiftBoxes folder in this server")
local old = getgenv().AxiomChristmasGifts
if old and old.Stop then old.Stop() end
if old and not old.Stop then
    old.running = false
    local stale = player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("AxiomChristmasESP")
    if stale then stale:Destroy() end
end
local config = require(player.PlayerScripts.ChristmasLocal.GiftBoxConfig)
local combat = require(RS.Controllers.CombatController)

local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/1.6.66/main.lua"))()
assert(WindUI and WindUI.CreateWindow, "WindUI could not be loaded")
WindUI:SetParent(player:WaitForChild("PlayerGui"))
local Window = WindUI:CreateWindow({
    Title = "Axiom Christmas Script", Author = "Axiom", Icon = "gift",
    Folder = "AxiomChristmas", Theme = "Dark",
    Size = UDim2.fromOffset(520, 410), SideBarWidth = 145,
    OpenButton = {Title = "Gifts", Icon = "gift", Enabled = true, Draggable = true}
})
local FarmTab = Window:Tab({Title = "Gift Farm", Icon = "gift"})
local EspTab = Window:Tab({Title = "Gift ESP", Icon = "eye"})
local LootTab = Window:Tab({Title = "Collected", Icon = "package-check"})
local EventTab = Window:Tab({Title = "Present Event", Icon = "clock"})

local progress = getgenv().AxiomChristmasProgress
if type(progress) ~= "table" then
    progress = {total = 0, items = {}, history = {}}
    getgenv().AxiomChristmasProgress = progress
end
progress.total = tonumber(progress.total) or 0
progress.items = progress.items or {}
progress.history = progress.history or {}
progress.presents = tonumber(progress.presents) or 0
if progress.items["Item #591"] then
    progress.items.Candy = (progress.items.Candy or 0) + progress.items["Item #591"]
    progress.items["Item #591"] = nil
    for _, entry in ipairs(progress.history) do
        entry.reward = tostring(entry.reward or ""):gsub("Item #591", "Candy")
    end
end

local state = {
    running = true, farm = false, esp = true, killMobs = true, autoHaki = true,
    autoPresent = true, openEventGift = false, eventMode = false,
    eventAt = nil, eventBaseline = nil, eventTools = {}, seenEventTools = setmetatable({}, {__mode="k"}),
    speed = 200, mobDistance = 30, lastHealth = nil, lastReposition = 0,
    target = nil, targetKind = nil, motion = nil, pending = false, failed = {},
    visuals = {}, mobVisuals = {}, connections = {}, lastAttack = 0, lastHits = -1, lastProgress = os.clock(),
    completed = setmetatable({}, {__mode = "k"}), progress = progress,
    stats = {moves = 0, attacks = 0, skips = 0, mobs = 0},
    lastGiftPos = old and old.lastGiftPos or nil,
    lastGiftAt = old and old.lastGiftAt or 0,
    recentGifts = old and old.recentGifts or
        (old and old.lastGiftPos and {{pos=old.lastGiftPos, at=old.lastGiftAt}} or {})
}
getgenv().AxiomChristmasGifts = state
local overlay = Instance.new("ScreenGui")
overlay.Name = "AxiomChristmasESP"
overlay.ResetOnSpawn = false
overlay.IgnoreGuiInset = true
overlay.Parent = player:WaitForChild("PlayerGui")

local function active(box)
    return box and box:IsA("Model") and box.Parent == boxFolder
        and box.Name == config.MODEL
        and box:GetAttribute(config.ATTRIBUTES.State) == config.STATES.Idle
end
local function coreOf(box)
    local core = box and (box:FindFirstChild(config.CORE, true) or box.PrimaryPart)
    return core and core:IsA("BasePart") and core or nil
end
local function mobAlive(model)
    if not model or not model:IsA("Model") or not model:IsDescendantOf(workspace)
        or not CollectionService:HasTag(model, config.MOB_TAG) then return false end
    local hum = model:FindFirstChildOfClass("Humanoid")
    return hum ~= nil and hum.Health > 0 and model:FindFirstChild("HumanoidRootPart") ~= nil
end
local function validTarget(model, kind)
    return kind == "mob" and mobAlive(model) or kind == "box" and active(model)
end
local function countActive()
    local count = 0
    for box in pairs(state.visuals) do if active(box) then count += 1 end end
    return count
end

local itemsService, itemConfig
pcall(function()
    itemsService = require(RS:WaitForChild("ItemReplicationService"))
    itemConfig = require(RS:WaitForChild("ItemConfig"))
end)
local function inventory()
    local result = {}
    if itemsService and itemConfig then
        pcall(function()
            for _, item in itemsService:GetItems(itemsService.KEYS.QUANTITY) do
                local amount = tonumber(item.Value)
                if amount and amount > 0 then
                    local ok, cfg = pcall(function() return itemConfig.match(item.ItemId):unwrap() end)
                    local name = ok and cfg and cfg.Display and cfg.Display.Name
                    name = name or (ok and cfg and cfg.Index and cfg.Index.StorageKey)
                        or ("Item #" .. tostring(item.ItemId))
                    result[name] = (result[name] or 0) + amount
                end
            end
        end)
    end
    local data = player:FindFirstChild("Data")
    for _, name in ipairs({"Beli", "Fragments", "Valor"}) do
        local value = data and data:FindFirstChild(name)
        if value and value:IsA("ValueBase") then result[name] = tonumber(value.Value) or 0 end
    end
    return result
end
local baseline = inventory()
local summary = LootTab:Paragraph({Title = "Collection totals", Desc = "Waiting for gifts..."})
local recent = LootTab:Paragraph({Title = "Recent gift drops", Desc = "No gifts tracked yet."})
local farmStatus = FarmTab:Paragraph({Title = "Status", Desc = "Ready"})
local espStatus = EspTab:Paragraph({Title = "ESP details", Desc = "Live distances and target path."})
local eventStatus = EventTab:Paragraph({Title = "Next present", Desc = "Waiting for the server timer..."})
local function updateHistory()
    local gains = {}
    for name, qty in pairs(progress.items) do
        if qty > 0 then table.insert(gains, {name = name, qty = qty}) end
    end
    table.sort(gains, function(a,b) return a.qty > b.qty end)
    local lines = {}
    for i=1, math.min(#gains, 8) do
        local entry = gains[i]
        table.insert(lines, entry.name .. " +" .. tostring(entry.qty))
    end
    if #lines == 0 then table.insert(lines, "No item gains recorded yet.") end
    pcall(function() summary:SetDesc("Boxes collected: " .. progress.total ..
        "\nPresent events claimed: " .. progress.presents .. "\n" .. table.concat(lines, "\n")) end)
    local history = {}
    for i = #progress.history, math.max(1, #progress.history - 9), -1 do
        local entry = progress.history[i]
        table.insert(history, (entry.time or "?") .. "  •  " .. (entry.reward or "Reward pending"))
    end
    pcall(function() recent:SetDesc(#history > 0 and table.concat(history, "\n") or "No gifts tracked yet.") end)
end
updateHistory()

local function stopMotion()
    local m = state.motion
    if not m then return end
    state.motion = nil
    if m.tween then pcall(function() m.tween:Cancel(); m.tween:Destroy() end) end
    if m.stepped then m.stepped:Disconnect() end
    if m.root and m.root.Parent then
        m.root.Anchored = m.wasAnchored
        m.root.AssemblyLinearVelocity = Vector3.zero
        m.root.AssemblyAngularVelocity = Vector3.zero
    end
    if m.force then m.force:Destroy() end
    if m.proxy then m.proxy:Destroy() end
    for part, was in pairs(m.collision) do
        if part.Parent then part.CanCollide = was end
    end
end

local function removeVisual(box)
    local v = state.visuals[box]
    if not v then return end
    if v.conn then v.conn:Disconnect() end
    if v.bill then v.bill:Destroy() end
    if v.highlight then v.highlight:Destroy() end
    state.visuals[box] = nil
end
local function recordBreak(box)
    if state.completed[box] then return end
    state.completed[box] = true
    state.pending = true
    local pos = box:GetPivot().Position
    state.lastGiftPos = pos
    state.lastGiftAt = os.clock()
    table.insert(state.recentGifts, {pos = pos, at = state.lastGiftAt})
    if #state.recentGifts > 15 then table.remove(state.recentGifts, 1) end
    local entry = {time = os.date("%H:%M:%S"), reward = "Checking reward...", position = pos}
    table.insert(progress.history, entry)
    progress.total += 1
    updateHistory()
    task.delay(1.65, function()
        local now = inventory()
        local found = {}
        for name, amount in pairs(now) do
            local delta = amount - (baseline[name] or 0)
            if delta > 0 then
                progress.items[name] = (progress.items[name] or 0) + delta
                table.insert(found, name .. " +" .. tostring(delta))
            end
        end
        table.sort(found)
        entry.reward = #found > 0 and table.concat(found, ", ") or "Box opened; no inventory increase seen"
        baseline = now
        state.pending = false
        if state.running then updateHistory() end
    end)
end
local function onBoxEnd(box)
    if box == state.target and state.targetKind == "box" then
        state.target = nil
        state.targetKind = nil
        stopMotion()
        if box:GetAttribute(config.ATTRIBUTES.State) == config.STATES.Broken then
            recordBreak(box)
        end
    end
    removeVisual(box)
end
local function removeMobVisual(model)
    local v = state.mobVisuals[model]
    if not v then return end
    if v.bill then v.bill:Destroy() end
    if v.highlight then v.highlight:Destroy() end
    state.mobVisuals[model] = nil
end
local function addMobVisual(model)
    if not state.running or not mobAlive(model) or state.mobVisuals[model] then return end
    local root = model:FindFirstChild("HumanoidRootPart")
    local bill = Instance.new("BillboardGui")
    bill.Name = "AxiomGiftMobMarker"
    bill.Adornee = root
    bill.Size = UDim2.fromOffset(175, 38)
    bill.StudsOffset = Vector3.new(0, 4.7, 0)
    bill.AlwaysOnTop = true
    bill.MaxDistance = 35000
    bill.Parent = overlay
    local text = Instance.new("TextLabel")
    text.Name = "MobDistance"
    text.Size = UDim2.fromScale(1, 1)
    text.BackgroundColor3 = Color3.fromRGB(43, 23, 31)
    text.BackgroundTransparency = 0.12
    text.TextColor3 = Color3.fromRGB(255, 166, 107)
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.Parent = bill
    Instance.new("UICorner", text).CornerRadius = UDim.new(0, 9)
    local stroke = Instance.new("UIStroke"); stroke.Thickness = 1.8; stroke.Parent = text
    state.mobVisuals[model] = {bill = bill, text = text, stroke = stroke, root = root}
end
local function closestMob(root)
    local best, dist
    for _, model in ipairs(CollectionService:GetTagged(config.MOB_TAG)) do
        if mobAlive(model) and not (state.failed[model] and state.failed[model] > os.clock()) then
            local pos = model.HumanoidRootPart.Position
            local d = (pos-root.Position).Magnitude
            local nearGift = false
            for _, entry in ipairs(state.recentGifts) do
                if os.clock()-entry.at < 90 and (pos-entry.pos).Magnitude < 550 then
                    nearGift = true
                    break
                end
            end
            if nearGift and d < 750 then
                if not dist or d < dist then best, dist = model, d end
            end
        end
    end
    return best, dist
end
local function addVisual(box)
    if not state.running or state.visuals[box] or not active(box) then return end
    local core = coreOf(box)
    if not core then return end
    local bill = Instance.new("BillboardGui")
    bill.Name = "AxiomGiftMarker"
    bill.Adornee = core
    bill.Size = UDim2.fromOffset(156, 38)
    bill.StudsOffset = Vector3.new(0, 4.7, 0)
    bill.AlwaysOnTop = true
    bill.MaxDistance = 35000
    bill.Parent = overlay
    local text = Instance.new("TextLabel")
    text.Name = "GiftDistance"
    text.Size = UDim2.fromScale(1, 1)
    text.BackgroundColor3 = Color3.fromRGB(14, 23, 33)
    text.BackgroundTransparency = 0.12
    text.TextColor3 = Color3.fromRGB(117, 242, 255)
    text.TextStrokeTransparency = 0.5
    text.TextScaled = true
    text.Font = Enum.Font.GothamBold
    text.Parent = bill
    Instance.new("UICorner", text).CornerRadius = UDim.new(0, 9)
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1.8
    stroke.Parent = text
    local record = {bill = bill, text = text, stroke = stroke, core = core}
    record.conn = box:GetAttributeChangedSignal(config.ATTRIBUTES.State):Connect(function()
        if not active(box) then onBoxEnd(box) end
    end)
    state.visuals[box] = record
end
local function closest(root)
    local best, dist
    for box, v in pairs(state.visuals) do
        if active(box) and not (state.failed[box] and state.failed[box] > os.clock()) then
            local d = (v.core.Position - root.Position).Magnitude
            if not dist or d < dist then best, dist = box, d end
        end
    end
    return best, dist
end
local function skip()
    local box = state.target
    if not box then return end
    state.failed[box] = os.clock() + 90
    state.target = nil
    state.targetKind = nil
    state.stats.skips += 1
    stopMotion()
    pcall(function() farmStatus:SetDesc("Skipped this box for 90 seconds.") end)
end
function state.Stop()
    if not state.running then return end
    state.running = false
    state.farm = false
    if state.charToolConnection then state.charToolConnection:Disconnect() end
    stopMotion()
    for _, conn in ipairs(state.connections) do conn:Disconnect() end
    for box in pairs(state.visuals) do removeVisual(box) end
    for mob in pairs(state.mobVisuals) do removeMobVisual(mob) end
    overlay:Destroy()
    pcall(function() Window:Destroy() end)
    if getgenv().AxiomChristmasGifts == state then getgenv().AxiomChristmasGifts = nil end
end
table.insert(state.connections, boxFolder.ChildAdded:Connect(function(box) task.defer(addVisual, box) end))
table.insert(state.connections, boxFolder.ChildRemoved:Connect(onBoxEnd))
table.insert(state.connections, CollectionService:GetInstanceAddedSignal(config.MOB_TAG):Connect(function(model)
    task.defer(addMobVisual, model)
end))
for _, box in ipairs(boxFolder:GetChildren()) do addVisual(box) end

-- Zen Hub travel pattern: tween an anchored proxy and follow it on Stepped.
local function beginTravel(box, root, hum, kind, goalOverride)
    local core = kind == "mob" and box:FindFirstChild("HumanoidRootPart") or coreOf(box)
    if not core and not goalOverride then return false end
    stopMotion()
    local goal = goalOverride
    if not goal then
        local base = kind == "mob" and core.Position or box:GetPivot().Position
        local flat = Vector3.new(root.Position.X - base.X, 0, root.Position.Z - base.Z)
        local side = flat.Magnitude > 0.1 and flat.Unit or Vector3.new(0, 0, 1)
        local nearby = base + side * (kind == "mob" and state.mobDistance or 5)
        local rayParams = RaycastParams.new()
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.FilterDescendantsInstances = {box, root.Parent}
        local ground = workspace:Raycast(nearby + Vector3.new(0, 28, 0),
            Vector3.new(0, -95, 0), rayParams)
        local standingY = ground and ground.Position.Y + hum.HipHeight + root.Size.Y / 2
            or base.Y + hum.HipHeight + root.Size.Y / 2
        local position = Vector3.new(nearby.X, standingY, nearby.Z)
        goal = CFrame.lookAt(position, Vector3.new(core.Position.X, standingY, core.Position.Z))
    end
    local distance = (root.Position - goal.Position).Magnitude
    local proxy = Instance.new("Part")
    proxy.Name = "AxiomChristmasTweenProxy"
    proxy.Size = Vector3.one
    proxy.Anchored = true
    proxy.CanCollide = false
    proxy.CanTouch = false
    proxy.CanQuery = false
    proxy.Transparency = 1
    proxy.CFrame = root.CFrame
    proxy.Parent = workspace
    local force = Instance.new("BodyVelocity")
    force.Name = "AxiomChristmasFloat"
    force.MaxForce = Vector3.new(100000,100000,100000)
    force.P = 10000
    force.Velocity = Vector3.zero
    force.Parent = root
    local m = {
        box = box, root = root, proxy = proxy, force = force,
        kind = kind,
        goal = goal, collision = {}, wasAnchored = root.Anchored,
        mode = distance <= 9 and "hold" or "travel",
        started = os.clock(), timeout = math.max(distance / state.speed + 6, 8)
    }
    for _, part in ipairs(root.Parent:GetDescendants()) do
        if part:IsA("BasePart") then
            m.collision[part] = part.CanCollide
            part.CanCollide = false
        end
    end
    state.motion = m
    m.stepped = RunService.Stepped:Connect(function()
        if not state.running or state.motion ~= m or not root.Parent then return end
        if hum.Health <= 0 then stopMotion(); return end
        for part in pairs(m.collision) do
            if part.Parent and part.CanCollide then part.CanCollide = false end
        end
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        root.CFrame = m.mode == "hold" and m.goal or proxy.CFrame
        if m.mode == "hold" and not root.Anchored then root.Anchored = true end
    end)
    if m.mode == "travel" then
        m.tween = TweenService:Create(proxy,
            TweenInfo.new(distance / state.speed, Enum.EasingStyle.Linear), {CFrame = goal})
        m.tween.Completed:Connect(function(playback)
            if state.motion ~= m then return end
            if playback == Enum.PlaybackState.Completed and
                (kind == "present" and state.eventMode or validTarget(box, kind)) then
                m.mode = "hold"
                proxy.CFrame = goal
                root.CFrame = goal
                root.Anchored = true
            else
                if kind == "present" then stopMotion() else skip() end
            end
        end)
        m.tween:Play()
        state.stats.moves += 1
    else
        proxy.CFrame = goal
        root.CFrame = goal
        root.Anchored = true
    end
    return true
end

-- Zen Hub's direct RegisterHit(Core) does not register on this gift model.
-- Its melee selection is kept; CombatController:Attack is verified against gift boxes.
local function attackBox(box, root, hum)
    local core = coreOf(box)
    if not core then skip(); return end
    local tool = root.Parent:FindFirstChild("Electro") or player.Backpack:FindFirstChild("Electro")
    if not tool then
        pcall(function() farmStatus:SetDesc("Electro tool unavailable. Equip a melee weapon.") end)
        skip()
        return
    end
    if tool.Parent ~= root.Parent then
        hum:EquipTool(tool)
        return
    end
    local hits = box:GetAttribute(config.ATTRIBUTES.Hits) or 0
    if hits ~= state.lastHits then state.lastHits = hits; state.lastProgress = os.clock() end
    if os.clock() - state.lastProgress > 8 then skip(); return end
    if os.clock() - state.lastAttack >= 0.45 then
        state.lastAttack = os.clock()
        local ok = pcall(function() combat:Attack(tool) end)
        if ok then state.stats.attacks += 1 end
    end
end
local registerAttack = RS.Modules.Net:FindFirstChild("RE/RegisterAttack")
local registerHit = RS.Modules.Net:FindFirstChild("RE/RegisterHit")
local function attackMob(model, root, hum)
    local mobRoot = model:FindFirstChild("HumanoidRootPart")
    if not mobRoot then skip(); return end
    local tool = root.Parent:FindFirstChild("Electro") or player.Backpack:FindFirstChild("Electro")
    if not tool then skip(); return end
    if tool.Parent ~= root.Parent then hum:EquipTool(tool); return end
    if os.clock()-state.lastAttack < 0.27 then return end
    state.lastAttack = os.clock()
    state.attackedMob = model
    -- Zen Hub's fast melee sequence; the standard controller is a fallback.
    local ok = pcall(function()
        if registerAttack and registerHit then
            registerAttack:FireServer(0.3)
            registerHit:FireServer(mobRoot, {{model, mobRoot}})
        else
            combat:Attack(tool)
        end
    end)
    if not ok or os.clock()-state.lastProgress > 2.5 then
        pcall(function() combat:Attack(tool) end)
    end
    state.stats.attacks += 1
    local health = model:FindFirstChildOfClass("Humanoid")
    if health and health.Health < (state.lastMobHealth or math.huge) then state.lastProgress = os.clock() end
    state.lastMobHealth = health and health.Health or 0
    if os.clock()-state.lastProgress > 10 then skip() end
end

local autoToggle = FarmTab:Toggle({Title = "Auto Collect Gifts", Desc = "Stable proxy tween and melee hits", Default = false,
    Callback = function(value)
        state.farm = value
        if not value then state.target = nil; stopMotion() end
    end})
FarmTab:Slider({Title = "Tween speed (studs/s)", Desc = "Kept below 250",
    Value = {Min = 80, Max = 240, Default = 200}, Step = 5,
    Callback = function(value) state.speed = math.clamp(tonumber(value) or 200, 80, 240) end})
FarmTab:Slider({Title = "Mob stand-off distance", Desc = "Ground level combat like the video",
    Value = {Min = 24, Max = 50, Default = 30}, Step = 1,
    Callback = function(value) state.mobDistance = math.clamp(tonumber(value) or 30, 24, 50) end})
FarmTab:Button({Title = "Skip current target", Desc = "Try another gift or mob; retry after 90 seconds", Callback = skip})
FarmTab:Toggle({Title = "Auto kill gift mobs", Desc = "Prioritize mobs released from gift boxes", Default = true,
    Callback = function(value) state.killMobs = value end})
FarmTab:Toggle({Title = "Auto Haki after respawn", Desc = "Restore Buso whenever your character returns", Default = true,
    Callback = function(value) state.autoHaki = value end})
FarmTab:Button({Title = "Stop script", Desc = "Restore movement and remove ESP", Callback = function() state.Stop() end})
EspTab:Toggle({Title = "Gift ESP", Desc = "Distance, hit progress, highlights and target beam", Default = true,
    Callback = function(value) state.esp = value end})
EspTab:Paragraph({Title = "Color guide", Desc = "Gold = current target  •  Cyan = available  •  Rainbow = outline"})
LootTab:Button({Title = "Refresh history", Callback = updateHistory})
EventTab:Toggle({Title = "Auto farm present event", Desc = "Return to Candy Cane before each hourly drop",
    Default = true, Callback = function(value) state.autoPresent = value end})
EventTab:Toggle({Title = "Auto open Holiday Gift", Desc = "Optional: use the gift tool after it appears",
    Default = false, Callback = function(value) state.openEventGift = value end})
local presentStage = require(player.PlayerScripts.ChristmasLocal.PresentCountdown.Stage)
local function presentGoal(root, hum)
    local ok, center = pcall(presentStage.center)
    if not ok or typeof(center) ~= "Vector3" then return nil end
    local spot = center + Vector3.new(0, 0, 20)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {root.Parent}
    local ground = workspace:Raycast(spot + Vector3.new(0, 60, 0),
        Vector3.new(0, -130, 0), params)
    local y = (ground and ground.Position.Y or center.Y) + hum.HipHeight + root.Size.Y/2
    return CFrame.lookAt(Vector3.new(spot.X, y, spot.Z), Vector3.new(center.X, y, center.Z))
end
local function observeEventTool(tool)
    if not state.running or not state.eventMode or not tool:IsA("Tool")
        or not tool.Name:find("Holiday Gift", 1, true) or state.seenEventTools[tool] then return end
    state.seenEventTools[tool] = true
    table.insert(state.eventTools, tool.Name)
    if state.openEventGift then
        task.delay(1, function()
            if not state.running or not tool.Parent then return end
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                pcall(function() hum:EquipTool(tool); tool:Activate() end)
            end
        end)
    end
end
local function startPresentEvent(at)
    state.eventMode = true
    state.eventAt = at
    state.eventBaseline = inventory()
    state.eventTools = {}
    state.target = nil
    state.targetKind = nil
    stopMotion()
    for _, holder in ipairs({player.Backpack, player.Character}) do
        if holder then for _, tool in ipairs(holder:GetChildren()) do observeEventTool(tool) end end
    end
end
local function finishPresentEvent()
    local nowItems = inventory()
    local changes = {}
    for name, amount in pairs(nowItems) do
        local difference = amount - ((state.eventBaseline or {})[name] or 0)
        if difference > 0 then
            progress.items[name] = (progress.items[name] or 0) + difference
            table.insert(changes, name .. " +" .. difference)
        end
    end
    table.sort(changes)
    local gotPresent = #state.eventTools > 0 or #changes > 0
    if gotPresent then progress.presents += 1 end
    table.insert(progress.history, {
        time = os.date("%H:%M:%S"),
        reward = gotPresent and ("Present event: " ..
            (#state.eventTools > 0 and table.concat(state.eventTools, ", ") or "gift received") ..
            (#changes > 0 and " | " .. table.concat(changes, ", ") or ""))
            or "Present event: no reward detected"
    })
    baseline = nowItems
    state.eventMode = false
    state.eventAt = nil
    state.eventBaseline = nil
    stopMotion()
    updateHistory()
end
EventTab:Button({Title = "Go to present island now", Desc = "Travel there and wait briefly",
    Callback = function()
        if not state.eventMode then startPresentEvent(workspace:GetServerTimeNow() + 25) end
    end})
table.insert(state.connections, player.Backpack.ChildAdded:Connect(observeEventTool))
if player.Character then
    state.charToolConnection = player.Character.ChildAdded:Connect(observeEventTool)
end

local beam, fromAttach, toAttach
local function clearBeam()
    if beam then beam:Destroy(); beam = nil end
    if fromAttach then fromAttach:Destroy(); fromAttach = nil end
    if toAttach then toAttach:Destroy(); toAttach = nil end
end
table.insert(state.connections, player.CharacterAdded:Connect(function()
    state.target = nil
    state.targetKind = nil
    stopMotion()
    clearBeam()
    if state.charToolConnection then state.charToolConnection:Disconnect() end
    if player.Character then
        state.charToolConnection = player.Character.ChildAdded:Connect(observeEventTool)
    end
    task.spawn(function()
        local character = player.Character
        local hum = character and character:WaitForChild("Humanoid", 12)
        if hum and state.running and state.autoHaki then
            task.wait(1.3)
            if state.running and state.autoHaki and player.Character == character
                and hum.Health > 0 and not character:FindFirstChild("HasBuso")
                and not character:FindFirstChild("_BusoLayer1", true) then
                pcall(function() RS.Remotes.CommF_:InvokeServer("Buso") end)
            end
        end
    end)
end))
task.spawn(function()
    while state.running do
        if state.autoHaki and state.farm then
            local character = player.Character
            local hum = character and character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and not character:FindFirstChild("HasBuso")
                and not character:FindFirstChild("_BusoLayer1", true) then
                pcall(function() RS.Remotes.CommF_:InvokeServer("Buso") end)
            end
        end
        task.wait(3)
    end
end)
task.spawn(function()
    while state.running do
        local at = workspace:GetAttribute("ChristmasPresentsAt")
        local now = workspace:GetServerTimeNow()
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local goal = root and hum and presentGoal(root, hum)
        if state.eventMode then
            if now > (state.eventAt or now) + 25 then finishPresentEvent() end
        elseif state.autoPresent and typeof(at)=="number" and goal and hum.Health>0 then
            local seconds = at - now
            local travelSeconds = (root.Position-goal.Position).Magnitude / math.max(state.speed,80)
            if seconds <= travelSeconds + 90 and seconds > -15 then
                startPresentEvent(at)
            end
        end
        local remaining = typeof(at)=="number" and math.max(0, math.floor(at-now)) or nil
        pcall(function()
            eventStatus:SetDesc((state.eventMode and "Waiting on Candy Cane Island" or
                "Auto return: " .. (state.autoPresent and "ON" or "OFF")) ..
                "\nNext drop: " .. (remaining and
                    string.format("%02d:%02d", remaining//60, remaining%60) or "unknown") ..
                "\nEvent gifts logged: " .. progress.presents)
        end)
        task.wait(1)
    end
end)
task.spawn(function()
    while state.running do
        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local rows = {}
        local hue = (os.clock() / 3) % 1
        local rainbow = Color3.fromHSV(hue, 0.9, 1)
        for box, v in pairs(state.visuals) do
            if active(box) and v.core.Parent then
                local distance = root and math.floor((root.Position-v.core.Position).Magnitude) or 0
                local target = box == state.target
                local hits = box:GetAttribute(config.ATTRIBUTES.Hits) or 0
                v.text.Text = (target and "▶ TARGET" or "🎁 GIFT") .. "\n" .. distance .. " studs  •  " .. hits .. "/3 hits"
                v.text.TextColor3 = target and Color3.fromRGB(255, 215, 102) or Color3.fromRGB(105, 234, 249)
                v.stroke.Color = rainbow
                v.bill.Enabled = state.esp
                table.insert(rows, {box=box, v=v, d=distance})
            else onBoxEnd(box) end
        end
        for _, mob in ipairs(CollectionService:GetTagged(config.MOB_TAG)) do
            if mobAlive(mob) then addMobVisual(mob) end
        end
        local mobCount = 0
        for mob, v in pairs(state.mobVisuals) do
            if mobAlive(mob) and v.root.Parent then
                mobCount += 1
                local d = root and math.floor((root.Position-v.root.Position).Magnitude) or 0
                local hp = mob:FindFirstChildOfClass("Humanoid")
                v.text.Text = "⚔ " .. mob.Name .. "\n" .. d .. " studs  •  " ..
                    (hp and math.floor(100*hp.Health/math.max(hp.MaxHealth,1)) or 0) .. "% HP"
                v.stroke.Color = rainbow
                v.bill.Enabled = state.esp
                if state.esp then
                    if not v.highlight then
                        v.highlight = Instance.new("Highlight")
                        v.highlight.Adornee = mob
                        v.highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        v.highlight.FillTransparency = 0.78
                        v.highlight.Parent = overlay
                    end
                    v.highlight.FillColor = Color3.fromRGB(255, 131, 80)
                    v.highlight.OutlineColor = rainbow
                elseif v.highlight then v.highlight:Destroy(); v.highlight=nil end
            else removeMobVisual(mob) end
        end
        table.sort(rows, function(a,b) return a.d<b.d end)
        for i,row in ipairs(rows) do
            local v=row.v
            if state.esp and (i <= 28 or row.box == state.target) then
                if not v.highlight then
                    v.highlight=Instance.new("Highlight")
                    v.highlight.Adornee=row.box
                    v.highlight.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
                    v.highlight.FillTransparency=0.78
                    v.highlight.Parent=overlay
                end
                v.highlight.FillColor = row.box == state.target and Color3.fromRGB(255,194,74) or Color3.fromRGB(56,221,238)
                v.highlight.OutlineColor=rainbow
            elseif v.highlight then v.highlight:Destroy(); v.highlight=nil end
        end
        local target=state.target
        local core=target and (state.targetKind=="mob" and target:FindFirstChild("HumanoidRootPart") or coreOf(target))
        if state.esp and root and core then
            if not beam or fromAttach.Parent~=root or toAttach.Parent~=core then
                clearBeam()
                fromAttach=Instance.new("Attachment");fromAttach.Name="AxiomGiftBeamStart";fromAttach.Parent=root
                toAttach=Instance.new("Attachment");toAttach.Name="AxiomGiftBeamEnd";toAttach.Parent=core
                beam=Instance.new("Beam");beam.Attachment0=fromAttach;beam.Attachment1=toAttach
                beam.Width0=0.18;beam.Width1=0.08
                beam.FaceCamera=true;beam.Transparency=NumberSequence.new(0.22)
                beam.Parent=overlay
            end
            beam.Color=ColorSequence.new(rainbow,Color3.fromRGB(255,220,100))
        else clearBeam() end
        local nearest=rows[1]
        local text = "Gifts: "..#rows.."  •  Mobs: "..mobCount.."  •  Collected: "..progress.total..
          "  •  Mob kills: "..state.stats.mobs..
          "\nTarget: "..(target and (state.targetKind=="mob" and "gift mob" or "gift box") or state.pending and "reading reward" or "searching")..
          "  •  Travel: "..(state.motion and state.motion.mode or "idle")
        pcall(function() farmStatus:SetDesc(text) end)
        pcall(function() espStatus:SetDesc("Nearest: "..(nearest and nearest.d.." studs" or "none")..
          "\nOutlined: "..math.min(#rows,28).."  •  Marked: "..#rows) end)
        task.wait(0.25)
    end
    clearBeam()
end)
task.spawn(function()
    while state.running do
        if state.eventMode then
            local char=player.Character
            local root=char and char:FindFirstChild("HumanoidRootPart")
            local hum=char and char:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health>0 then
                local goal=presentGoal(root,hum)
                if goal and (not state.motion or state.motion.kind~="present") then
                    beginTravel(nil,root,hum,"present",goal)
                elseif state.motion and state.motion.mode=="travel"
                    and os.clock()-state.motion.started>state.motion.timeout then
                    stopMotion()
                end
            end
        elseif state.farm and not state.pending then
            local char=player.Character
            local root=char and char:FindFirstChild("HumanoidRootPart")
            local hum=char and char:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health>0 then
                if state.targetKind=="mob" and state.lastHealth and hum.Health < state.lastHealth then
                    state.mobDistance = math.min(50, state.mobDistance + 7)
                    stopMotion()
                end
                state.lastHealth = hum.Health
                local box=state.target
                local kind=state.targetKind
                local mob=state.killMobs and closestMob(root) or nil
                if mob and (kind~="mob" or box~=mob) then
                    box=mob
                    kind="mob"
                    state.target=mob
                    state.targetKind=kind
                    state.lastHits=-1
                    state.lastProgress=os.clock()
                    state.lastMobHealth=math.huge
                    stopMotion()
                end
                if not validTarget(box,kind) or (state.failed[box] and state.failed[box]>os.clock()) then
                    if kind=="mob" and box and not mobAlive(box)
                        and state.attackedMob == box and not state.completed[box] then
                        state.completed[box] = true
                        state.stats.mobs += 1
                    end
                    box=closest(root)
                    kind=box and "box" or nil
                    state.target=box
                    state.targetKind=kind
                    state.lastHits=-1
                    state.lastProgress=os.clock()
                    stopMotion()
                end
                if box then
                    if not state.motion then
                        beginTravel(box,root,hum,kind)
                    else
                        local m=state.motion
                        if m.box~=box or m.root~=root then
                            stopMotion()
                        elseif m.mode=="travel" then
                            if os.clock()-m.started>m.timeout then skip() end
                        elseif m.mode=="hold" then
                            if kind=="mob" then
                                local mobRoot = box:FindFirstChild("HumanoidRootPart")
                                if mobRoot and (mobRoot.Position-root.Position).Magnitude < state.mobDistance-6
                                    and os.clock()-state.lastReposition>1.2 then
                                    state.lastReposition = os.clock()
                                    stopMotion()
                                else
                                    attackMob(box,root,hum)
                                end
                            else attackBox(box,root,hum) end
                        end
                    end
                end
            else stopMotion() end
        end
        task.wait(0.18)
    end
end)
-- Enable after all controls and cleanup handlers are ready.
autoToggle:Set(true)

