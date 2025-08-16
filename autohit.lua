local lp = game.Players.LocalPlayer
local hrp
local players = game.Players
local rs = game:GetService("RunService")
local screengui = Instance.new("ScreenGui")

screengui.Parent = lp.PlayerGui
screengui.ResetOnSpawn = false

lp.CharacterAdded:Connect(function()
    hrp = lp.Character:WaitForChild("HumanoidRootPart")
    print("r87us - found hrp when char added")
end)

if hrp == nil then
    hrp = lp.Character:WaitForChild("HumanoidRootPart")
    print("r87us - found hrp after char added")
end

function makeGui()
    local back = Instance.new("Frame")
    back.Size = UDim2.new(0, 400, 0, 200)
    back.Position = UDim2.new(0.8, 0, 0.1, 0)
    back.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
    back.Active = true
    back.Draggable = true
    back.Parent = screengui

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(0, 300, 0, 30)
    text.Position = UDim2.new(0.5, -150, 0, 10)
    text.BackgroundTransparency = 1
    text.TextScaled = true
    text.Text = "r87us autohit"
    text.TextColor3 = Color3.new(0.9, 0.9, 0.9)
    text.Parent = back

    local butt = Instance.new("TextButton")
    butt.Size = UDim2.new(0, 300, 0, 150)
    butt.Position = UDim2.new(0.5, -150, 0, 40)
    butt.BackgroundColor3 = Color3.new(0.9, 0, 0)
    butt.Text = "Click to enable auto hit"
    butt.Parent = back

    local isautohitting = false
    local aut

    butt.Activated:Connect(function()
        local items = lp.Backpack:GetChildren() 

        if not isautohitting then
            isautohitting = true
            butt.Text = "Click to stop autohitting"
            butt.BackgroundColor3 = Color3.new(0, 0.9, 0)

            local closestp
            local distc = math.huge

            aut = rs.RenderStepped:Connect(function()
                closestp = nil
                distc = math.huge

                for i, player in pairs(players:GetChildren()) do
                    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        if player ~= lp then
                            local dist = (hrp.CFrame.Position - player.Character.HumanoidRootPart.CFrame.Position).Magnitude
                            local dir = (hrp.CFrame.Position - player.Character.HumanoidRootPart.CFrame.Position).Unit

                            if dist < distc then
                                distc = dist
                                closestp = player
                            end
                        end
                    end
                end

                if distc < 9 then
                    local xz = Vector3.new(closestp.Character.HumanoidRootPart.Position.X, hrp.Position.Y, closestp.Character.HumanoidRootPart.Position.Z)

                    hrp.CFrame = CFrame.lookAt(hrp.Position, xz)

                    local sword = lp.Character:FindFirstChildOfClass("Tool")
                    if sword ~= nil then
                        sword:Activate()
                    end
                end
            end)
        else
            isautohitting = false
            butt.BackgroundColor3 = Color3.new(0.9, 0, 0)
            butt.Text = "Click to enable auto hit"
            if aut then
                aut:Disconnect()
            end
        end
    end)
end

makeGui()
