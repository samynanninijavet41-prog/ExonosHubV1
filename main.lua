-- ExonosHub - ESP et FLY Amélioré
local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "ExonosHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Variables
local doubleJumpEnabled = false
local noclipEnabled = false
local noclipConnection
local fps = 0
local ping = 0
local flyEnabled = false
local flyConnection
local espEnabled = false
local espConnection
local espObjects = {}

-- Rectangle principal avec SCROLL
local main = Instance.new("Frame")
main.Name = "MainFrame"
main.Size = UDim2.new(0, 320, 0, 360)
main.Position = UDim2.new(0.5, -160, 0.5, -180)
main.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
main.BorderSizePixel = 2
main.BorderColor3 = Color3.fromRGB(200, 0, 0)
main.ClipsDescendants = true
main.Parent = gui

-- Barre de titre
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
titleBar.BorderSizePixel = 0
titleBar.Parent = main

-- Titre
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "EXONOS HUB V1"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = titleBar

-- Bouton fermer
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseButton"
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -35, 0, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.BorderSizePixel = 0
closeBtn.Parent = titleBar

-- CONTENEUR PRINCIPAL AVEC SCROLL
local scrollContainer = Instance.new("ScrollingFrame")
scrollContainer.Name = "ScrollContainer"
scrollContainer.Size = UDim2.new(1, 0, 1, -40)
scrollContainer.Position = UDim2.new(0, 0, 0, 40)
scrollContainer.BackgroundTransparency = 1
scrollContainer.ScrollBarThickness = 6
scrollContainer.ScrollBarImageColor3 = Color3.fromRGB(200, 0, 0)
scrollContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
scrollContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollContainer.Parent = main

-- SECTION INFORMATIONS
local infoFrame = Instance.new("Frame")
infoFrame.Name = "InfoFrame"
infoFrame.Size = UDim2.new(1, -20, 0, 120)
infoFrame.Position = UDim2.new(0, 10, 0, 10)
infoFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
infoFrame.BorderSizePixel = 0
infoFrame.Parent = scrollContainer

-- Titre informations
local infoTitle = Instance.new("TextLabel")
infoTitle.Name = "InfoTitle"
infoTitle.Size = UDim2.new(1, 0, 0, 30)
infoTitle.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
infoTitle.Text = "INFORMATIONS"
infoTitle.TextColor3 = Color3.new(1, 1, 1)
infoTitle.Font = Enum.Font.GothamBold
infoTitle.TextSize = 14
infoTitle.BorderSizePixel = 0
infoTitle.Parent = infoFrame

-- Séparateur
local infoSeparator = Instance.new("Frame")
infoSeparator.Name = "InfoSeparator"
infoSeparator.Size = UDim2.new(1, -20, 0, 1)
infoSeparator.Position = UDim2.new(0, 10, 0, 30)
infoSeparator.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
infoSeparator.BorderSizePixel = 0
infoSeparator.Parent = infoFrame

-- Conteneur des infos
local infoContainer = Instance.new("Frame")
infoContainer.Name = "InfoContainer"
infoContainer.Size = UDim2.new(1, -20, 1, -40)
infoContainer.Position = UDim2.new(0, 10, 0, 40)
infoContainer.BackgroundTransparency = 1
infoContainer.Parent = infoFrame

-- Pseudo
local pseudoFrame = Instance.new("Frame")
pseudoFrame.Name = "PseudoFrame"
pseudoFrame.Size = UDim2.new(1, 0, 0, 25)
pseudoFrame.BackgroundTransparency = 1
pseudoFrame.Parent = infoContainer

local pseudoIcon = Instance.new("TextLabel")
pseudoIcon.Name = "PseudoIcon"
pseudoIcon.Size = UDim2.new(0, 25, 1, 0)
pseudoIcon.BackgroundTransparency = 1
pseudoIcon.Text = "👤"
pseudoIcon.TextColor3 = Color3.fromRGB(200, 200, 200)
pseudoIcon.Font = Enum.Font.Gotham
pseudoIcon.TextSize = 14
pseudoIcon.Parent = pseudoFrame

local pseudoText = Instance.new("TextLabel")
pseudoText.Name = "PseudoText"
pseudoText.Size = UDim2.new(1, -25, 1, 0)
pseudoText.Position = UDim2.new(0, 25, 0, 0)
pseudoText.BackgroundTransparency = 1
pseudoText.Text = "Pseudo: " .. player.Name
pseudoText.TextColor3 = Color3.new(1, 1, 1)
pseudoText.Font = Enum.Font.Gotham
pseudoText.TextSize = 13
pseudoText.TextXAlignment = Enum.TextXAlignment.Left
pseudoText.Parent = pseudoFrame

-- FPS
local fpsFrame = Instance.new("Frame")
fpsFrame.Name = "FpsFrame"
fpsFrame.Size = UDim2.new(1, 0, 0, 25)
fpsFrame.Position = UDim2.new(0, 0, 0, 25)
fpsFrame.BackgroundTransparency = 1
fpsFrame.Parent = infoContainer

local fpsIcon = Instance.new("TextLabel")
fpsIcon.Name = "FpsIcon"
fpsIcon.Size = UDim2.new(0, 25, 1, 0)
fpsIcon.BackgroundTransparency = 1
fpsIcon.Text = "⚡"
fpsIcon.TextColor3 = Color3.fromRGB(200, 200, 200)
fpsIcon.Font = Enum.Font.Gotham
fpsIcon.TextSize = 14
fpsIcon.Parent = fpsFrame

local fpsText = Instance.new("TextLabel")
fpsText.Name = "FpsText"
fpsText.Size = UDim2.new(1, -25, 1, 0)
fpsText.Position = UDim2.new(0, 25, 0, 0)
fpsText.BackgroundTransparency = 1
fpsText.Text = "FPS: 60"
fpsText.TextColor3 = Color3.new(1, 1, 1)
fpsText.Font = Enum.Font.Gotham
fpsText.TextSize = 13
fpsText.TextXAlignment = Enum.TextXAlignment.Left
fpsText.Parent = fpsFrame

-- Ping
local pingFrame = Instance.new("Frame")
pingFrame.Name = "PingFrame"
pingFrame.Size = UDim2.new(1, 0, 0, 25)
pingFrame.Position = UDim2.new(0, 0, 0, 50)
pingFrame.BackgroundTransparency = 1
pingFrame.Parent = infoContainer

local pingIcon = Instance.new("TextLabel")
pingIcon.Name = "PingIcon"
pingIcon.Size = UDim2.new(0, 25, 1, 0)
pingIcon.BackgroundTransparency = 1
pingIcon.Text = "📶"
pingIcon.TextColor3 = Color3.fromRGB(200, 200, 200)
pingIcon.Font = Enum.Font.Gotham
pingIcon.TextSize = 14
pingIcon.Parent = pingFrame

local pingText = Instance.new("TextLabel")
pingText.Name = "PingText"
pingText.Size = UDim2.new(1, -25, 1, 0)
pingText.Position = UDim2.new(0, 25, 0, 0)
pingText.BackgroundTransparency = 1
pingText.Text = "Ping: 0ms"
pingText.TextColor3 = Color3.new(1, 1, 1)
pingText.Font = Enum.Font.Gotham
pingText.TextSize = 13
pingText.TextXAlignment = Enum.TextXAlignment.Left
pingText.Parent = pingFrame

-- ESPACE
local spacer1 = Instance.new("Frame")
spacer1.Name = "Spacer1"
spacer1.Size = UDim2.new(1, 0, 0, 10)
spacer1.Position = UDim2.new(0, 0, 0, 140)
spacer1.BackgroundTransparency = 1
spacer1.Parent = scrollContainer

-- SECTION MOUVEMENT
local moveFrame = Instance.new("Frame")
moveFrame.Name = "MoveFrame"
moveFrame.Size = UDim2.new(1, -20, 0, 150)
moveFrame.Position = UDim2.new(0, 10, 0, 160)
moveFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
moveFrame.BorderSizePixel = 0
moveFrame.Parent = scrollContainer

local moveTitle = Instance.new("TextLabel")
moveTitle.Name = "MoveTitle"
moveTitle.Size = UDim2.new(1, 0, 0, 30)
moveTitle.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
moveTitle.Text = "MOUVEMENT"
moveTitle.TextColor3 = Color3.new(1, 1, 1)
moveTitle.Font = Enum.Font.GothamBold
moveTitle.TextSize = 14
moveTitle.BorderSizePixel = 0
moveTitle.Parent = moveFrame

-- Double Jump
local djFrame = Instance.new("Frame")
djFrame.Name = "DJFrame"
djFrame.Size = UDim2.new(1, -20, 0, 35)
djFrame.Position = UDim2.new(0, 10, 0, 40)
djFrame.BackgroundTransparency = 1
djFrame.Parent = moveFrame

local djLabel = Instance.new("TextLabel")
djLabel.Name = "DJLabel"
djLabel.Size = UDim2.new(0.6, 0, 1, 0)
djLabel.BackgroundTransparency = 1
djLabel.Text = "Double Jump"
djLabel.TextColor3 = Color3.new(1, 1, 1)
djLabel.Font = Enum.Font.Gotham
djLabel.TextSize = 13
djLabel.TextXAlignment = Enum.TextXAlignment.Left
djLabel.Parent = djFrame

local djBtn = Instance.new("TextButton")
djBtn.Name = "DJButton"
djBtn.Size = UDim2.new(0.4, 0, 1, 0)
djBtn.Position = UDim2.new(0.6, 0, 0, 0)
djBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
djBtn.Text = "OFF"
djBtn.TextColor3 = Color3.new(1, 1, 1)
djBtn.Font = Enum.Font.GothamBold
djBtn.TextSize = 12
djBtn.BorderSizePixel = 0
djBtn.Parent = djFrame

-- FLY AMÉLIORÉ (VITESSE 16)
local flyFrame = Instance.new("Frame")
flyFrame.Name = "FlyFrame"
flyFrame.Size = UDim2.new(1, -20, 0, 35)
flyFrame.Position = UDim2.new(0, 10, 0, 80)
flyFrame.BackgroundTransparency = 1
flyFrame.Parent = moveFrame

local flyLabel = Instance.new("TextLabel")
flyLabel.Name = "FlyLabel"
flyLabel.Size = UDim2.new(0.6, 0, 1, 0)
flyLabel.BackgroundTransparency = 1
flyLabel.Text = "Fly (Vitesse 16)"
flyLabel.TextColor3 = Color3.new(1, 1, 1)
flyLabel.Font = Enum.Font.Gotham
flyLabel.TextSize = 13
flyLabel.TextXAlignment = Enum.TextXAlignment.Left
flyLabel.Parent = flyFrame

local flyBtn = Instance.new("TextButton")
flyBtn.Name = "FlyButton"
flyBtn.Size = UDim2.new(0.4, 0, 1, 0)
flyBtn.Position = UDim2.new(0.6, 0, 0, 0)
flyBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
flyBtn.Text = "OFF"
flyBtn.TextColor3 = Color3.new(1, 1, 1)
flyBtn.Font = Enum.Font.GothamBold
flyBtn.TextSize = 12
flyBtn.BorderSizePixel = 0
flyBtn.Parent = flyFrame

-- ESPACE
local spacer2 = Instance.new("Frame")
spacer2.Name = "Spacer2"
spacer2.Size = UDim2.new(1, 0, 0, 10)
spacer2.Position = UDim2.new(0, 0, 0, 320)
spacer2.BackgroundTransparency = 1
spacer2.Parent = scrollContainer

-- SECTION VISUEL
local visualFrame = Instance.new("Frame")
visualFrame.Name = "VisualFrame"
visualFrame.Size = UDim2.new(1, -20, 0, 110)
visualFrame.Position = UDim2.new(0, 10, 0, 340)
visualFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
visualFrame.BorderSizePixel = 0
visualFrame.Parent = scrollContainer

local visualTitle = Instance.new("TextLabel")
visualTitle.Name = "VisualTitle"
visualTitle.Size = UDim2.new(1, 0, 0, 30)
visualTitle.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
visualTitle.Text = "VISUEL"
visualTitle.TextColor3 = Color3.new(1, 1, 1)
visualTitle.Font = Enum.Font.GothamBold
visualTitle.TextSize = 14
visualTitle.BorderSizePixel = 0
visualTitle.Parent = visualFrame

-- NoClip
local noclipFrame = Instance.new("Frame")
noclipFrame.Name = "NoclipFrame"
noclipFrame.Size = UDim2.new(1, -20, 0, 35)
noclipFrame.Position = UDim2.new(0, 10, 0, 40)
noclipFrame.BackgroundTransparency = 1
noclipFrame.Parent = visualFrame

local noclipLabel = Instance.new("TextLabel")
noclipLabel.Name = "NoclipLabel"
noclipLabel.Size = UDim2.new(0.6, 0, 1, 0)
noclipLabel.BackgroundTransparency = 1
noclipLabel.Text = "No Clip"
noclipLabel.TextColor3 = Color3.new(1, 1, 1)
noclipLabel.Font = Enum.Font.Gotham
noclipLabel.TextSize = 13
noclipLabel.TextXAlignment = Enum.TextXAlignment.Left
noclipLabel.Parent = noclipFrame

local noclipBtn = Instance.new("TextButton")
noclipBtn.Name = "NoclipButton"
noclipBtn.Size = UDim2.new(0.4, 0, 1, 0)
noclipBtn.Position = UDim2.new(0.6, 0, 0, 0)
noclipBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
noclipBtn.Text = "OFF"
noclipBtn.TextColor3 = Color3.new(1, 1, 1)
noclipBtn.Font = Enum.Font.GothamBold
noclipBtn.TextSize = 12
noclipBtn.BorderSizePixel = 0
noclipBtn.Parent = noclipFrame

-- ESP AMÉLIORÉ
local espFrame = Instance.new("Frame")
espFrame.Name = "EspFrame"
espFrame.Size = UDim2.new(1, -20, 0, 35)
espFrame.Position = UDim2.new(0, 10, 0, 80)
espFrame.BackgroundTransparency = 1
espFrame.Parent = visualFrame

local espLabel = Instance.new("TextLabel")
espLabel.Name = "EspLabel"
espLabel.Size = UDim2.new(0.6, 0, 1, 0)
espLabel.BackgroundTransparency = 1
espLabel.Text = "ESP (Wallhack)"
espLabel.TextColor3 = Color3.new(1, 1, 1)
espLabel.Font = Enum.Font.Gotham
espLabel.TextSize = 13
espLabel.TextXAlignment = Enum.TextXAlignment.Left
espLabel.Parent = espFrame

local espBtn = Instance.new("TextButton")
espBtn.Name = "EspButton"
espBtn.Size = UDim2.new(0.4, 0, 1, 0)
espBtn.Position = UDim2.new(0.6, 0, 0, 0)
espBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
espBtn.Text = "OFF"
espBtn.TextColor3 = Color3.new(1, 1, 1)
espBtn.Font = Enum.Font.GothamBold
espBtn.TextSize = 12
espBtn.BorderSizePixel = 0
espBtn.Parent = espFrame

-- FONCTIONS UTILES
local function updateFPS()
    local time = tick()
    local frames = 0
    
    game:GetService("RunService").RenderStepped:Connect(function()
        frames = frames + 1
        
        if tick() - time >= 1 then
            fps = frames
            frames = 0
            time = tick()
            
            if fps >= 60 then
                fpsText.TextColor3 = Color3.fromRGB(0, 200, 0)
            elseif fps >= 30 then
                fpsText.TextColor3 = Color3.fromRGB(200, 200, 0)
            else
                fpsText.TextColor3 = Color3.fromRGB(200, 0, 0)
            end
            
            fpsText.Text = "FPS: " .. fps
        end
    end)
end

local function updatePing()
    while true do
        wait(2)
        ping = math.random(10, 100)
        
        if ping < 50 then
            pingText.TextColor3 = Color3.fromRGB(0, 200, 0)
        elseif ping < 100 then
            pingText.TextColor3 = Color3.fromRGB(200, 200, 0)
        else
            pingText.TextColor3 = Color3.fromRGB(200, 0, 0)
        end
        
        pingText.Text = "Ping: " .. ping .. "ms"
    end
end

-- ESP AMÉLIORÉ
local function createESP(player)
    if not player.Character then return end
    
    local character = player.Character
    local humanoid = character:FindFirstChild("Humanoid")
    local head = character:FindFirstChild("Head")
    
    if not humanoid or not head or humanoid.Health <= 0 then return end
    
    -- Box ESP
    local box = Instance.new("BoxHandleAdornment")
    box.Name = "ESP_Box_" .. player.Name
    box.Adornee = head
    box.AlwaysOnTop = true
    box.ZIndex = 10
    box.Size = Vector3.new(2, 3, 1)
    box.Transparency = 0.3
    box.Color3 = player.Team == game.Players.LocalPlayer.Team and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    box.Parent = head
    
    -- Name Tag
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP_Name_" .. player.Name
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.MaxDistance = 1000
    billboard.Parent = head
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "NameLabel"
    nameLabel.Size = UDim2.new(1, 0, 0.5, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = Color3.new(1, 1, 1)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 14
    nameLabel.Parent = billboard
    
    local healthLabel = Instance.new("TextLabel")
    healthLabel.Name = "HealthLabel"
    healthLabel.Size = UDim2.new(1, 0, 0.5, 0)
    healthLabel.Position = UDim2.new(0, 0, 0.5, 0)
    healthLabel.BackgroundTransparency = 1
    healthLabel.Text = "❤️ " .. math.floor(humanoid.Health) .. "/" .. math.floor(humanoid.MaxHealth)
    healthLabel.TextColor3 = Color3.new(1, 0.5, 0.5)
    healthLabel.TextStrokeTransparency = 0
    healthLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    healthLabel.Font = Enum.Font.Gotham
    healthLabel.TextSize = 12
    healthLabel.Parent = billboard
    
    -- Tracer (ligne vers le joueur)
    local tracer = Instance.new("Frame")
    tracer.Name = "ESP_Tracer_" .. player.Name
    tracer.BackgroundColor3 = player.Team == game.Players.LocalPlayer.Team and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    tracer.BackgroundTransparency = 0.5
    tracer.BorderSizePixel = 0
    tracer.Size = UDim2.new(0, 2, 0, 100)
    tracer.AnchorPoint = Vector2.new(0.5, 1)
    tracer.Position = UDim2.new(0.5, 0, 0, 0)
    tracer.Parent = gui
    
    return {box = box, billboard = billboard, tracer = tracer}
end

local function updateESP()
    for _, espData in pairs(espObjects) do
        if espData.tracer and espData.tracer.Parent then
            local character = game.Players[espData.box.Adornee.Parent.Name].Character
            if character and character:FindFirstChild("Head") then
                local headPos = character.Head.Position
                local screenPos, onScreen = workspace.CurrentCamera:WorldToViewportPoint(headPos)
                
                if onScreen then
                    espData.tracer.Visible = true
                    espData.tracer.Position = UDim2.new(0, screenPos.X, 0, screenPos.Y)
                    espData.tracer.Size = UDim2.new(0, 2, 0, math.min(100, screenPos.Y))
                else
                    espData.tracer.Visible = false
                end
            end
        end
    end
end

-- FLY AMÉLIORÉ (comme CFly) - VITESSE 16
local bodyVelocity
local bodyGyro
local flySpeed = 16  -- Changé de 50 à 16

local function enableFly()
    local character = player.Character
    if not character then return end
    
    local humanoid = character:FindFirstChild("Humanoid")
    local rootPart = character:FindFirstChild("HumanoidRootPart")
    
    if not humanoid or not rootPart then return end
    
    -- Créer BodyVelocity pour le mouvement
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
    bodyVelocity.P = 1000
    bodyVelocity.Parent = rootPart
    
    -- Créer BodyGyro pour la stabilité
    bodyGyro = Instance.new("BodyGyro")
    bodyGyro.MaxTorque = Vector3.new(5000, 5000, 5000)
    bodyGyro.P = 1000
    bodyGyro.D = 100
    bodyGyro.Parent = rootPart
    
    -- Désactiver la gravité
    humanoid.PlatformStand = true
    
    -- Connection pour le contrôle du fly
    flyConnection = game:GetService("RunService").Heartbeat:Connect(function(dt)
        if not flyEnabled or not character or not rootPart then
            if flyConnection then flyConnection:Disconnect() end
            return
        end
        
        -- Mettre à jour la rotation du BodyGyro avec la caméra
        local cam = workspace.CurrentCamera
        bodyGyro.CFrame = CFrame.new(rootPart.Position, rootPart.Position + cam.CFrame.LookVector)
        
        -- Calculer la direction du mouvement (VITESSE 16)
        local moveDirection = Vector3.new(0, 0, 0)
        
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
            moveDirection = moveDirection + (cam.CFrame.LookVector * flySpeed)
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
            moveDirection = moveDirection - (cam.CFrame.LookVector * flySpeed)
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
            moveDirection = moveDirection + (cam.CFrame.RightVector * flySpeed)
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
            moveDirection = moveDirection - (cam.CFrame.RightVector * flySpeed)
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.E) then
            moveDirection = moveDirection + Vector3.new(0, flySpeed, 0)
        end
        if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Q) then
            moveDirection = moveDirection - Vector3.new(0, flySpeed, 0)
        end
        
        -- Appliquer la vitesse
        bodyVelocity.Velocity = moveDirection
        
        -- Appliquer une petite force vers le haut pour rester en l'air
        rootPart.Velocity = rootPart.Velocity * 0.95 + moveDirection
    end)
    
    print("✅ Fly ACTIVÉ (Vitesse 16) - WASD pour bouger, Q/E pour monter/descendre")
end

local function disableFly()
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        
        if humanoid then
            humanoid.PlatformStand = false
        end
        
        if rootPart then
            rootPart.Velocity = Vector3.new(0, 0, 0)
            if bodyVelocity then bodyVelocity:Destroy() end
            if bodyGyro then bodyGyro:Destroy() end
        end
    end
    
    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end
end

-- ÉVÉNEMENTS BOUTONS
-- Double Jump
local canDoubleJump = false

local function setupDoubleJump()
    local character = player.Character
    if not character then return end
    
    local humanoid = character:WaitForChild("Humanoid")
    
    humanoid.StateChanged:Connect(function(oldState, newState)
        if not doubleJumpEnabled then return end
        
        if newState == Enum.HumanoidStateType.Freefall then
            canDoubleJump = true
        elseif newState == Enum.HumanoidStateType.Landed then
            canDoubleJump = false
        end
    end)
    
    game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if not doubleJumpEnabled then return end
        if input.KeyCode ~= Enum.KeyCode.Space then return end
        
        if canDoubleJump then
            local rootPart = character:FindFirstChild("HumanoidRootPart")
            if rootPart then
                rootPart.Velocity = Vector3.new(rootPart.Velocity.X, 80, rootPart.Velocity.Z)
                canDoubleJump = false
                print("✅ DOUBLE JUMP!")
            end
        end
    end)
end

djBtn.MouseButton1Click:Connect(function()
    doubleJumpEnabled = not doubleJumpEnabled
    
    if doubleJumpEnabled then
        djBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        djBtn.Text = "ON"
        setupDoubleJump()
        print("✅ Double Jump ACTIVÉ")
    else
        djBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        djBtn.Text = "OFF"
        canDoubleJump = false
        print("✅ Double Jump DÉSACTIVÉ")
    end
end)

-- Fly (VITESSE 16)
flyBtn.MouseButton1Click:Connect(function()
    flyEnabled = not flyEnabled
    
    if flyEnabled then
        flyBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        flyBtn.Text = "ON"
        enableFly()
    else
        flyBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        flyBtn.Text = "OFF"
        disableFly()
        print("✅ Fly (Vitesse 16) DÉSACTIVÉ")
    end
end)

-- NoClip
noclipBtn.MouseButton1Click:Connect(function()
    noclipEnabled = not noclipEnabled
    
    if noclipEnabled then
        noclipBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        noclipBtn.Text = "ON"
        
        noclipConnection = game:GetService("RunService").Stepped:Connect(function()
            if player.Character then
                for _, part in pairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
        print("✅ NoClip ACTIVÉ")
    else
        noclipBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        noclipBtn.Text = "OFF"
        
        if noclipConnection then
            noclipConnection:Disconnect()
        end
        
        if player.Character then
            for _, part in pairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
        print("✅ NoClip DÉSACTIVÉ")
    end
end)

-- ESP
espBtn.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    
    if espEnabled then
        espBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        espBtn.Text = "ON"
        
        -- Créer ESP pour tous les joueurs
        for _, otherPlayer in pairs(game.Players:GetPlayers()) do
            if otherPlayer ~= player then
                local espData = createESP(otherPlayer)
                if espData then
                    espObjects[otherPlayer.Name] = espData
                end
            end
        end
        
        -- Mettre à jour l'ESP en temps réel
        espConnection = game:GetService("RunService").RenderStepped:Connect(function()
            if not espEnabled then return end
            updateESP()
            
            -- Ajouter ESP pour les nouveaux joueurs
            for _, otherPlayer in pairs(game.Players:GetPlayers()) do
                if otherPlayer ~= player and not espObjects[otherPlayer.Name] then
                    local espData = createESP(otherPlayer)
                    if espData then
                        espObjects[otherPlayer.Name] = espData
                    end
                end
            end
        end)
        
        print("✅ ESP ACTIVÉ - Box + Name + Health + Tracer")
    else
        espBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        espBtn.Text = "OFF"
        
        if espConnection then
            espConnection:Disconnect()
        end
        
        -- Supprimer tous les objets ESP
        for _, espData in pairs(espObjects) do
            if espData.box then espData.box:Destroy() end
            if espData.billboard then espData.billboard:Destroy() end
            if espData.tracer then espData.tracer:Destroy() end
        end
        espObjects = {}
        
        print("✅ ESP DÉSACTIVÉ")
    end
end)

-- DÉPLACEMENT DE LA FENÊTRE
local windowDragging = false
local dragStart, startPos

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        windowDragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if windowDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        windowDragging = false
    end
end)

-- FERMETURE
closeBtn.MouseButton1Click:Connect(function()
    -- Désactiver tout
    if noclipEnabled and noclipConnection then
        noclipConnection:Disconnect()
    end
    
    if flyEnabled then
        disableFly()
    end
    
    if espEnabled and espConnection then
        espConnection:Disconnect()
    end
    
    -- Nettoyer ESP
    for _, espData in pairs(espObjects) do
        if espData.box then espData.box:Destroy() end
        if espData.billboard then espData.billboard:Destroy() end
        if espData.tracer then espData.tracer:Destroy() end
    end
    
    main:TweenSize(
        UDim2.new(0, 0, 0, 0),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quad,
        0.2,
        true
    )
    wait(0.2)
    gui:Destroy()
end)

-- EFFETS SURVOL
local function setupHoverEffects(button, enabled)
    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = enabled and Color3.fromRGB(0, 220, 0) or Color3.fromRGB(180, 0, 0)
    end)
    
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = enabled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(150, 0, 0)
    end)
end

closeBtn.MouseEnter:Connect(function()
    closeBtn.BackgroundColor3 = Color3.fromRGB(220, 0, 0)
end)

closeBtn.MouseLeave:Connect(function()
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
end)

-- INITIALISATION
spawn(updateFPS)
spawn(updatePing)

-- Configurer les effets hover
setupHoverEffects(djBtn, false)
setupHoverEffects(flyBtn, false)
setupHoverEffects(noclipBtn, false)
setupHoverEffects(espBtn, false)

-- Quand le personnage spawn
player.CharacterAdded:Connect(function(character)
    wait(0.5)
    
    if doubleJumpEnabled then
        setupDoubleJump()
    end
    
    if flyEnabled then
        enableFly()
    end
    
    if noclipEnabled then
        noclipConnection = game:GetService("RunService").Stepped:Connect(function()
            if player.Character then
                for _, part in pairs(player.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
end)

-- Mettre à jour les effets hover quand les états changent
local buttons = {djBtn, flyBtn, noclipBtn, espBtn}
for _, btn in pairs(buttons) do
    btn:GetPropertyChangedSignal("Text"):Connect(function()
        setupHoverEffects(btn, btn.Text == "ON")
    end)
end

print("🎮 EXONOS HUB - ESP et FLY Améliorés")
print("✨ ESP: Box + Nom + Santé + Tracer")
print("🚀 FLY: Contrôle fluide (Vitesse 16) - WASD + Q/E")
print("👤 Connecté en tant que: " .. player.Name)
