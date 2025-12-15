-- [[ CONFIGURAÇÕES GLOBAIS ]] --
_G.AutoRedBoost = true    -- Pega boosts RGB (Vermelho, Azul, Branco)
_G.AutoMarket = true      -- Compra tudo da loja "Flea Market"
_G.MarketCheckTime = 30   -- Tenta comprar a cada 30 segundos

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

-- ==============================================================================
-- MÓDULO 1: AUTO FLEA MARKET (MERCADO)
-- ==============================================================================
task.spawn(function()
    print("--- Auto Market Iniciado ---")
    local ServerFunction = ReplicatedStorage:WaitForChild("Events", 10) and ReplicatedStorage.Events:WaitForChild("Server_Function", 10)
    
    while true do
        if _G.AutoMarket and ServerFunction then
            for i = 1, 10 do
                task.spawn(function()
                    pcall(function()
                        local args = {
                            [1] = "ShopPurchaseRequest",
                            [2] = "FleaMarket",
                            [3] = i
                        }
                        ServerFunction:InvokeServer(unpack(args))
                    end)
                end)
                task.wait(0.1)
            end
        end
        task.wait(_G.MarketCheckTime)
    end
end)

-- ==============================================================================
-- MÓDULO 2: AUTO BOOST RGB (Red, Blue, White)
-- ==============================================================================
task.spawn(function()
    print("--- Auto Boost (RGB) Iniciado ---")
    local ServerEvent = ReplicatedStorage:WaitForChild("Events", 10) and ReplicatedStorage.Events:WaitForChild("Server_Event", 10)
    
    local BoostersToCollect = {
        "Red Field Booster",
        "Blue Field Booster",
        "White Field Booster"
    }

    while true do
        if _G.AutoRedBoost and ServerEvent then
            pcall(function()
                for _, boosterName in pairs(BoostersToCollect) do
                    local BoosterPart = Workspace.Toys.Boosters:FindFirstChild(boosterName)
                    if BoosterPart then
                        local args = {[1] = "UseFieldBooster", [2] = BoosterPart}
                        ServerEvent:FireServer(unpack(args))
                    end
                    task.wait(1)
                end
            end)
        end
        task.wait(60)
    end
end)

-- ==============================================================================
-- MÓDULO 3: FARM (Ant Sim 2 Gemini - Teleport Modificado)
-- ==============================================================================
local v0 = Players
local v1 = Workspace
local v2 = RunService
local v3 = ReplicatedStorage
local v4 = TweenService
local v5 = CoreGui
local v6 = v0.LocalPlayer
local v7 = false
local v8 = nil
local v9 = "0 (Dandelion)"
local v10 = "1"
local v11 = 3.5
local v12 = 4 + 4
local v13 = 123 - (17 + 104)
local v14 = nil
local v15 = v3:WaitForChild("Events"):WaitForChild("Server_Event")
local v16 = v3:WaitForChild("Events"):WaitForChild("Server_Function")

local v17 = {
    ["0 (Dandelion)"] = {Center = Vector3.new(-(108.8 - 42), 3.2 + 1, -(90.80000000000001 + 45)), SizeX = 31 - 16, SizeZ = 25 - 10},
    ["0 (Mushroom)"] = {Center = Vector3.new(3.299999999999997 + 35, 1640.2 - (1373 + 263), 48.5), SizeX = 1015 - (451 + 549), SizeZ = 15},
    ["0 (Clover)"] = {Center = Vector3.new(-(85.39999999999998 + 183), 19.3, -(103.5 - 36)), SizeX = 25 - 10, SizeZ = 1399 - (746 + 638)},
    ["0 (Sunflower)"] = {Center = Vector3.new(-(37.7 + 61), 5.2 - 1, 121.1), SizeX = 17, SizeZ = 358 - (218 + 123)},
    ["0 (Blueflower)"] = {Center = Vector3.new(-293.2, 1585.2 - (1535 + 46), 230.7 + 1), SizeX = 8 + 7, SizeZ = 1448 - (797 + 636)},
    ["5 (Daisy)"] = {Center = Vector3.new(9.399999999999999 + 53, 588.2 - (306 + 254), 2044.5 - 1623), SizeX = 2 + 18, SizeZ = 39 - 19},
    ["5 (Bamboo)"] = {Center = Vector3.new(-(1637 - (899 + 568)), 92.9, 515.1 + 57), SizeX = 14 + 6, SizeZ = 48 - 28},
    ["5 (Poppy)"] = {Center = Vector3.new(-(847.6 - (268 + 335)), 382.9 - (60 + 230), 912.6 - (426 + 146)), SizeX = 12 + 8, SizeZ = 3 + 17},
    ["10 (Pumpkin)"] = {Center = Vector3.new(306.9 + 25, 1619.1 - (282 + 1174), 1426.5 - (569 + 242)), SizeX = 72 - 47, SizeZ = 2 + 23},
    ["10 (Cactus)"] = {Center = Vector3.new(1346.5 - (706 + 318), 1414.1 - (721 + 530), 2137.8 - (945 + 326)), SizeX = 41 - 16, SizeZ = 62 - 37},
    ["15-1 (Cedar)"] = {Center = Vector3.new(417.4 + 51, 946.7 - (271 + 429), 531.7 + 46), SizeX = 27 + 3, SizeZ = 1530 - (1408 + 92)},
    ["15-1 (Rose)"] = {Center = Vector3.new(254.9, 137.7 + 109, 2114.5 - (461 + 625)), SizeX = 1318 - (993 + 295), SizeZ = 30},
    ["15-2 (Walnut)"] = {Center = Vector3.new(-310, 236.8 - 108, 2446.3 - (340 + 1571)), SizeX = 2 + 28, SizeZ = 12 + 18},
    ["15-2 (Pineapple)"] = {Center = Vector3.new(-474.1, 1344.1 - (418 + 753), 2619 - (1733 + 39)), SizeX = 12 + 18, SizeZ = 4 + 26},
    ["15-2 (Willow)"] = {Center = Vector3.new(-(1900.8 - (125 + 909)), 57 + 137, 323.79999999999995 + 952), SizeX = 559 - (406 + 123), SizeZ = 1799 - (1749 + 20)},
    ["25 (Maple)"] = {Center = Vector3.new(-(35.5 + 112), 1686.7 - (1249 + 73), 369.5999999999999 + 664), SizeX = 276 - (46 + 190), SizeZ = 1185 - (466 + 679)}
}

local function v18(v126)
    local v127 = 0 - 0
    local v128
    while true do
        if (v127 == (0 - 0)) then
            local v204 = 1900 - (106 + 1794)
            while true do
                if (v204 == (726 - (228 + 498))) then
                    v128 = tonumber(v126:match("^%d+"))
                    return v128 or (317 + 682)
                end
            end
        end
    end
end

local function v19(v129, v130)
    local v131 = 0 + 0
    local v132
    local v133
    local v134
    while true do
        if (v131 == (1 + 0)) then
            v134 = nil
            while true do
                if (v132 == (0 - 0)) then
                    v133, v134 = v18(v129), v18(v130)
                    if (v133 ~= v134) then
                        return v133 < v134
                    else
                        return v129 < v130
                    end
                    break
                end
            end
            break
        end
        if ((0 - 0) == v131) then
            v132 = 114 - (4 + 110)
            v133 = nil
            v131 = 585 - (57 + 527)
        end
    end
end

local v20 = {}
for v135, v136 in pairs(v17) do
    table.insert(v20, v135)
end
table.sort(v20, v19)

if v5:FindFirstChild("AntSim2Gemini") then
    v5.AntSim2Gemini:Destroy()
end

local v21 = Instance.new("ScreenGui")
v21.Name = "AntSim2Gemini"
v21.Parent = v5
v21.ResetOnSpawn = false

local v25 = Instance.new("Frame")
v25.Parent = v21
v25.BackgroundColor3 = Color3.fromRGB(17 + 3, 1447 - (41 + 1386), 82 - 62)
v25.BorderSizePixel = 103 - (17 + 86)
v25.Position = UDim2.new(0.5 + 0, -(334 - 184), 0.5 - 0, -(374 - 224))
v25.Size = UDim2.new(0 + 0, 466 - (122 + 44), 0 - 0, 1393 - 973)
v25.Active = true
v25.Draggable = true
v25.ClipsDescendants = false

local v34 = Instance.new("Frame")
v34.Parent = v25
v34.BackgroundColor3 = Color3.fromRGB(21 + 4, 4 + 21, 50 - 25)
v34.BorderSizePixel = 65 - (30 + 35)
v34.Size = UDim2.new(1 + 0, 0, 1257 - (1043 + 214), 113 - 83)

local v39 = Instance.new("TextLabel")
v39.Parent = v34
v39.Text = "Ant sim2 By Gemini"
v39.TextColor3 = Color3.fromRGB(1467 - (323 + 889), 255, 413 - (91 + 67))
v39.Font = Enum.Font.GothamBold
v39.TextSize = 37 - 23
v39.BackgroundTransparency = 1
v39.Size = UDim2.new(1, -(640 - (361 + 219)), 1, 320 - (53 + 267))
v39.Position = UDim2.new(0 + 0, 10, 413 - (15 + 398), 982 - (18 + 964))
v39.TextXAlignment = Enum.TextXAlignment.Left

local v51 = Instance.new("TextButton")
v51.Parent = v34
v51.Text = "-"
v51.TextColor3 = Color3.fromRGB(133 + 122, 959 - 704, 148 + 107)
v51.BackgroundColor3 = Color3.fromRGB(89 - 49, 26 + 14, 890 - (20 + 830))
v51.BorderSizePixel = 0 + 0
v51.Size = UDim2.new(126 - (116 + 10), 25, 32 - (19 + 13), 25)
v51.Position = UDim2.new(1 + 0, -(793 - (542 + 196)), 0 - 0, 5.5 - 3)

local v59 = Instance.new("UICorner")
v59.CornerRadius = UDim.new(0, 2 + 2)
v59.Parent = v51

local v62 = Instance.new("TextButton")
v62.Parent = v34
v62.Text = "x"
v62.TextColor3 = Color3.fromRGB(75 + 180, 255, 528 - 273)
v62.BackgroundColor3 = Color3.fromRGB(2012 - (1293 + 519), 50, 26 + 24)
v62.BorderSizePixel = 0 + 0
v62.Size = UDim2.new(0 - 0, 64 - 39, 0, 25)
v62.Position = UDim2.new(1552 - (1126 + 425), -(432.5 - (118 + 287)), 0 - 0, 1123.5 - (118 + 1003))

local v70 = Instance.new("UICorner")
v70.CornerRadius = UDim.new(0 - 0, 1 + 3)
v70.Parent = v62

local v73 = Instance.new("Frame")
v73.Parent = v25
v73.BackgroundTransparency = 1
v73.Position = UDim2.new(377 - (142 + 235), 45 - 35, 0 + 0, 1017 - (553 + 424))
v73.Size = UDim2.new(1 - 0, -(13 + 7), 1 + 0, -(1908 - (673 + 1185)))

local v78 = Instance.new("UIListLayout")
v78.Parent = v73
v78.Padding = UDim.new(0 + 0, 25 - 17)
v78.SortOrder = Enum.SortOrder.LayoutOrder

local v83 = Instance.new("TextLabel")
v83.Parent = v73
v83.Text = "Status: Idle"
v83.TextColor3 = Color3.fromRGB(27 + 19, 146 + 58, 49 + 64)
v83.Font = Enum.Font.Gotham
v83.TextSize = 7 + 5
v83.BackgroundTransparency = 1 + 0
v83.Size = UDim2.new(1 - 0, 0, 0 - 0, 1900 - (446 + 1434))
v83.TextXAlignment = Enum.TextXAlignment.Left
v83.LayoutOrder = 1284 - (1040 + 243)

local v94 = Instance.new("TextLabel")
v94.Parent = v73
v94.Text = "Pollen: 0 / 0"
v94.TextColor3 = Color3.fromRGB(552 - 297, 557 - 357, 0 - 0)
v94.Font = Enum.Font.GothamBold
v94.TextSize = 4 + 8
v94.BackgroundTransparency = 1932 - (609 + 1322)
v94.Size = UDim2.new(4 - 3, 0, 753 - (239 + 514), 8 + 12)
v94.TextXAlignment = Enum.TextXAlignment.Left
v94.LayoutOrder = 1331 - (797 + 532)

local function v104(v137, v138, v139, v140, v141, v142)
    local v143 = 0 + 0
    local v144; local v145; local v146; local v147; local v148; local v149; local v150; local v151; local v152
    while true do
        if (v143 == 1) then
            v145.Parent = v144
            v145.Text = v137 .. ": " .. v140
            v145.TextColor3 = Color3.fromRGB(68 + 132, 470 - 270, 1402 - (373 + 829))
            v145.Font = Enum.Font.Gotham
            v145.TextSize = 43 - 31
            v145.Size = UDim2.new(732 - (476 + 255), 0 + 0, 0 - 0, 20)
            v143 = 1132 - (369 + 761)
        end
        if (v143 == (0 + 0)) then
            v144 = Instance.new("Frame")
            v144.Parent = v73
            v144.BackgroundTransparency = 1 - 0
            v144.Size = UDim2.new(1 - 0, 0 - 0, 238 - (64 + 174), 6 + 34)
            v144.LayoutOrder = v142
            v145 = Instance.new("TextLabel")
            v143 = 1 + 0
        end
        if (v143 == (437 - (153 + 280))) then
            v148.BackgroundColor3 = Color3.fromRGB(0, 251 - 81, 591 - (144 + 192))
            v148.Size = UDim2.new((v140 - v138) / (v139 - v138), 216 - (42 + 174), 1 + 0, 0 + 0)
            v149 = Instance.new("UICorner")
            v149.CornerRadius = UDim.new(1 + 0, 0 + 0)
            v149.Parent = v148
            v150 = Instance.new("TextButton")
            v143 = 1509 - (363 + 1141)
        end
        if (v143 == (1582 - (1183 + 397))) then
            v145.BackgroundTransparency = 1 + 0
            v145.TextXAlignment = Enum.TextXAlignment.Left
            v146 = Instance.new("Frame")
            v146.Parent = v144
            v146.BackgroundColor3 = Color3.fromRGB(91 - 61, 22 + 8, 23 + 7)
            v146.Size = UDim2.new(668 - (89 + 578), 0, 0 + 0, 20 - 10)
            v143 = 3
        end
        if ((1055 - (572 + 477)) == v143) then
            v150.MouseButton1Down:Connect(function() v152 = true end)
            game:GetService("UserInputService").InputEnded:Connect(function(v264)
                if (v264.UserInputType == Enum.UserInputType.MouseButton1) then v152 = false end
            end)
            game:GetService("RunService").RenderStepped:Connect(function()
                if v152 then
                    local v287 = 0; local v288; local v289; local v290
                    while true do
                        if (v287 == (1975 - (1913 + 62))) then v288 = 0 + 0; v289 = nil; v287 = 2 - 1 end
                        if (v287 == (1934 - (565 + 1368))) then
                            v290 = nil
                            while true do
                                if (v288 == 1) then
                                    local v342 = 0 + 0
                                    while true do
                                        if (v342 == (86 - (84 + 2))) then
                                            v290 = v138 + ((v139 - v138) * v289)
                                            v290 = math.floor(v290 * (37 - 27)) / (1671 - (1477 + 184))
                                            v342 = 1 + 0
                                        end
                                        if (v342 == 1) then v288 = 844 - (497 + 345); break end
                                    end
                                end
                                if (v288 == 0) then
                                    local v343 = 0 - 0
                                    while true do
                                        if (v343 == (0 + 0)) then
                                            v289 = math.clamp((v151.X - v146.AbsolutePosition.X) / v146.AbsoluteSize.X, 0 + 0, 857 - (564 + 292))
                                            v148.Size = UDim2.new(v289, 0 + 0, 1 - 0, 0)
                                            v343 = 2 - 1
                                        end
                                        if ((3 - 2) == v343) then v288 = 1; break end
                                    end
                                end
                                if (v288 == (2 + 0)) then
                                    v145.Text = v137 .. ": " .. v290
                                    v141(v290)
                                    break
                                end
                            end
                            break
                        end
                    end
                end
            end)
            break
        end
        if (v143 == 5) then
            v150.Parent = v146
            v150.BackgroundTransparency = 305 - (244 + 60)
            v150.Size = UDim2.new(1 + 0, 0 + 0, 490 - (457 + 32), 476 - (41 + 435))
            v150.Text = ""
            v151 = v6:GetMouse()
            v152 = false
            v143 = 1007 - (938 + 63)
        end
        if (v143 == (3 + 0)) then
            v146.Position = UDim2.new(0 + 0, 0, 0, 1150 - (936 + 189))
            v147 = Instance.new("UICorner")
            v147.CornerRadius = UDim.new(1 + 0, 1613 - (1565 + 48))
            v147.Parent = v146
            v148 = Instance.new("Frame")
            v148.Parent = v146
            v143 = 3 + 1
        end
    end
end

local function v105(v153, v154, v155, v156, v157)
    local v158 = 1138 - (782 + 356)
    local v159; local v160; local v161; local v162; local v163
    while true do
        if (v158 == (1 + 1)) then
            v160.BackgroundColor3 = Color3.fromRGB(307 - (176 + 91), 104 - 64, 1840 - (884 + 916))
            v160.Text = v153 .. ": " .. v155
            v160.TextColor3 = Color3.fromRGB(375 - 120, 148 + 107, 255)
            v160.Font = Enum.Font.Gotham
            v158 = 1095 - (975 + 117)
        end
        if (v158 == (1890 - (1569 + 320))) then
            v159.LayoutOrder = v157
            v159.ZIndex = 1880 - (157 + 1718)
            v160 = Instance.new("TextButton")
            v160.Parent = v159
            v158 = 2
        end
        if (v158 == (4 + 0)) then
            v161.Parent = v160
            v162 = Instance.new("ScrollingFrame")
            v162.Parent = v160
            v162.Visible = false
            v158 = 5
        end
        if ((17 - 12) == v158) then
            v162.BackgroundColor3 = Color3.fromRGB(119 - 84, 91 - 56, 1053 - (697 + 321))
            v162.BorderSizePixel = 0 - 0
            v162.Position = UDim2.new(0 - 0, 0 - 0, 1 + 0, 3 - 1)
            v162.Size = UDim2.new(1 - 0, 0 + 0, 0 - 0, 1377 - (322 + 905))
            v158 = 905 - (503 + 396)
        end
        if (v158 == (611 - (602 + 9))) then
            v159 = Instance.new("Frame")
            v159.Parent = v73
            v159.BackgroundTransparency = 1190 - (449 + 740)
            v159.Size = UDim2.new(1 - 0, 872 - (826 + 46), 947 - (245 + 702), 94 - 64)
            v158 = 1 + 0
        end
        if (v158 == (1 + 2)) then
            v160.TextSize = 1910 - (260 + 1638)
            v160.Size = UDim2.new(441 - (382 + 58), 0 - 0, 3 - 2, 0 + 0)
            v161 = Instance.new("UICorner")
            v161.CornerRadius = UDim.new(0 - 0, 8 - 2)
            v158 = 11 - 7
        end
        if ((16 - 9) == v158) then
            v163.Parent = v162
            for v265, v266 in ipairs(v154) do
                local v267 = 1205 - (902 + 303)
                local v268
                while true do
                    if (v267 == (8 - 4)) then
                        v268.ZIndex = 1146 - (832 + 303)
                        v268.MouseButton1Click:Connect(function()
                            local v320 = 946 - (88 + 858)
                            while true do
                                if (v320 == 1) then v162.Visible = false; break end
                                if ((0 - 0) == v320) then
                                    v156(v266)
                                    v160.Text = v153 .. ": " .. v266
                                    v320 = 1 + 0
                                end
                            end
                        end)
                        break
                    end
                    if (v267 == (1 + 1)) then
                        v268.TextColor3 = Color3.fromRGB(9 + 191, 1890 - (1121 + 569), 414 - (22 + 192))
                        v268.Font = Enum.Font.Gotham
                        v267 = 3 - 0
                    end
                    if (v267 == (0 - 0)) then
                        v268 = Instance.new("TextButton")
                        v268.Parent = v162
                        v267 = 3 - 2
                    end
                    if (v267 == (684 - (483 + 200))) then
                        v268.Text = v266
                        v268.BackgroundColor3 = Color3.fromRGB(1498 - (1404 + 59), 95 - 60, 68 - 33)
                        v267 = 2 - 0
                    end
                    if (v267 == (768 - (468 + 297))) then
                        v268.TextSize = 1492 - (641 + 839)
                        v268.Size = UDim2.new(563 - (334 + 228), 0 - 0, 0 - 0, 25)
                        v267 = 8 - 4
                    end
                end
            end
            v160.MouseButton1Click:Connect(function() v162.Visible = not v162.Visible end)
            break
        end
        if (v158 == (10 - 4)) then
            v162.ZIndex = 3 + 7
            v162.CanvasSize = UDim2.new(236 - (141 + 95), 0 + 0, 0 + 0, #v154 * 25)
            v162.ScrollBarThickness = 9 - 5
            v163 = Instance.new("UIListLayout")
            v158 = 815 - (329 + 479)
        end
    end
end

v104("Tween Speed", 2 - 1, 2 + 3, v11, function(v164) v11 = v164 end, 8 - 5)
v104("Field Scale", 1 + 0, 2.5 + 0, v13, function(v165) v13 = v165 end, 4)
v104("Line Density", 2 - 0, 5 + 3, v12, function(v166) v12 = v166 end, 5)
v105("Field", v20, v9, function(v167) v9 = v167 end, 1483 - (29 + 1448))
v105("Hive", {"1", "2", "3", "4", "5"}, v10, function(v168) v10 = v168 end, 772 - (574 + 191))

local v106 = Instance.new("TextButton")
v106.Parent = v73
v106.Text = "START FARMING"
v106.BackgroundColor3 = Color3.fromRGB(38 + 8, 510 - 306, 58 + 55)
v106.TextColor3 = Color3.fromRGB(1800 - (320 + 1225), 255, 1104 - (254 + 595))
v106.Font = Enum.Font.GothamBold
v106.TextSize = 140 - (55 + 71)
v106.Size = UDim2.new(1 + 0, 1464 - (157 + 1307), 0 - 0, 1825 - (573 + 1217))
v106.LayoutOrder = 22 - 14

local v115 = Instance.new("UICorner")
v115.CornerRadius = UDim.new(0 + 0, 10 - 4)
v115.Parent = v106

local v118 = false
local v119 = v25.Size

v51.MouseButton1Click:Connect(function()
    local v169 = 0 - 0
    local v170
    while true do
        if (v169 == (0 + 0)) then
            v170 = 939 - (714 + 225)
            while true do
                if (v170 == (1026 - (834 + 192))) then
                    v118 = not v118
                    if v118 then
                        local v321 = 0 - 0
                        while true do
                            if (v321 == (0 + 0)) then
                                v73.Visible = false
                                v25:TweenSize(UDim2.new(0, 7 + 293, 0 - 0, 4 + 26), "Out", "Quad", 0.3 - 0, true)
                                v321 = 807 - (118 + 688)
                            end
                            if (v321 == (49 - (25 + 23))) then v51.Text = "+"; break end
                        end
                    else
                        local v322 = 0 - 0
                        local v323
                        while true do
                            if (v322 == (1886 - (927 + 959))) then
                                v323 = 362 - (112 + 250)
                                while true do
                                    if (v323 == (3 - 2)) then v73.Visible = true; v51.Text = "-"; break end
                                    if ((0 - 0) == v323) then
                                        v25:TweenSize(v119, "Out", "Quad", 0.3 + 0, true)
                                        task.wait(732.3 - (16 + 716))
                                        v323 = 1
                                    end
                                end
                                break
                            end
                        end
                    end
                    break
                end
            end
            break
        end
    end
end)

v62.MouseButton1Click:Connect(function()
    local v171 = 0
    while true do
        if (v171 == (1 - 0)) then v21:Destroy(); break end
        if (v171 == (0 + 0)) then
            v7 = false
            if v8 then task.cancel(v8) end
            v171 = 98 - (11 + 86)
        end
    end
end)

local function v120(v172)
    local v173 = 0 - 0
    local v174
    local v175
    while true do
        if (v173 == (1 + 0)) then
            local v259 = 285 - (175 + 110)
            while true do
                if (v259 == (0 - 0)) then
                    v174 = 1
                    if v172:match("k") then v174 = 4932 - 3932
                    elseif v172:match("m") then v174 = 1000000
                    elseif v172:match("b") then v174 = 1000001796 - (503 + 1293)
                    end
                    v259 = 2 - 1
                end
                if ((694 - (627 + 66)) == v259) then v173 = 2 + 0; break end
            end
        end
        if (v173 == (1063 - (810 + 251))) then
            local v260 = 0 + 0
            while true do
                if (0 == v260) then
                    v175 = tonumber(v172:match("[%d%.]+")) or (0 + 0)
                    return v175 * v174
                end
            end
        end
        if (v173 == (1906 - (1665 + 241))) then
            if not v172 then return 0 + 0 end
            v172 = v172:lower():gsub(",", "")
            v173 = 534 - (43 + 490)
        end
    end
end

local function v121()
    local v176 = 733 - (711 + 22)
    local v177
    while true do
        if (v176 == 1) then
            if (v177:FindFirstChild("selfView") and v177.selfView:FindFirstChild("Metters")) then
                for v291, v292 in ipairs(v177.selfView.Metters:GetDescendants()) do
                    if (v292:IsA("TextLabel") and v292.Text:find("/")) then return v292 end
                end
            end
            for v270, v271 in ipairs(v177:GetDescendants()) do
                if (v271:IsA("TextLabel") and v271.Visible) then
                    local v293 = 0 + 0
                    local v294
                    while true do
                        if (v293 == 0) then
                            v294 = v271.Text
                            if (v294:find("/") and (#v294 < (116 - 86)) and v294:match("[%d]+.*%/.*[%d]+")) then return v271 end
                            break
                        end
                    end
                end
            end
            v176 = 861 - (240 + 619)
        end
        if (v176 == (0 + 0)) then
            local v261 = 0 - 0
            while true do
                if (v261 == (1099 - (35 + 1064))) then
                    v177 = v6:FindFirstChild("PlayerGui")
                    if not v177 then return nil end
                    v261 = 1 + 0
                end
                if (v261 == 1) then v176 = 1745 - (1344 + 400); break end
            end
        end
        if (v176 == (4 - 2)) then return nil end
    end
end

local function v122()
    local v178 = 405 - (255 + 150)
    local v179
    while true do
        if (v178 == (0 + 0)) then
            v179 = 0 + 0
            while true do
                local v272 = 0 - 0
                while true do
                    if (v272 == (0 - 0)) then
                        if (v179 == 1) then return 1739 - (404 + 1335), 2970621 + 7029379, "Scanning..." end
                        if ((406 - (183 + 223)) == v179) then
                            if (not v14 or not v14.Parent) then v14 = v121() end
                            if v14 then
                                local v336 = 0 - 0
                                local v337
                                while true do
                                    if (v336 == (0 + 0)) then
                                        v337 = v14.Text:split("/")
                                        if (#v337 >= (1 + 1)) then return v120(v337[3 - 2]), v120(v337[1 + 1]), v14.Text end
                                        break
                                    end
                                end
                            end
                            v179 = 338 - (10 + 327)
                        end
                        break
                    end
                end
            end
            break
        end
    end
end

v2.RenderStepped:Connect(function()
    local v180 = 0 + 0
    local v181
    local v182
    local v183
    while true do
        if (v180 == (338 - (118 + 220))) then v181 = 0 + 0; v182 = nil; v180 = 450 - (108 + 341) end
        if (v180 == (1 + 0)) then
            v183 = nil
            while true do
                if (v181 == (0 - 0)) then
                    v182, v182, v183 = v122()
                    v94.Text = "Pollen: " .. v183
                    break
                end
            end
            break
        end
    end
end

local function v123()
    if v1.Anthills:FindFirstChild(v10) then
        pcall(function() v16:InvokeServer("ActionCall", "Anthill", v1.Anthills[v10].Platform) end)
    end
end

local function v124(v184, v185)
    local v186 = 0 + 0
    local v187; local v188; local v189; local v190; local v191; local v192
    while true do
        if (v186 == (1287 - (1035 + 248))) then v192:Play(); v192.Completed:Wait(); break end
        if ((1496 - (711 + 782)) == v186) then
            v191 = TweenInfo.new(v188 / (v189 * v190), Enum.EasingStyle.Linear)
            v192 = v4:Create(v187.PrimaryPart, v191, {CFrame = CFrame.new(v184)})
            v186 = 7 - 3
        end
        if (v186 == (470 - (270 + 199))) then
            v188 = (v187.PrimaryPart.Position - v184).Magnitude
            v189 = 40
            v186 = 1 + 1
        end
        if ((687 - (314 + 371)) == v186) then
            v190 = v185
            if (v185 > (1822 - (580 + 1239))) then v190 = v185 * (2.5 - 1) end
            v186 = 3
        end
        if (v186 == (0 + 0)) then
            v187 = v6.Character
            if (not v187 or not v187.PrimaryPart) then return end
            v186 = 1 + 0
        end
    end
end

function startFarm()
    local v193 = v6.Character
    local v194 = v193 and v193:FindFirstChild("Humanoid")
    v8 = task.spawn(function()
        local v197 = 0 + 0
        local v198
        local v199
        while true do
            if (v197 == (0 - 0)) then v198 = v17[v9]; v83.Text = "Status: Teleporting to Field"; v197 = 2 - 1 end
            if (v197 == (2 + 1)) then
                while v7 do
                    local v277, v278, v279 = v122()
                    if ((v277 >= v278) and (v278 > (1167 - (645 + 522)))) then
                        v83.Text = "Status: Converting"
                        local v314 = v1.Anthills[v10].Platform.Position + Vector3.new(1790 - (1010 + 780), 5 + 0, 0 - 0)
                        
                        -- [[ MODIFICAÇÃO: TELEPORT PARA HIVE ]] --
                        if v6.Character and v6.Character:FindFirstChild("HumanoidRootPart") then
                            v6.Character.HumanoidRootPart.CFrame = CFrame.new(v314)
                        end
                        task.wait(0.5)
                        
                        v123()
                        local v315 = 1836 - (1045 + 791)
                        local v316 = v277
                        local v317 = 0 - 0
                        while true do
                            if not v7 then break end
                            local v324, v325, v325 = v122()
                            if (v324 <= (344 - 244)) then break end
                            if (math.abs(v324 - v316) < (253 - 153)) then v315 = v315 + (2 - 1) else v315 = 688 - (364 + 324) end
                            if (v315 > (13 - 8)) then
                                local v330 = 0 - 0
                                local v331
                                while true do
                                    if (v330 == (0 + 0)) then
                                        v331 = 505 - (351 + 154)
                                        while true do
                                            if (v331 == (1574 - (1281 + 293))) then v123(); v315 = 0 - 0; break end
                                        end
                                        break
                                    end
                                end
                            end
                            v316 = v324
                            task.wait(267 - (28 + 238))
                            v317 = v317 + (2 - 1)
                            if (v317 > (1568 - (1249 + 19))) then break end
                        end
                        if not v7 then break end
                        v83.Text = "Status: Returning"
                        
                        -- [[ MODIFICAÇÃO: TELEPORT DE VOLTA AO FIELD ]] --
                        if v6.Character and v6.Character:FindFirstChild("HumanoidRootPart") then
                             v6.Character.HumanoidRootPart.CFrame = CFrame.new(v199)
                        end
                        task.wait(0.5)
                    end
                    local v280 = v198.Center
                    local v281 = (v198.SizeX * v13) / (2 + 0)
                    local v282 = (v198.SizeZ * v13) / (2 + 0)
                    local v283 = v280.Y + (232 - (73 + 156))
                    local v284 = v12
                    for v296 = v280.Z - v282, v280.Z + v282, v284 do
                        if not v7 then break end
                        local v297 = Vector3.new(v280.X + v281, v283, v296)
                        v124(v297, v11) -- Mantido Tween aqui para farmar corretamente
                        task.spawn(function()
                            local v318 = 0
                            local v319
                            while true do
                                if ((0 + 0) == v318) then
                                    v319 = 0 - 0
                                    while v319 < (3 + 2) do
                                        local v338 = 470 - (381 + 89)
                                        local v339
                                        while true do
                                            if (v338 == (0 + 0)) then
                                                v339 = 0 + 0
                                                while true do
                                                    if ((1 - 0) == v339) then v319 = v319 + (1156.1 - (1074 + 82)); break end
                                                    if (v339 == (0 - 0)) then
                                                        pcall(function() v15:FireServer("UseTool", 1786 - (214 + 1570)) end)
                                                        task.wait(0.1)
                                                        v339 = 1456 - (990 + 465)
                                                    end
                                                end
                                                break
                                            end
                                        end
                                    end
                                    break
                                end
                            end
                        end)
                        if not v7 then break end
                        local v298 = math.min(v296 + v284, v280.Z + v282)
                        local v299 = Vector3.new(v280.X + v281, v283, v298)
                        v124(v299, v11) -- Mantido Tween aqui para farmar corretamente
                        local v300 = Vector3.new(v280.X - v281, v283, v298)
                        v124(v300, v11) -- Mantido Tween aqui para farmar corretamente
                        local v301, v302, v303 = v122()
                        if ((v301 >= v302) and (v302 > (0 + 0))) then break end
                    end
                    task.wait(0.1 + 0)
                end
                break
            end
            if (v197 == 1) then
                local v275 = 0 + 0
                while true do
                    if (v275 == (1 + 0)) then v197 = 7 - 5; break end
                    if (v275 == 0) then
                        v199 = v198.Center + Vector3.new(1993 - (1238 + 755), 1 + 4, 1726 - (1668 + 58))
                        
                         -- [[ MODIFICAÇÃO: TELEPORT INICIAL ]] --
                        if v6.Character and v6.Character:FindFirstChild("HumanoidRootPart") then
                             v6.Character.HumanoidRootPart.CFrame = CFrame.new(v199)
                        end
                        v275 = 2 - 1
                    end
                end
            end
            if (v197 == (3 - 1)) then
                task.wait(0.5)
                v83.Text = "Status: Farming"
                v197 = 3
            end
        end
    end)
end

v106.MouseButton1Click:Connect(function()
    v7 = not v7
    if v7 then
        local v200 = 0 - 0
        while true do
            if ((1 + 0) == v200) then startFarm(); break end
            if (v200 == (0 + 0)) then
                v106.Text = "STOP FARMING"
                v106.BackgroundColor3 = Color3.fromRGB(324 - (4 + 89), 67 + 9, 202 - 142)
                v200 = 1 + 0
            end
        end
    else
        local v201 = 1994 - (109 + 1885)
        local v202
        while true do
            if (v201 == 0) then
                v202 = 0 + 0
                while true do
                    if (v202 == (1469 - (1269 + 200))) then
                        v106.Text = "START FARMING"
                        v106.BackgroundColor3 = Color3.fromRGB(88 - 42, 1019 - (98 + 717), 939 - (802 + 24))
                        v202 = 1
                    end
                    if (2 == v202) then
                        if (v6.Character and v6.Character.PrimaryPart) then
                            for v340, v341 in ipairs(v4:GetTweens()) do v341:Cancel() end
                        end
                        break
                    end
                    if ((1 - 0) == v202) then
                        v83.Text = "Status: Idle"
                        if v8 then task.cancel(v8) end
                        v202 = 2 - 0
                    end
                end
                break
            end
        end
    end
end)

local v125 = game:GetService("UserInputService")
v125.InputBegan:Connect(function(v195, v196)
    if (v195.KeyCode == Enum.KeyCode.RightControl) then v21.Enabled = not v21.Enabled end
end)

print("Ant sim2 By Gemini (Titan V3 - Market/Farm/Boost) Loaded.")
