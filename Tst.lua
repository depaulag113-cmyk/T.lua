-- Criando a Interface (GUI)
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local PosLabel = Instance.new("TextLabel")
local DistLabel = Instance.new("TextLabel")
local ResetBtn = Instance.new("TextButton")

-- Configurações visuais
ScreenGui.Parent = game.CoreGui
MainFrame.Name = "MedidorFuturi"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.Position = UDim2.new(0.5, -100, 0.5, -75)
MainFrame.Size = UDim2.new(0, 200, 0, 150)
MainFrame.Active = true
MainFrame.Draggable = true -- Torna o menu móvel

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Text = "FUTURE HUB - MEDIDOR"
Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Title.TextColor3 = Color3.new(1, 1, 1)

PosLabel.Parent = MainFrame
PosLabel.Position = UDim2.new(0, 10, 0, 40)
PosLabel.Size = UDim2.new(0, 180, 0, 30)
PosLabel.Text = "Coords: 0, 0, 0"
PosLabel.TextColor3 = Color3.new(1, 1, 1)

DistLabel.Parent = MainFrame
DistLabel.Position = UDim2.new(0, 10, 0, 70)
DistLabel.Size = UDim2.new(0, 180, 0, 30)
DistLabel.Text = "Distância: 0"
DistLabel.TextColor3 = Color3.fromRGB(0, 255, 0)

ResetBtn.Parent = MainFrame
ResetBtn.Position = UDim2.new(0, 25, 0, 110)
ResetBtn.Size = UDim2.new(0, 150, 0, 30)
ResetBtn.Text = "DEFINIR PONTO A"
ResetBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
ResetBtn.TextColor3 = Color3.new(1, 1, 1)

-- Lógica do Script
local pontoA = nil
local player = game.Players.LocalPlayer

ResetBtn.MouseButton1Click:Connect(function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        pontoA = player.Character.HumanoidRootPart.Position
        ResetBtn.Text = "PONTO A DEFINIDO!"
        wait(1)
        ResetBtn.Text = "RESETAR PONTO A"
    end
end)

game:GetService("RunService").RenderStepped:Connect(function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local pos = player.Character.HumanoidRootPart.Position
        
        -- Atualiza Coordenadas
        PosLabel.Text = string.format("X: %.1f | Y: %.1f | Z: %.1f", pos.X, pos.Y, pos.Z)
        
        -- Atualiza Distância (Cálculo Vetorial)
        if pontoA then
            local distancia = (pos - pontoA).Magnitude
            DistLabel.Text = string.format("Distância: %.1f studs", distancia)
        end
    end
end)
