local v_u_1 = game.Players.LocalPlayer
v_u_1.PlayerGui:SetTopbarTransparency(1)
local v_u_2 = v_u_1.Character
local v_u_3 = v_u_2:WaitForChild("Torso")
local v4 = v_u_2:WaitForChild("Right Leg")
local v_u_5 = v_u_2:WaitForChild("HumanoidRootPart")
local v_u_6 = v_u_2:WaitForChild("Humanoid")
local v_u_7 = v_u_1:GetMouse()
v_u_7.TargetFilter = workspace
local v_u_8 = game:GetService("Players")
game:GetService("ContextActionService")
game:GetService("CollectionService")
game:GetService("Teams")
local v_u_9 = game:GetService("TweenService")
local v_u_10 = game:GetService("UserInputService")
local v_u_11 = game:GetService("ReplicatedStorage")
game:GetService("ReplicatedFirst")
local v_u_12 = game:GetService("RunService")
game:GetService("GuiService")
require(v_u_1.PlayerScripts:WaitForChild("PlayerModule")):GetControls()
local v13 = require(game:GetService("ReplicatedStorage").Packages.Knit)
while not _G.KnitStarted do
    task.wait()
end
local v_u_14 = v13.GetController("ControlsController")
local v_u_15 = v_u_11:WaitForChild("PlayerDataStorage")
local v_u_16 = v_u_15:WaitForChild(v_u_1.UserId, 25)
local v_u_17 = v_u_16:WaitForChild("SessionData")
local v18 = v_u_16:WaitForChild("Settings")
local v19 = v18:WaitForChild("Computer Controls")
local v20 = v18:WaitForChild("Console Controls")
local v_u_21 = v18:WaitForChild("Gameplay Settings")
local v_u_22 = script.Parent
local _ = v_u_22.Event
local v_u_23 = v_u_22.Values
local v_u_24 = {
    ["Regular"] = {
        ["LINEAR_POWER"] = 2.5,
        ["VERTICAL_POWER"] = 2.5,
        ["ROTATION_POWER"] = 0.125
    },
    ["Jumping"] = {
        ["LINEAR_POWER"] = 1.95,
        ["VERTICAL_POWER"] = 7,
        ["ROTATION_POWER"] = 0.092
    }
}
local v_u_25 = workspace.CurrentCamera
local v_u_26 = v_u_1.PlayerGui
local v27 = v_u_26.LEAGUE
local v28 = v27:WaitForChild("Ability")
local v_u_29 = v27:WaitForChild("BlockMinigame")
local v_u_30 = v27:WaitForChild("Cooldowns")
local v_u_31 = v_u_30:WaitForChild("Template")
local v_u_32 = v27:WaitForChild("Action")
local _ = v_u_26.Menu
v28:WaitForChild("Icon"):WaitForChild("Ability")
local _ = v28:WaitForChild("Bar"):WaitForChild("Progress")
local v33 = v_u_11:WaitForChild("RemoteEvents")
local v_u_34 = v33:WaitForChild("SupbEvent")
local v35 = v33:WaitForChild("CharacterEvent")
local v_u_36 = v_u_11:WaitForChild("GameValues")
local v_u_37 = v_u_36:WaitForChild("Controls")
local v_u_38 = v_u_36:WaitForChild("Objects")
local v_u_39 = v_u_36:WaitForChild("Variables")
local v40 = v_u_11:WaitForChild("CoreAssets")
v40:WaitForChild("Icon")
v40:WaitForChild("Marker")
local v_u_41 = script.Parent.Event
local v42 = v33:WaitForChild("ClientEvent")
v33:WaitForChild("AutoRefEvent")
local v43 = v33:WaitForChild("WarningRemote")
local v_u_44 = v_u_26:WaitForChild("BallGui")
v_u_44.Enabled = false
local v_u_45 = v40:FindFirstChild("Icon")
local v_u_46 = v_u_44:WaitForChild("Frame"):WaitForChild("Disp")
local v47 = v_u_11:WaitForChild("Modules")
local v48 = v47:WaitForChild("Shared")
local v49 = v47:WaitForChild("Info")
v47:WaitForChild("Services")
local v50 = v47:WaitForChild("UI")
local v51 = v47:WaitForChild("Client")
local v52 = require(game:GetService("ReplicatedStorage").Packages.Knit)
while not _G.KnitStarted do
    task.wait()
end
local v_u_53 = v52.GetController("AnimationController")
local v_u_54 = require(v51:WaitForChild("ClientModule"))
require(v50:WaitForChild("handler"))
local v_u_55 = require(v49:WaitForChild("Archetypes"))
require(v49:WaitForChild("Abilities"))
local v_u_56 = require(v49:WaitForChild("Stadiums"))
workspace:WaitForChild("Scripts")
local v_u_57 = v_u_17:FindFirstChild("Action")
local v_u_58 = v_u_17:FindFirstChild("BlockMinigame")
local v59 = v_u_17:FindFirstChild("Offense")
local v_u_60 = v59:FindFirstChild("Position")
local v_u_61 = v59:FindFirstChild("Perk")
local v_u_62 = v59:FindFirstChild("Ability")
local v_u_63 = v59:FindFirstChild("Archetype")
local v64 = v_u_17:FindFirstChild("Defense")
local v_u_65 = v64:FindFirstChild("Position")
local v_u_66 = v64:FindFirstChild("Perk")
local v_u_67 = v64:FindFirstChild("Ability")
local v_u_68 = v64:FindFirstChild("Archetype")
local _ = CFrame.Angles
local _ = math.asin
local _ = v_u_2:WaitForChild("Head")
local v69 = v_u_2:WaitForChild("Torso")
local v70 = v69:WaitForChild("Neck")
v70.MaxVelocity = 0.3333333333333333
local v_u_71 = false
local v_u_72 = nil
local v_u_73 = true
local v_u_74 = v_u_23.Stance
local v_u_75 = false
local v_u_76 = true
function OnDoll(p77)
    if p77 then
        v_u_6:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
        v_u_6:ChangeState(Enum.HumanoidStateType.Ragdoll)
    else
        v_u_6:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
        v_u_6:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end
local function v85(p_u_78, p_u_79)
    local v_u_80 = false
    return function(p81, p82)
        if not v_u_80 then
            local v_u_83 = p82 or p_u_78
            v_u_80 = true
            local v_u_84 = v_u_31:Clone()
            v_u_84.Value.Text = p_u_79 .. " Cooldown:"
            v_u_84.Visible = true
            v_u_84.Parent = v_u_30.List
            task.spawn(function()
                while v_u_83 > 0 do
                    v_u_84.Cooldown.Text = string.format("%.1fs", v_u_83)
                    v_u_83 = v_u_83 - 0.1
                    task.wait(0.1)
                end
                v_u_84:Destroy()
                v_u_80 = false
            end)
            p81()
        end
    end
end
local function v_u_86()
    if v_u_37.CanKick.Value then
        if not v_u_23.Kick.Value and v_u_73 then
            v_u_73 = false
            v_u_23.Kick.Value = true
            if v_u_1 and v_u_1.Character then
                v_u_6:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
                v_u_53:Play("Kick")
                task.wait(1)
                v_u_23.Kick.Value = false
                v_u_6:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
            else
                warn("Player or player\'s character is nil.")
            end
            task.delay(2, function()
                v_u_73 = true
            end)
        end
    end
end
v4.Touched:Connect(function(p87)
    local v88
    if p87 then
        v88 = p87:FindFirstChild("SettingsAndStuff")
    else
        v88 = p87
    end
    local v89 = p87.Parent.Parent:FindFirstChild("Humanoid")
    local v90 = v_u_2:FindFirstChild("Head")
    if v88 and (v89 and (v89.Parent.Jersey.Values.Stance.Holder.Value and (p87.Name == "Handle" and v90))) then
        local v91 = {
            "Punt",
            v90.CFrame.p,
            v_u_7.Hit.p,
            90,
            0
        }
        p87.RemoteEvent:FireServer(v91)
    end
end)
local function v_u_95()
    if v_u_37.CanKick.Value then
        local v92 = v_u_2:FindFirstChild("Football")
        local v93 = v_u_2 and (v92 and v_u_2:FindFirstChild("Head"))
        if v93 then
            v_u_53:Play("Kick")
            task.wait(0.6)
            local v94 = {
                "Punt",
                v93.CFrame.p,
                v_u_7.Hit.p,
                90,
                0
            }
            v92.Handle.RemoteEvent:FireServer(v94)
        end
    end
end
function getup()
    v_u_75 = false
    v_u_6:ChangeState(Enum.HumanoidStateType.GettingUp)
    v_u_6.PlatformStand = false
    task.wait(0.5)
    v_u_6:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
end
function dive(_, p96)
    if v_u_37.CanDive.Value and not (v_u_23.Diving.Value or v_u_75) then
        v_u_75 = true
        v_u_6:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
        local v97 = v_u_2:WaitForChild("HumanoidRootPart")
        local v98 = v_u_6.MoveDirection
        v_u_41:FireServer({ "Dive", v98 })
        local v99 = not v_u_6.Jump and v_u_24.Regular or v_u_24.Jumping
        local v100 = p96 or v98 * v_u_6.WalkSpeed
        local v101 = v99.LINEAR_POWER * v100.X
        local v102 = v99.VERTICAL_POWER
        local v103 = v99.LINEAR_POWER * v100.Z
        v97.AssemblyLinearVelocity = Vector3.new(v101, v102, v103)
        local v104 = v100.Z
        local v105 = -v100.X
        v97.AssemblyAngularVelocity = Vector3.new(v104, 0, v105) * v99.ROTATION_POWER
        v_u_6.PlatformStand = true
    end
end
v_u_41.OnClientEvent:Connect(function(p106, ...)
    if p106 == "Get Up" then
        getup()
    end
end)
local v_u_107 = v_u_23.ThrowMode
local v_u_108 = nil
local v_u_109 = Vector3.new()
local v_u_110 = false
local function v_u_114(p111)
    if v_u_110 then
        v_u_32.Warning.Text = p111
    else
        v_u_110 = true
        v_u_32.Warning.Text = p111
        v_u_32.Warning.Visible = true
        local v112 = v_u_9:Create(v_u_32.Warning, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ["TextTransparency"] = 0
        })
        v112:Play()
        v112.Completed:Wait()
        task.wait(2)
        local v113 = v_u_9:Create(v_u_32.Warning, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            ["TextTransparency"] = 1
        })
        v113:Play()
        v113.Completed:Wait()
        v_u_32.Warning.Visible = false
        v_u_110 = false
    end
end
v43.OnClientEvent:Connect(function(p115)
    if p115[1] == "Warning" then
        v_u_114(p115[2])
    end
end)
local function v_u_122(p116, p117, p118)
    v_u_53:Play("Snap", Enum.AnimationPriority.Action2)
    local v119 = {}
    local v120 = p117.Position
    local v121 = v_u_44.Frame.Disp.Text
    __set_list(v119, 1, {"Snapped", v120, p118, (tonumber(v121))})
    p116:FireServer(v119)
end
local function v_u_129(p123, p124, p125)
    local v126 = {}
    local v127 = p124.Position
    local v128 = v_u_44.Frame.Disp.Text
    __set_list(v126, 1, {"Throw", v127, p125, (tonumber(v128))})
    p123:FireServer(v126)
    v_u_53:Play("Throw", Enum.AnimationPriority.Action2)
end
local v_u_130 = {}
local function v_u_132()
    for _, v131 in pairs(v_u_130) do
        if v131 and v131.Parent then
            v131:Destroy()
        end
    end
    table.clear(v_u_130)
end
local function v_u_139()
    local v133 = v_u_54:isConsole() or v_u_54:isMobile()
    local v134 = v_u_21:FindFirstChild("Icon Passing")
    if v134 then
        v134 = v134.Value
    end
    local v135 = not v_u_23.Stance.Value or (v_u_60.Value ~= "OL" or v_u_1.Team == v_u_36.Home.Value and v_u_36.HomePossession.Value)
    if not v135 then
        if v_u_1.Team == v_u_36.Away.Value then
            v135 = not v_u_36.HomePossession.Value
        else
            v135 = false
        end
    end
    local v136 = false
    for _, v137 in ipairs(v_u_8:GetPlayers()) do
        if v137 ~= v_u_1 and v137.Team == v_u_1.Team then
            local v138 = v_u_15:FindFirstChild(v137.UserId)
            if v138 then
                v138 = v138:FindFirstChild("SessionData")
            end
            if v138 and v138.Offense.Position.Value ~= "OL" then
                v136 = true
                break
            end
        end
    end
    if v_u_23.ThrowMode.Value and (v133 and v134) then
        v135 = v136 or v135
    end
    return v135
end
local function v_u_157()
    for _, v140 in pairs(v_u_8:GetPlayers()) do
        if v140.Team == v_u_1.Team and v140 ~= v_u_1 then
            local v141 = v_u_15:FindFirstChild(v140.UserId)
            if v141 then
                v141 = v141:FindFirstChild("SessionData")
            end
            if not v141 or v141.Offense.Position.Value ~= "OL" then
                local v_u_142 = v140.Character or v140.CharacterAdded:Wait()
                local v143 = v_u_142:WaitForChild("HumanoidRootPart")
                if not v_u_26:FindFirstChild("Icon_" .. v140.UserId) then
                    local v144 = v_u_45:Clone()
                    v144.Name = "Icon_" .. v140.UserId
                    v144.Adornee = v143
                    v144.Enabled = true
                    v144.Parent = v_u_26
                    local v145 = v_u_130
                    table.insert(v145, v144)
                    local v146 = v144:FindFirstChild("Icon")
                    if v146 then
                        v146.Image = v_u_8:GetUserThumbnailAsync(v140.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
                    else
                        warn("Icon not found in the cloned BillboardGui.")
                    end
                    v146.MouseButton1Click:Connect(function()
                        print("\240\159\150\177\239\184\143 Icon clicked")
                        local v147 = v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")
                        local v148 = not v147 or v147:FindFirstChildOfClass("MeshPart")
                        if not v148 then
                            warn("Why is football a tool, but no handle was found?")
                        end
                        if v148 then
                            local v149 = v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")
                            local v150 = not (v149:IsA("Tool") and v149.Handle:FindFirstChildOfClass("RemoteEvent")) and v149:IsA("BasePart")
                            if v150 then
                                v150 = v149:FindFirstChildOfClass("RemoteEvent")
                            end
                            if v150 then
                                local v151 = v_u_142
                                v_u_2:FindFirstChild("Head")
                                local v152 = v148 == v_u_38.Football.Value
                                print("\240\159\148\141 Is game ball:", v152)
                                print("\240\159\148\141 Game InPlay status:", v_u_39.InPlay.Value)
                                if v152 and not v_u_39.InPlay.Value then
                                    if v148:GetAttribute("NonSnappable") then
                                        print("\226\155\148 NonSnappable attribute present, aborting hike")
                                        return
                                    elseif v_u_36.PlayClock.Value > 20 then
                                        print("\226\143\177\239\184\143 Too much time on clock for hike:", v_u_36.PlayClock.Value)
                                        v_u_114("You can only hike under 20 seconds")
                                        return
                                    elseif v148:GetAttribute("Center") then
                                        print("\240\159\147\164 Performing snap via center")
                                        v_u_122(v150, v148, v151)
                                    else
                                        print("\240\159\147\164 Firing hike event")
                                        v150:FireServer({ "Hiked" })
                                    end
                                else
                                    if not v_u_23.Tuck.Value then
                                        local v153 = v_u_1.Team == v_u_36.Home.Value and v_u_36.HomePossession.Value
                                        if not v153 then
                                            if v_u_1.Team == v_u_36.Away.Value then
                                                v153 = not v_u_36.HomePossession.Value
                                            else
                                                v153 = false
                                            end
                                        end
                                        if v153 and (v_u_60.Value == "OL" and v_u_74.Value) then
                                            local v154 = print
                                            local v155 = "\240\159\147\164 OL Snap to:"
                                            local v156 = v151.PrimaryPart
                                            if v156 then
                                                v156 = v151.PrimaryPart.Position
                                            end
                                            v154(v155, v156)
                                            v_u_122(v150, v148, v151)
                                            return
                                        end
                                        print("\240\159\142\175 Throw to:", v151.Name)
                                        v_u_129(v150, v148, v151)
                                    end
                                    return
                                end
                            else
                                warn("No event found for football instance")
                                return
                            end
                        else
                            warn("No football handle found")
                            return
                        end
                    end)
                end
            end
        end
    end
end
v_u_74:GetPropertyChangedSignal("Value"):Connect(function()
    if v_u_74.Value and v_u_60.Value == "OL" and (v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")) then
        v_u_157()
    end
end)
local v_u_158 = require(v48.ThrowArc)
local v_u_159 = nil
local function v_u_187()
    v_u_53:Play("QBMode", Enum.AnimationPriority.Action, true)
    if v_u_139() then
        task.spawn(function()
            v_u_157()
        end)
    elseif v_u_54:throwingArcEnabled() then
        task.spawn(function()
            local v160 = Instance.new("Model")
            v160.Name = "ArcPoints"
            v160.Parent = workspace
            local v161 = Instance.new("Highlight")
            v161.Parent = v160
            v161.Adornee = v160
            v161.Parent = v160
            v161.Enabled = true
            v161.FillTransparency = 1
            v161.OutlineColor = Color3.fromRGB(0, 0, 0)
            v161.OutlineTransparency = 0
            local v162 = {}
            while v_u_107.Value do
                for _, v163 in pairs(v_u_2:GetDescendants()) do
                    if v163:IsA("BasePart") and (not v162[v163] and v163.Transparency < 1) then
                        v162[v163] = v163.Transparency
                        v163.Transparency = 0.75
                    end
                end
                local v164 = v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")
                local v165 = not v164 or v164:FindFirstChildOfClass("MeshPart")
                if not v165 then
                    warn("Why is football a tool, but no handle was found?")
                end
                if not v165 then
                    break
                end
                local v166 = v165.Position
                local v167 = v_u_46.Text
                local v168 = tonumber(v167) + 10
                local v169
                if v_u_54:isMobile() then
                    local v170 = v_u_25.CFrame.LookVector
                    local v171 = v_u_25.CFrame.UpVector
                    local v172 = v170.Unit * v168 * 15 * 5
                    local v173 = v171.Unit * 15 * 5
                    v169 = v165.Position + v172 + v173
                    v_u_159 = v169
                else
                    v169 = v_u_7.Hit.Position
                end
                if not v169 then
                    break
                end
                local v174 = v166 + (v169 - v166).Unit * math.max(1, v168)
                local _ = (CFrame.new(v166, v174) * CFrame.Angles(1.5707963267948966, 2, 0)).Position
                local v175 = (v174 - v166).Unit * v168
                local v176, v177 = v_u_158.CalculateThrowArc(v166, v175)
                if v177 then
                    v177.Parent = v160
                end
                v_u_158.RenderThrowArc(v176, v160)
                v_u_12.Heartbeat:Wait()
            end
            for v178, v179 in pairs(v162) do
                if v178 then
                    v178.Transparency = v179
                end
            end
            if v160 then
                v160:Destroy()
            end
        end)
    end
    v_u_76 = false
    v_u_108 = v_u_12.RenderStepped:Connect(function()
        if (v_u_25.Focus.Position - v_u_25.CoordinateFrame.Position).Magnitude > 1 then
            v_u_6.AutoRotate = false
            local v180
            if v_u_54:isMobile() and v_u_159 then
                v180 = v_u_159
            else
                v180 = v_u_7.Hit.Position
            end
            if v180 and v180 ~= v_u_109 then
                local v181 = v_u_5
                local v182 = CFrame.new
                local v183 = v_u_5.Position
                local v184 = v180.X
                local v185 = v_u_5.Position.Y
                local v186 = v180.Z
                v181.CFrame = v182(v183, (Vector3.new(v184, v185, v186)))
                v_u_109 = v180
            end
        end
    end)
end
v_u_53:StopIfPlaying("QBMode")
v_u_76 = true
if v_u_108 then
    v_u_108:Disconnect()
    v_u_108 = nil
end
v_u_132()
v_u_158.ClearArc(false)
v_u_107:GetPropertyChangedSignal("Value"):Connect(function()
    if v_u_107.Value then
        v_u_187()
    else
        v_u_53:StopIfPlaying("QBMode")
        v_u_76 = true
        if v_u_108 then
            v_u_108:Disconnect()
            v_u_108 = nil
        end
        v_u_132()
        v_u_158.ClearArc(false)
    end
end)
local v_u_188 = false
local v_u_189 = 15
local v_u_190 = "Hitstick"
local function v_u_195(p191, p192)
    if not v_u_188 then
        local v_u_193 = p192 or v_u_189
        v_u_188 = true
        local v_u_194 = v_u_31:Clone()
        v_u_194.Value.Text = v_u_190 .. " Cooldown:"
        v_u_194.Visible = true
        v_u_194.Parent = v_u_30.List
        task.spawn(function()
            while v_u_193 > 0 do
                v_u_194.Cooldown.Text = string.format("%.1fs", v_u_193)
                v_u_193 = v_u_193 - 0.1
                task.wait(0.1)
            end
            v_u_194:Destroy()
            v_u_188 = false
        end)
        p191()
    end
end
local v_u_196 = v85(1, "Action")
local v_u_197 = v85(10, "Truck")
local v_u_198 = v85(1, "Block")
local function v_u_201()
    if not v_u_23.HitStick.Value and (not v_u_23.Block.Value and (not v_u_6.PlatformStand and v_u_37.CanBlock.Value)) then
        if v_u_39.GameRunning.Value and v_u_37.BlockLimit.Value then
            print("Game is running and block limit is active.")
            local v199 = v_u_36.YardToStud.Value * 5
            print("Calculated yard limit:", v199)
            local _, v200, _, _, _, _, _ = v_u_56:fieldObjects()
            if v_u_36.HomePossession.Value then
                print("Home team is in possession. Checking if player exceeded yard limit going forward.")
                if v200.Scrimmage.Line.Position.Z + v199 <= v_u_5.Position.Z then
                    print("Returning: Player exceeded forward yard limit.")
                    return
                end
            else
                print("Away team is in possession. Checking if player exceeded yard limit going backward.")
                if v200.Scrimmage.Line.Position.Z - v199 >= v_u_5.Position.Z then
                    print("Returning: Player exceeded backward yard limit.")
                    return
                end
            end
        end
        v_u_198(function()
            if v_u_57.Value == "Passive Block" then
                v_u_41:FireServer({ "Action" })
            else
                v_u_41:FireServer({ "Block" })
            end
        end, 1)
    end
end
v_u_57:GetPropertyChangedSignal("Value"):Connect(function()
    v_u_32.Text = "Action: " .. v_u_57.Value
end)
v_u_17.PassiveBlock:GetPropertyChangedSignal("Value"):Connect(function()
    if v_u_17.PassiveBlock.Value then
        v_u_53:Play("Passive", Enum.AnimationPriority.Action, true)
    else
        v_u_53:StopIfPlaying("Passive")
    end
end)
v_u_17.BlockMinigame.Active:GetPropertyChangedSignal("Value"):Connect(function()
    if v_u_17.BlockMinigame.Active.Value then
        v_u_53:Play("Passive", Enum.AnimationPriority.Action, true)
    else
        v_u_53:StopIfPlaying("Passive")
    end
end)
local function v_u_209(p202)
    local v203 = v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")
    local v_u_204 = not v203 or v203:FindFirstChildOfClass("MeshPart")
    if not v_u_204 then
        warn("Why is football a tool, but no handle was found?")
    end
    if v_u_204 then
        local v205 = v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")
        local v_u_206 = not (v205:IsA("Tool") and v205.Handle:FindFirstChildOfClass("RemoteEvent")) and v205:IsA("BasePart")
        if v_u_206 then
            v_u_206 = v205:FindFirstChildOfClass("RemoteEvent")
        end
        if v_u_206 then
            local v_u_207 = p202 or v_u_7.Hit.Position
            v_u_2:FindFirstChild("Head")
            if v_u_204 == v_u_38.Football.Value and (not v_u_204:GetAttribute("NonSnappable") and (not v_u_39.InPlay.Value and v_u_204:GetAttribute("Center") ~= true)) then
                if v_u_36.PlayClock.Value > 20 then
                    v_u_114("You can only hike under 20 seconds")
                else
                    v_u_206:FireServer({ "Hiked" })
                end
            elseif v_u_139() then
                return
            elseif v_u_23.Tuck.Value then
                if v_u_23.Tuck.Value and v_u_57.Value == "Stiff Arm" then
                    v_u_196(function()
                        v_u_41:FireServer({ "Action" })
                    end, v_u_57.Value == "Spin Move" and 5 or 1)
                end
                return
            else
                local v208 = v_u_1.Team == v_u_36.Home.Value and v_u_36.HomePossession.Value
                if not v208 then
                    if v_u_1.Team == v_u_36.Away.Value then
                        v208 = not v_u_36.HomePossession.Value
                    else
                        v208 = false
                    end
                end
                if v208 and (v_u_60.Value == "OL" and v_u_74.Value) then
                    return
                elseif v_u_107.Value then
                    if v_u_54:isMobile() or v_u_57.Value ~= "Pump Fake" then
                        print("[Mobile] Tap detected! Throwing football.")
                        v_u_129(v_u_206, v_u_204, v_u_207)
                    else
                        v_u_71 = true
                        v_u_72 = tick()
                        task.spawn(function()
                            while v_u_71 do
                                if tick() - v_u_72 >= 0.5 then
                                    v_u_53:Play("Throw", Enum.AnimationPriority.Action2)
                                    print("Pump fake performed!")
                                    return
                                end
                                task.wait()
                            end
                            v_u_129(v_u_206, v_u_204, v_u_207)
                        end)
                    end
                else
                    v_u_41:FireServer({ "ThrowMode" })
                    return
                end
            end
        else
            warn("No event found for football instance")
            return
        end
    else
        return
    end
end
v_u_7.Button1Down:Connect(function()
    if v_u_14:IsMobile() then
        return
    elseif v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
        v_u_209()
    else
        v_u_196(function()
            v_u_41:FireServer({ "Action" })
        end, v_u_57.Value == "Spin Move" and 5 or 1)
    end
end)
v_u_7.Button1Up:Connect(function()
    if not v_u_14:IsMobile() then
        v_u_71 = false
        local _ = tick() - (v_u_72 or tick())
        v_u_72 = nil
    end
end)
local function v_u_218(p210)
    if p210 then
        local v211 = p210.Position
        if typeof(v211) == "Vector3" then
            local v212 = workspace:GetChildren()
            local v213 = nil
            local v214 = nil
            for _, v215 in ipairs(v212) do
                if v215:FindFirstChild("SettingsAndStuff") then
                    local v216 = not (v215:IsA("BasePart") and v215.Position) and v215.PrimaryPart
                    if v216 then
                        v216 = v215.PrimaryPart.Position
                    end
                    if v216 then
                        local v217 = (p210.Position - v216).Magnitude
                        if not v213 or v217 < v213 then
                            v214 = v215
                            v213 = v217
                        end
                    else
                        warn("Object found with \'SettingsAndStuff\' but no valid Position:", v215:GetFullName())
                    end
                end
            end
            return v214, v213
        end
    end
    warn("Invalid torso provided to findNearestFootball.")
    return nil, nil
end
local v_u_219 = nil
local v_u_220 = false
local v_u_221 = nil
local function v_u_255(p222, p223)
    if not p222 then
        v_u_132()
        v_u_41:FireServer({ "StopStance" })
        if v_u_221 then
            v_u_53:StopIfPlaying(v_u_221)
        end
        return
    end
    if v_u_17.BlockMinigame.Active.Value then
        return
    end
    if p223 > 1 then
        v_u_221 = "HOLD"
        if v_u_221 then
            v_u_41:FireServer({ "HolderStance" })
        end
    else
        local v224 = v_u_1.Team == v_u_36.Home.Value and v_u_36.HomePossession.Value
        if not v224 then
            if v_u_1.Team == v_u_36.Away.Value then
                v224 = not v_u_36.HomePossession.Value
            else
                v224 = false
            end
        end
        if v224 then
            if v_u_60.Value ~= "OL" and (v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")) then
                return
            end
            if v_u_60.Value == "OL" then
                if v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
                    v_u_157()
                    v_u_221 = tostring("C")
                else
                    local v225 = nil
                    local v226, _ = v_u_218(v_u_3)
                    if not v226 then
                        for _, v227 in pairs(v_u_1.Team:GetPlayers()) do
                            local v228 = v227.Character
                            if v228 then
                                v228 = v228:FindFirstChild("Football")
                            end
                            if v228 and v228:FindFirstChild("Handle") then
                                v226 = v228.Handle
                                print("[Stance] Football held by teammate:", v227.Name)
                                v225 = v227
                                break
                            end
                        end
                    end
                    if v226 then
                        local v229 = v226.Position
                        print("[Stance] Using ball position:", v229)
                        local v230 = {
                            ["LT"] = false,
                            ["LG"] = false,
                            ["C"] = false,
                            ["RG"] = false,
                            ["RT"] = false
                        }
                        for _, v231 in pairs(v_u_1.Team:GetPlayers()) do
                            if v231 ~= v_u_1 then
                                local v232 = v231.Character
                                if v232 then
                                    local v233 = v232:FindFirstChild("Jersey")
                                    local v234
                                    if v233 then
                                        v234 = v233:FindFirstChild("Values")
                                    else
                                        v234 = v233
                                    end
                                    if v233 and v234 then
                                        local v235 = v_u_15:FindFirstChild(v231.UserId)
                                        if v235 then
                                            v235 = v235:FindFirstChild("SessionData")
                                        end
                                        if v235 then
                                            v235 = v235:FindFirstChild("Offense")
                                        end
                                        if v235 then
                                            v235 = v235:FindFirstChild("Position")
                                        end
                                        if v235 and v235.Value == "OL" then
                                            local v236 = v232:FindFirstChild("HumanoidRootPart")
                                            if v236 then
                                                if v231 == v225 then
                                                    print("\240\159\143\136", v231.Name, "has the ball \226\134\146 Assigned: C")
                                                    v230.C = true
                                                else
                                                    local v237 = (v229 - v236.Position).Unit
                                                    local v238 = v236.CFrame.RightVector.Unit:Dot(v237) < 0 and "R" or "L"
                                                    print("\226\158\161\239\184\143", v231.Name, "is on side:", v238)
                                                    local v239 = (v236.Position - v229).Magnitude
                                                    local v240 = {}
                                                    for _, v241 in pairs(v_u_1.Team:GetPlayers()) do
                                                        if v241 ~= v231 and v241 ~= v225 then
                                                            local v242 = v241.Character
                                                            local v243
                                                            if v242 then
                                                                v243 = v242:FindFirstChild("HumanoidRootPart")
                                                            else
                                                                v243 = v242
                                                            end
                                                            if v242 then
                                                                v242 = v242:FindFirstChild("Jersey")
                                                            end
                                                            if v242 then
                                                                v242 = v242:FindFirstChild("Values")
                                                            end
                                                            local v244 = v_u_15:FindFirstChild(v241.UserId)
                                                            if v244 then
                                                                v244 = v244:FindFirstChild("SessionData")
                                                            end
                                                            if v244 then
                                                                v244 = v244:FindFirstChild("Offense")
                                                            end
                                                            if v244 then
                                                                v244 = v244:FindFirstChild("Position")
                                                            end
                                                            if v243 and (v242 and (v244 and v244.Value == "OL")) then
                                                                local v245 = (v229 - v243.Position).Unit
                                                                if (v243.CFrame.RightVector.Unit:Dot(v245) < 0 and "R" or "L") == v238 then
                                                                    local v246 = {
                                                                        ["Player"] = v241,
                                                                        ["Distance"] = (v243.Position - v229).Magnitude
                                                                    }
                                                                    table.insert(v240, v246)
                                                                end
                                                            end
                                                        end
                                                    end
                                                    local v247 = true
                                                    for _, v248 in ipairs(v240) do
                                                        if v248.Distance < v239 then
                                                            v247 = false
                                                            break
                                                        end
                                                    end
                                                    local v249 = v247 and v238 .. "G" or v238 .. "T"
                                                    v230[v249] = true
                                                    print("\226\156\133 [Assigned OL] " .. v231.Name .. " \226\134\146 " .. v249)
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                        local v250 = v_u_5
                        local v251 = (v229 - v250.Position).Unit
                        local v252 = v250.CFrame.RightVector.Unit:Dot(v251) < 0 and "R" or "L"
                        if v230[v252 .. "G"] then
                            v_u_221 = v252 .. "T"
                        else
                            v_u_221 = v252 .. "G"
                        end
                        print("\240\159\167\141 [Player Stance] You \226\134\146 " .. v_u_221)
                    else
                        print("\226\157\151 No football found \226\128\148 defaulting to Center")
                        v_u_221 = "C"
                    end
                end
            else
                local v253 = v_u_60.Value
                v_u_221 = tostring(v253)
            end
        else
            if v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
                return
            end
            local v254 = v_u_65.Value
            v_u_221 = tostring(v254)
        end
        if v_u_221 then
            v_u_41:FireServer({ "Stance" })
        end
    end
    if v_u_221 then
        v_u_53:Play(v_u_221, Enum.AnimationPriority.Action, true)
    end
end
local function v_u_260(p256, p_u_257)
    if p256 then
        task.spawn(function()
            while v_u_220 and p_u_257 do
                if tick() - p_u_257 > 1 then
                    local v258 = tick() - (v_u_219 or tick())
                    if v_u_74.Value then
                        v_u_255(false)
                    elseif v_u_6.MoveDirection == Vector3.new(0, 0, 0) then
                        v_u_255(true, v258)
                    end
                    v_u_220 = false
                end
                task.wait(0.1)
            end
        end)
    elseif p_u_257 and tick() - p_u_257 <= 1 then
        local v259 = tick() - (v_u_219 or tick())
        if v_u_74.Value then
            v_u_255(false)
            return
        end
        if v_u_6.MoveDirection == Vector3.new(0, 0, 0) then
            v_u_255(true, v259)
        end
    end
end
local v_u_261 = false
local function v_u_264()
    local v262 = v_u_6:GetState()
    if v262 ~= Enum.HumanoidStateType.Jumping and v262 ~= Enum.HumanoidStateType.Freefall then
        if not (v_u_23.Sliding.Value or v_u_261) then
            v_u_261 = true
            v_u_41:FireServer({ "Sliding" })
            local v_u_263 = nil
            if v_u_6.MoveDirection ~= Vector3.new(0, 0, 0) and (v_u_6.MoveDirection.X ~= 0 or v_u_6.MoveDirection.Z ~= 0) and v_u_6.WalkSpeed ~= 0 then
                v_u_53:Play("Slide", Enum.AnimationPriority.Movement)
                v_u_263 = Instance.new("BodyVelocity")
                v_u_263.Velocity = v_u_2.PrimaryPart.CFrame.LookVector * 20
                v_u_263.P = 5000
                v_u_263.MaxForce = Vector3.new(500000, 0, 500000)
                v_u_263.Parent = v_u_2.PrimaryPart
            else
                v_u_53:Play("Kneel", Enum.AnimationPriority.Movement)
            end
            spawn(function()
                wait(0.8)
                if v_u_261 then
                    v_u_53:StopIfPlaying("Slide")
                    if v_u_263 then
                        v_u_263:Destroy()
                    end
                    v_u_261 = false
                    wait(1)
                end
            end)
        end
    end
end
local v_u_265 = false
local function v_u_266()
    if not v_u_265 then
        v_u_265 = true
        v_u_41:FireServer({ "Fair Catch" })
        v_u_53:Play("Call For Ball")
        task.delay(0.8, function()
            v_u_265 = false
        end)
    end
end
local v_u_267 = v19:WaitForChild("Without Ball")
local v_u_268 = v19:WaitForChild("Ball")
local v_u_269 = v19:WaitForChild("General")
local v_u_270 = v20:WaitForChild("Without Ball")
local v_u_271 = v20:WaitForChild("Ball")
local v_u_272 = v20:WaitForChild("General")
local function v_u_277(p273, p274)
    local v275 = v_u_271:FindFirstChild(p274)
    local v276 = v_u_268:FindFirstChild(p274)
    if v275 and v276 then
        return p273 == Enum.KeyCode[v_u_271[p274].Value] and true or p273 == Enum.KeyCode[v_u_268[p274].Value]
    end
    if v275 then
        return p273 == Enum.KeyCode[v_u_271[p274].Value]
    end
    if v276 then
        return p273 == Enum.KeyCode[v_u_268[p274].Value]
    end
    print("Action does not exist in ball controls: " .. p274)
    return false
end
local function v_u_282(p278, p279)
    local v280 = v_u_272:FindFirstChild(p279)
    local v281 = v_u_269:FindFirstChild(p279)
    if v280 and v281 then
        return p278 == Enum.KeyCode[v_u_272[p279].Value] and true or p278 == Enum.KeyCode[v_u_269[p279].Value]
    end
    if v280 then
        return p278 == Enum.KeyCode[v_u_272[p279].Value]
    end
    if v281 then
        return p278 == Enum.KeyCode[v_u_269[p279].Value]
    end
    print("Action does not exist in general controls: " .. p279)
    return false
end
local function v_u_287(p283, p284)
    local v285 = v_u_270:FindFirstChild(p284)
    local v286 = v_u_267:FindFirstChild(p284)
    if v285 and v286 then
        return p283 == Enum.KeyCode[v_u_270[p284].Value] and true or p283 == Enum.KeyCode[v_u_267[p284].Value]
    end
    if v285 then
        return p283 == Enum.KeyCode[v_u_270[p284].Value]
    end
    if v286 then
        return p283 == Enum.KeyCode[v_u_267[p284].Value]
    end
    print("Action does not exist in without ball controls: " .. p284)
    return false
end
v_u_46.Text = v_u_23.ThrowPower.Value
v_u_23.ThrowPower:GetPropertyChangedSignal("Value"):Connect(function()
    v_u_46.Text = v_u_23.ThrowPower.Value
end)
v_u_10.InputBegan:connect(function(p288, p289)
    if p289 then
        return
    end
    local v290 = p288.KeyCode
    if v_u_282(v290, "Emotes") then
        v_u_26.EmoteWheel.Enabled = not v_u_26.EmoteWheel.Enabled
        return
    end
    if v_u_282(v290, "Stance") then
        if not (v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")) then
            ::l10::
            v_u_220 = true
            v_u_219 = tick()
            v_u_260(v_u_220, v_u_219)
            return
        end
        if v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
            local v291 = v_u_1.Team == v_u_36.Home.Value and v_u_36.HomePossession.Value
            if not v291 then
                if v_u_1.Team == v_u_36.Away.Value then
                    v291 = not v_u_36.HomePossession.Value
                else
                    v291 = false
                end
            end
            if not v291 or v_u_60.Value ~= "OL" then
                goto l6
            end
            goto l10
        end
    end
    ::l6::
    if v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
        if v_u_277(v290, "QB Mode") then
            v_u_41:FireServer({ "ThrowMode" })
            return
        end
        if v_u_277(v290, "Tuck") then
            if not v_u_23.Truck.Value then
                v_u_41:FireServer({ "Tuck" })
            end
        end
        if v_u_277(v290, "Truck") and v_u_23.Tuck.Value then
            if v_u_23.Tuck.Value then
                v_u_197(function()
                    v_u_41:FireServer({ "Truck" })
                end)
            end
        end
        if v_u_277(v290, "Handoff") then
            v_u_41:FireServer({ "Handoff", true })
            return
        end
        if v_u_277(v290, "Raise Power") then
            if v_u_54:isConsole() then
                local v292 = v_u_23.ThrowPower.Value
                local v293 = v_u_46.Text
                local v294 = tonumber(v293) + 5
                v_u_46.Text = math.min(v292, v294)
                return
            end
            while v_u_10:IsKeyDown(v290) do
                local v295 = v_u_23.ThrowPower.Value
                local v296 = v_u_46.Text
                local v297 = tonumber(v296) + 5
                v_u_46.Text = math.min(v295, v297)
                task.wait(1)
            end
        elseif v_u_277(v290, "Lower Power") then
            if v_u_54:isConsole() then
                local v298 = v_u_46.Text
                local v299 = tonumber(v298) - 5
                v_u_46.Text = math.max(30, v299)
                return
            end
            while v_u_10:IsKeyDown(v290) do
                local v300 = v_u_46.Text
                local v301 = tonumber(v300) - 5
                v_u_46.Text = math.max(30, v301)
                task.wait(1)
            end
        else
            if v_u_277(v290, "Punt") then
                v_u_95()
                return
            end
            if v_u_277(v290, "Slide/Kneel") then
                v_u_264()
                return
            end
        end
    else
        if v_u_287(v290, "Change Action") then
            v_u_41:FireServer({ "Change Action" })
            return
        end
        if v_u_287(v290, "Kick") then
            v_u_86()
            return
        end
        if v_u_287(v290, "Hit Stick") then
            if not v_u_17.BlockMinigame.Active.Value then
                v_u_195(function()
                    if v_u_22 and not (v_u_23.Block.Value or (v_u_23.HitStick.Value or v_u_2.Humanoid.PlatformStand)) then
                        v_u_41:FireServer({ "Hit Stick" })
                    end
                end)
            end
        end
        if v_u_287(v290, "Block") then
            v_u_201()
            return
        end
        if v_u_287(v290, "Dive") then
            dive()
            return
        end
        if v_u_287(v290, "Call For Ball/Fair Catch") then
            v_u_266()
        end
    end
end)
v_u_10.TouchTapInWorld:Connect(function(_, p302)
    if p302 then
        return
    elseif v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
        v_u_209(v_u_159)
    else
        v_u_196(function()
            v_u_41:FireServer({ "Action" })
        end, v_u_57.Value == "Spin Move" and 5 or 1)
    end
end)
v_u_10.InputEnded:Connect(function(p303, p304)
    if not p304 then
        local v305 = p303.KeyCode
        if v305 == Enum.KeyCode[v_u_269.Stance.Value] or v305 == Enum.KeyCode[v_u_272.Stance.Value] then
            v_u_260(false, v_u_219)
            v_u_220 = false
            v_u_219 = nil
        end
        if (v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")) and (v305 == Enum.KeyCode[v_u_268.Handoff.Value] or v305 == Enum.KeyCode[v_u_271.Handoff.Value]) then
            v_u_41:FireServer({ "Handoff", false })
        end
    end
end)
local v306 = v_u_26:WaitForChild("Mobile")
local v_u_307 = v306:WaitForChild("Ball Carrier")
local v_u_308 = v306:WaitForChild("Quarterback")
local v_u_309 = v306:WaitForChild("Defender")
local v310 = v306:WaitForChild("General")
v_u_307["Pass Mode"].MouseButton1Click:Connect(function()
    v_u_41:FireServer({ "ThrowMode" })
end)
v_u_307.Truck.MouseButton1Click:Connect(function()
    if v_u_23.Tuck.Value then
        v_u_197(function()
            v_u_41:FireServer({ "Truck" })
        end)
    end
end)
v_u_307["Slide/Kneel"].MouseButton1Click:Connect(function()
    v_u_264()
end)
v_u_308.Handoff.MouseButton1Down:Connect(function()
    if v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
        v_u_41:FireServer({ "Handoff", true })
    end
end)
v_u_308.Handoff.MouseButton1Up:Connect(function()
    if v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football") then
        v_u_41:FireServer({ "Handoff", false })
    end
end)
v_u_308["Less Power"].MouseButton1Click:Connect(function()
    local v311 = v_u_46.Text
    local v312 = tonumber(v311) - 5
    v_u_46.Text = math.max(30, v312)
end)
v_u_308["More Power"].MouseButton1Click:Connect(function()
    local v313 = v_u_23.ThrowPower.Value
    local v314 = v_u_46.Text
    local v315 = tonumber(v314) + 5
    v_u_46.Text = math.min(v313, v315)
end)
v_u_308.Punt.MouseButton1Click:Connect(function()
    v_u_95()
end)
v_u_308.Tuck.MouseButton1Click:Connect(function()
    if not v_u_23.Truck.Value then
        v_u_41:FireServer({ "Tuck" })
    end
end)
v_u_309.Block.MouseButton1Click:Connect(function()
    v_u_201()
end)
v_u_309.Dive.MouseButton1Click:Connect(function()
    dive()
end)
v_u_309["Hit Stick"].MouseButton1Click:Connect(function()
    if not v_u_17.BlockMinigame.Active.Value then
        v_u_195(function()
            if v_u_22 and not (v_u_23.Block.Value or (v_u_23.HitStick.Value or v_u_2.Humanoid.PlatformStand)) then
                v_u_41:FireServer({ "Hit Stick" })
            end
        end)
    end
end)
v_u_309.Kick.MouseButton1Click:Connect(function()
    v_u_86()
end)
v_u_309["Call For Ball/Fair Catch"].MouseButton1Click:Connect(function()
    v_u_266()
end)
v310["Change Action"].MouseButton1Click:Connect(function()
    v_u_41:FireServer({ "Change Action" })
end)
v310.Emote.MouseButton1Click:Connect(function()
    v_u_26.EmoteWheel.Enabled = not v_u_26.EmoteWheel.Enabled
end)
v310.Stance.TouchTap:Connect(function()
    if v_u_74.Value then
        v_u_255(false)
    elseif v_u_6.MoveDirection == Vector3.new(0, 0, 0) then
        v_u_255(true, 0)
    end
end)
v310.Stance.TouchLongPress:Connect(function(_, p316)
    if p316 == Enum.UserInputState.Begin then
        if v_u_74.Value then
            v_u_255(false)
            return
        end
        if v_u_6.MoveDirection == Vector3.new(0, 0, 0) then
            v_u_255(true, 2)
        end
    end
end)
local v_u_317 = nil
local function v_u_320(p318)
    local v319 = p318:FindFirstChild("Handle") or p318:FindFirstChildOfClass("BasePart")
    if not v319 then
        print("[Football Debug] Handle/MeshPart not found immediately. Waiting for it...")
        v319 = p318:WaitForChild("Handle", 2) or p318:FindFirstChildOfClass("BasePart")
    end
    return v319 or p318
end
v_u_2.ChildAdded:Connect(function(p321)
    if p321.Name == "Football" then
        print("[Football Detected] Football added to player:", v_u_1.Name)
        v_u_317 = v_u_320(p321)
        if v_u_317 then
            print("[Football Stored] Found football part:", v_u_317.Name, "| Parent:", v_u_317.Parent)
        else
            print("[Football Error] No valid football part found after waiting!")
        end
        if v_u_54:isMobile() then
            print("[Mobile Mode] Hiding Defender Buttons & Enabling Tuck")
            if not v_u_23.Truck.Value then
                v_u_41:FireServer({ "Tuck" })
            end
            for _, v322 in pairs(v_u_309:GetChildren()) do
                v322.Visible = false
            end
        end
        v_u_7.Icon = "rbxasset://textures//Cursors//Gamepad//Pointer.png"
        v_u_44.Enabled = true
        if v_u_60.Value ~= "OL" and (v_u_74.Value and not v_u_74.Holder.Value) then
            print("[Stance Disabled] Player is not OL & was stanced.")
            v_u_255(false)
        end
    end
end)
v_u_2.ChildRemoved:Connect(function(p323)
    if p323.Name == "Football" then
        print("[Football Lost] Player lost the football:", v_u_1.Name)
        if v_u_1.Backpack:FindFirstChild(p323.Name) then
            print("[Football Still in Backpack] Ignoring camera reset.")
            return
        else
            if v_u_54:isMobile() then
                print("[Mobile Mode] Adjusting UI after losing the ball.")
                for _, v324 in pairs(v_u_307:GetChildren()) do
                    v324.Visible = false
                end
                for _, v325 in pairs(v_u_308:GetChildren()) do
                    v325.Visible = false
                end
                for _, v326 in pairs(v_u_309:GetChildren()) do
                    v326.Visible = true
                end
            end
            v_u_7.Icon = "rbxasset://textures//Cursors//KeyboardMouse//ArrowFarCursor.png"
            v_u_44.Enabled = false
            print("[UI Updated] Ball GUI disabled, cursor reset.")
            v_u_132()
            if v_u_317 and v_u_317:IsDescendantOf(workspace) then
                print("[BallCam] Football detected in workspace. Checking if BallCam is enabled...")
                if v_u_54:ballCamEnabled() then
                    print("[BallCam] BallCam is enabled. Checking ball state...")
                    local v327 = v_u_317:FindFirstChild("SettingsAndStuff")
                    if v327 then
                        local v_u_328 = v327:FindFirstChild("Thrown") or v327:WaitForChild("Thrown", 1)
                        local v_u_329 = v327:FindFirstChild("Passed") or v327:WaitForChild("Passed", 1)
                        if v_u_328 and v_u_329 then
                            task.spawn(function()
                                print("[BallCam] Waiting for throw to start...")
                                local v330 = 3
                                while v_u_317 and (v_u_317:IsDescendantOf(workspace) and (not v_u_328.Value and v330 > 0)) do
                                    task.wait(0.1)
                                    v330 = v330 - 0.1
                                end
                                if v330 <= 0 or not v_u_328.Value then
                                    return
                                else
                                    local v331 = 1
                                    while v_u_317 and (v_u_317:IsDescendantOf(workspace) and (not v_u_329.Value and v331 > 0)) do
                                        task.wait(0.1)
                                        v331 = v331 - 0.1
                                    end
                                    if v_u_329.Value then
                                        v_u_25.CameraSubject = v_u_317
                                        while v_u_317 and (v_u_317:IsDescendantOf(workspace) and v_u_328.Value) do
                                            task.wait(0.1)
                                        end
                                        task.wait(1.5)
                                        if v_u_2 and v_u_2:FindFirstChild("Humanoid") then
                                            v_u_25.CameraSubject = v_u_2.Humanoid
                                        end
                                        v_u_317 = nil
                                    end
                                end
                            end)
                        end
                    else
                        return
                    end
                else
                    print("[BallCam] BallCam is disabled. Resetting camera to player.")
                    v_u_25.CameraSubject = v_u_2.Humanoid
                    v_u_317 = nil
                    return
                end
            else
                print("[BallCam] Football is missing from workspace. Resetting camera to player.")
                v_u_25.CameraSubject = v_u_2.Humanoid
                v_u_317 = nil
                return
            end
        end
    else
        return
    end
end)
v_u_23.Tuck.Changed:Connect(function()
    if v_u_23.Tuck.Value then
        v_u_53:Play("Tuck", Enum.AnimationPriority.Action4, true)
    else
        v_u_53:StopIfPlaying("Tuck")
    end
    local v332 = v_u_1.Backpack:FindFirstChild("Football") or v_u_2:FindFirstChild("Football")
    for _, v333 in pairs(v_u_307:GetChildren()) do
        local v334
        if v332 then
            v334 = v_u_23.Tuck.Value
        else
            v334 = v332
        end
        v333.Visible = v334
    end
    for _, v335 in pairs(v_u_308:GetChildren()) do
        local v336
        if v332 then
            v336 = not v_u_23.Tuck.Value
        else
            v336 = v332
        end
        v335.Visible = v336
    end
end)
local function v_u_340(p337, p338, p339)
    v_u_9:Create(p337, TweenInfo.new(p339, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ["Size"] = UDim2.new(p338 / 100, 0, 1, 0)
    }):Play()
    v_u_29.Progress.Text = "HOLD METER " .. string.format("%d%%", p338)
end
local v_u_341 = v40:WaitForChild("Blocker")
local v_u_342 = v40:WaitForChild("Blockee")
v_u_58.Active:GetPropertyChangedSignal("Value"):Connect(function()
    if v_u_58.Active.Value then
        v_u_341.Enabled = true
        v_u_342.Enabled = true
        v_u_29.Visible = true
    else
        v_u_341.Enabled = false
        v_u_342.Enabled = false
        v_u_29.Visible = false
    end
end)
v_u_58.Blocker:GetPropertyChangedSignal("Value"):Connect(function()
    local v343 = v_u_58.Blocker.Value
    if v343 and v343:FindFirstChild("HumanoidRootPart") then
        v_u_341.Adornee = v343.HumanoidRootPart
        v_u_341.Enabled = true
    else
        v_u_341.Enabled = false
    end
end)
v_u_58.Blockee:GetPropertyChangedSignal("Value"):Connect(function()
    local v344 = v_u_58.Blockee.Value
    if v344 and v344:FindFirstChild("HumanoidRootPart") then
        v_u_342.Adornee = v344.HumanoidRootPart
        v_u_342.Enabled = true
    else
        v_u_342.Enabled = false
    end
end)
v_u_58.Progress:GetPropertyChangedSignal("Value"):Connect(function()
    local v345 = v_u_58.Progress.Value
    v_u_340(v_u_29.FillBar, v345, 0.2)
    print(string.format("%d%%", v345))
end)
local v_u_346 = true
local function v_u_347()
    v_u_346 = false
    task.wait(1.5)
    v_u_346 = true
end
v_u_6.Changed:Connect(function()
    if v_u_346 or not v_u_6.Jump then
        if v_u_346 and v_u_6.Jump then
            v_u_6.Jump = true
            if v_u_23.Tuck.Value then
                v_u_53:Play("Hurdle", Enum.AnimationPriority.Movement)
            end
            spawn(v_u_347)
        end
    else
        v_u_6.Jump = false
    end
end)
v_u_6:GetPropertyChangedSignal("FloorMaterial"):Connect(function()
    if v_u_6.FloorMaterial == Enum.Material.Air and v_u_74.Value then
        v_u_255(false)
    end
end)
v_u_6:GetPropertyChangedSignal("MoveDirection"):Connect(function()
    if v_u_6.MoveDirection ~= Vector3.new(0, 0, 0) and v_u_74.Value then
        v_u_255(false)
    end
end)
v_u_6.StateChanged:Connect(function(p348, p349)
    if p349 == Enum.HumanoidStateType.StrafingNoPhysics then
        v_u_6.Health = 0
        return
    elseif p349 == Enum.HumanoidStateType.Physics then
        v_u_34:FireServer("Humanoid", {
            ["detectionType"] = "Abnormal humanoid state detected"
        })
    elseif p348 == Enum.HumanoidStateType.PlatformStanding and p349 ~= Enum.HumanoidStateType.PlatformStanding then
        task.delay(0.5, function()
            v_u_6:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        end)
    end
end)
v_u_22:GetPropertyChangedSignal("Size"):Connect(function()
    local v350 = v_u_34
    local v351 = {
        ["detectionType"] = "Hitbox Resize"
    }
    local v352 = v_u_22.Size
    v351.property = "New Size: Vector3.new(" .. tostring(v352) .. ")"
    v350:FireServer("Hitbox", v351)
end)
local v_u_353 = {
    ["WalkSpeed"] = nil,
    ["JumpPower"] = nil
}
local function v_u_358(p354, p355, p356, _)
    local v357 = p355 - p356
    if math.abs(v357) > 0.1 then
        if v_u_353[p354] ~= p355 and p356 < p355 then
            v_u_34:FireServer("Humanoid", {
                ["detectionType"] = p354 .. "Mismatch",
                ["property"] = p354,
                ["actualValue"] = p355,
                ["expectedValue"] = p356
            })
            v_u_353[p354] = p355
            return
        end
    else
        v_u_353[p354] = nil
    end
end
v_u_6:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
    task.defer(function()
        local v359 = nil
        local v360 = nil
        local v361 = nil
        local v362 = nil
        local v363 = nil
        local v364 = v_u_1.Team == v_u_36.Home.Value and v_u_36.HomePossession.Value
        if not v364 then
            if v_u_1.Team == v_u_36.Away.Value then
                v364 = not v_u_36.HomePossession.Value
            else
                v364 = false
            end
        end
        if v364 and v_u_60.Value ~= "" then
            v359 = v_u_60.Value
            v360 = v_u_63.Value
            v361 = v_u_62["Ability Name"].Value
            v362 = v_u_61.Value
            v363 = v_u_62.Progress.Value
        elseif v_u_65.Value ~= "" then
            v359 = v_u_65.Value
            v360 = v_u_68.Value
            v361 = v_u_67["Ability Name"].Value
            v362 = v_u_66.Value
            v363 = v_u_67.Progress.Value
        end
        local v365 = v_u_55.GetArchetypeData(v359, v360)
        if not v365 then
            return
        end
        local v366 = nil
        for _, v367 in pairs(v365) do
            if v367.Category == "Speed" then
                v366 = v367.Value
                break
            end
        end
        if v366 then
            v_u_358("WalkSpeed", v_u_6.WalkSpeed, v366, v_u_1)
        end
    end)
end)
v_u_6:GetPropertyChangedSignal("JumpPower"):Connect(function()
    task.defer(function()
        local v368 = nil
        local v369 = nil
        local v370 = nil
        local v371 = nil
        local v372 = nil
        local v373 = v_u_1.Team == v_u_36.Home.Value and v_u_36.HomePossession.Value
        if not v373 then
            if v_u_1.Team == v_u_36.Away.Value then
                v373 = not v_u_36.HomePossession.Value
            else
                v373 = false
            end
        end
        if v373 and v_u_60.Value ~= "" then
            v368 = v_u_60.Value
            v369 = v_u_63.Value
            v370 = v_u_62["Ability Name"].Value
            v371 = v_u_61.Value
            v372 = v_u_62.Progress.Value
        elseif v_u_65.Value ~= "" then
            v368 = v_u_65.Value
            v369 = v_u_68.Value
            v370 = v_u_67["Ability Name"].Value
            v371 = v_u_66.Value
            v372 = v_u_67.Progress.Value
        end
        local v374 = v_u_55.GetArchetypeData(v368, v369)
        if not v374 then
            return
        end
        local v375 = nil
        for _, v376 in pairs(v374) do
            if v376.Category == "Jump" then
                v375 = v376.Value
                break
            end
        end
        if v375 then
            v_u_358("JumpPower", v_u_6.JumpPower, v375, v_u_1)
        end
    end)
end)
workspace:GetPropertyChangedSignal("Gravity"):Connect(function()
    local v377 = v_u_34
    local v378 = {
        ["detectionType"] = "Gravity Change"
    }
    local v379 = workspace.Gravity
    v378.property = "Gravity: " .. tostring(v379)
    v377:FireServer("Environment", v378)
end)
local _ = nil
local _ = nil
v_u_53:SetupAnimations(v_u_2)
v_u_7.TargetFilter = workspace
v_u_12.RenderStepped:Connect(function()
    local v380 = v_u_23.SpinMove.Value
    local v381 = v_u_17 and v_u_17:FindFirstChild("BlockMinigame")
    if v381 then
        v381 = v_u_17.BlockMinigame.Active.Value
    end
    if v381 and (v_u_17 and v_u_17:FindFirstChild("BlockMinigame")) then
        local _ = v_u_17.BlockMinigame.Blocker.Value == v_u_2
    end
    if v380 then
        v_u_6.AutoRotate = false
        return
    elseif v381 then
        v_u_6.AutoRotate = false
    else
        v_u_6.AutoRotate = true
    end
end)
v35.OnClientEvent:Connect(function(p382, p383)
    if p382 == "Ragdoll" then
        OnDoll(p383)
        return
    end
    if p382 == "TakeDown" then
        v_u_6.PlatformStand = p383
        return
    end
    if p382 ~= "Celebrate" then
        ::l6::
        return
    end
    if not game:GetService("MarketplaceService"):UserOwnsGamePassAsync(v_u_1.UserId, 647137041) then
        return
    end
    local v384 = v_u_11:WaitForChild("Celebrations")
    local v385 = v384:GetChildren()
    local v386 = v385[math.random(1, #v385)]
    local v_u_387 = nil
    local v388, _ = pcall(function()
        v_u_387 = v_u_16:WaitForChild("Equipment"):WaitForChild("Extra"):WaitForChild("Emote"):FindFirstChild("Option")
    end)
    local v389 = v386.Name
    if v388 and v_u_387 then
        local v390 = v_u_387.Value
        if typeof(v390) == "string" then
            local v391 = v384:FindFirstChild(v_u_387.Value)
            if v391 then
                v389 = v391.Name
            else
                print("[Celebrate] Invalid or empty emote option:", v_u_387.Value)
            end
            ::l15::
            print("[Celebrate] Playing:", v389)
            task.wait(1)
            v_u_53:Play(v389, Enum.AnimationPriority.Action3)
            goto l6
        end
    end
    print("[Celebrate] Using default celebration due to missing or bad option.")
    goto l15
end)
local v_u_392 = false
local v_u_393 = nil
v42.OnClientEvent:Connect(function(p394)
    if p394[1] == "center" then
        if p394[2] then
            if v_u_392 then
                print("[Center Stance] Forced center stance is already active.")
            else
                v_u_392 = true
                print("[Center Stance] Forced center stance enabled.")
                v_u_393 = task.spawn(function()
                    print("[Center Stance] Stance thread started.")
                    while v_u_392 do
                        if not v_u_53:IsPlaying("C") then
                            v_u_53:Play("C", Enum.AnimationPriority.Action, true)
                        end
                        if not v_u_23.Stance.Value then
                            v_u_41:FireServer({ "Stance" })
                        end
                        v_u_12.Heartbeat:Wait()
                    end
                    v_u_255(false)
                    print("[Center Stance] Stance thread ended.")
                end)
            end
        end
        print("[Center Stance] Disabling forced center stance.")
        v_u_392 = false
        if v_u_393 then
            print("[Center Stance] Canceling stance thread.")
            task.cancel(v_u_393)
            v_u_393 = nil
            v_u_53:StopIfPlaying("C")
        end
    end
end)
