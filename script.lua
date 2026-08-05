-- Delta Mobile GUI - Bordes Blancos Sólidos con Efecto Parpadeo Suave (Bucle) + Selector Cabeza/Torso (ESP Optimizado sin Lag)
local KEY_CORRECTA = "MainteoGamerJHS" -- <-- CAMBIA TU CLAVE AQUÍ

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local SoundService = game:GetService("SoundService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

LocalPlayer.CharacterAdded:Connect(function(newChar)
    Character = newChar
    Humanoid = Character:WaitForChild("Humanoid")
    RootPart = Character:WaitForChild("HumanoidRootPart")
end)

-- Función para reproducir efectos de sonido del sistema
local function reproducirSonido(soundId, volumen)
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. tostring(soundId)
    sound.Volume = volumen or 1
    sound.Parent = SoundService
    sound:Play()
    sound.Ended:Connect(function()
        sound:Destroy()
    end)
end

-- Limpiar cualquier interfaz previa para evitar duplicados
if LocalPlayer.PlayerGui:FindFirstChild("GamerJhsGui") then
    LocalPlayer.PlayerGui.GamerJhsGui:Destroy()
end
if gethui then
    for _, gui in ipairs(gethui():GetChildren()) do
        if gui.Name == "GamerJhsGui" then
            gui:Destroy()
        end
    end
end

-- Tablas para almacenar elementos activos
local uiStrokesActivos = {}

-- Bucle global para hacer parpadear todos los UIStroke con una transición suave y continua
task.spawn(function()
    while true do
        local tiempoTransicion = 1.2
        local elapsed = 0
        while elapsed < tiempoTransicion do
            local dt = task.wait()
            elapsed = elapsed + dt
            local alpha = elapsed / tiempoTransicion
            local colorActual = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(40, 40, 40), alpha)
            for _, stroke in ipairs(uiStrokesActivos) do
                if stroke and stroke.Parent then
                    stroke.Color = colorActual
                end
            end
        end

        elapsed = 0
        while elapsed < tiempoTransicion do
            local dt = task.wait()
            elapsed = elapsed + dt
            local alpha = elapsed / tiempoTransicion
            local colorActual = Color3.fromRGB(40, 40, 40):Lerp(Color3.fromRGB(255, 255, 255), alpha)
            for _, stroke in ipairs(uiStrokesActivos) do
                if stroke and stroke.Parent then
                    stroke.Color = colorActual
                end
            end
        end
    end
end)

-- Función auxiliar para aplicar un borde dinámico que parpadea
local function aplicarBordeGradiente(parentObject)
    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2
    stroke.Color = Color3.fromRGB(255, 255, 255)
    stroke.Transparency = 0
    stroke.Parent = parentObject
    table.insert(uiStrokesActivos, stroke)
    return stroke
end

---------------------------------------------------------
-- CONTENEDOR PRINCIPAL DE LA GUI
---------------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GamerJhsGui"
ScreenGui.ResetOnSpawn = false

if gethui then
    ScreenGui.Parent = gethui()
elseif syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
else
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

reproducirSonido(9060731422, 1)

---------------------------------------------------------
-- 1. MENÚ DE CLAVE
---------------------------------------------------------
local intentosRestantes = 5
local estaBloqueado = false

local KeyFrame = Instance.new("Frame")
KeyFrame.Name = "KeyFrame"
KeyFrame.Size = UDim2.new(0, 260, 0, 195)
KeyFrame.Position = UDim2.new(0.5, -130, 0.4, -97.5)
KeyFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
KeyFrame.BackgroundTransparency = 0.25
KeyFrame.BorderSizePixel = 0
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = ScreenGui

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 14)
KeyCorner.Parent = KeyFrame

aplicarBordeGradiente(KeyFrame)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.BackgroundTransparency = 1
KeyTitle.Text = "GAMERJHS - LOGIN"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 13
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.Parent = KeyFrame

local IntentosLabel = Instance.new("TextLabel")
IntentosLabel.Size = UDim2.new(1, 0, 0, 20)
IntentosLabel.Position = UDim2.new(0, 0, 0, 32)
IntentosLabel.BackgroundTransparency = 1
IntentosLabel.Text = "Intentos restantes: 5"
IntentosLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
IntentosLabel.TextSize = 10
IntentosLabel.Font = Enum.Font.GothamMedium
IntentosLabel.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.85, 0, 0, 40)
KeyInput.Position = UDim2.new(0.075, 0, 0.39, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
KeyInput.BackgroundTransparency = 0.3
KeyInput.PlaceholderText = "Introduce la clave..."
KeyInput.Text = ""
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 170)
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 13
KeyInput.Parent = KeyFrame

local KeyInputCorner = Instance.new("UICorner")
KeyInputCorner.CornerRadius = UDim.new(0, 8)
KeyInputCorner.Parent = KeyInput

aplicarBordeGradiente(KeyInput)

local BtnSubmitKey = Instance.new("TextButton")
BtnSubmitKey.Size = UDim2.new(0.85, 0, 0, 40)
BtnSubmitKey.Position = UDim2.new(0.075, 0, 0.72, 0)
BtnSubmitKey.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
BtnSubmitKey.BackgroundTransparency = 0.1
BtnSubmitKey.Text = "Verificar Clave"
BtnSubmitKey.TextColor3 = Color3.fromRGB(0, 0, 0)
BtnSubmitKey.Font = Enum.Font.GothamBold
BtnSubmitKey.TextSize = 13
BtnSubmitKey.Parent = KeyFrame

local BtnKeyCorner = Instance.new("UICorner")
BtnKeyCorner.CornerRadius = UDim.new(0, 8)
BtnKeyCorner.Parent = BtnSubmitKey

---------------------------------------------------------
-- 2. MENÚ PRINCIPAL Y LÓGICA DE HACKS
---------------------------------------------------------
local infiniteJumpEnabled = false
local noclipEnabled = false
local espEnabled = false
local aimbotEnabled = false
local wallCheckEnabled = false
local killCheckEnabled = true
local flying = false
local antiFlingEnabled = false
local currentSpeed = 16
local speedHackEnabled = false
local tpToolEnabled = false
local fovRadius = 120
local flyUp = false
local flyDown = false

local aimbotTargetMode = "Head"
local stretchFovValue = 70

local attachPermanentEnabled = false
local attachedPlayer = nil
local originalPositionCFrame = nil

local attachBackEnabled = false
local attachedBackPlayer = nil
local originalBackPositionCFrame = nil

-- Variables para Nuevas Funciones (Espectear y Pegar a la Cabeza)
local espectearEnabled = false
local espectearPlayer = nil

local attachHeadEnabled = false
local attachedHeadPlayer = nil
local originalHeadPositionCFrame = nil

local floatEnabled = false
local floatPart = nil

local hitboxEnabled = false
local hitboxSize = 5
local originalSizes = {}

local noCooldownEnabled = false
local jumpPowerCustom = 50
local jumpPowerEnabled = false
local selectedPlayer = nil

local function CargarMenuHacks()
    KeyFrame:Destroy()

    local ToggleMenuBtn = Instance.new("TextButton")
    ToggleMenuBtn.Size = UDim2.new(0, 48, 0, 48)
    ToggleMenuBtn.Position = UDim2.new(0.03, 0, 0.15, 0)
    ToggleMenuBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    ToggleMenuBtn.BackgroundTransparency = 0.3
    ToggleMenuBtn.Text = "⚙"
    ToggleMenuBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    ToggleMenuBtn.Font = Enum.Font.GothamBold
    ToggleMenuBtn.TextSize = 20
    ToggleMenuBtn.Active = true
    ToggleMenuBtn.Draggable = true
    ToggleMenuBtn.Parent = ScreenGui

    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(1, 0)
    ToggleCorner.Parent = ToggleMenuBtn

    aplicarBordeGradiente(ToggleMenuBtn)

    local MainFrame = Instance.new("ScrollingFrame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 520, 0, 320)
    MainFrame.Position = UDim2.new(0.5, -260, 0.5, -160)
    MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    MainFrame.BackgroundTransparency = 0.25
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.CanvasSize = UDim2.new(0, 0, 0, 1150)
    MainFrame.ScrollBarThickness = 6
    MainFrame.Parent = ScreenGui

    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 14)
    FrameCorner.Parent = MainFrame

    aplicarBordeGradiente(MainFrame)

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(0.7, 0, 0, 40)
    Title.Position = UDim2.new(0.03, 0, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = "GAMERJHS - PANEL ANCHO"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 14
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = MainFrame

    local MinimizeBtn = Instance.new("TextButton")
    MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
    MinimizeBtn.Position = UDim2.new(0.9, 0, 0, 6)
    MinimizeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    MinimizeBtn.BackgroundTransparency = 0.3
    MinimizeBtn.Text = "—"
    MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    MinimizeBtn.Font = Enum.Font.GothamBold
    MinimizeBtn.TextSize = 12
    MinimizeBtn.Parent = MainFrame

    local MinCorner = Instance.new("UICorner")
    MinCorner.CornerRadius = UDim.new(0, 6)
    MinCorner.Parent = MinimizeBtn

    aplicarBordeGradiente(MinimizeBtn)

    local minimized = false
    MinimizeBtn.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        minimized = not minimized
        if minimized then
            MinimizeBtn.Text = "+"
            MainFrame.Size = UDim2.new(0, 520, 0, 45)
            MainFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
            for _, child in ipairs(MainFrame:GetChildren()) do
                if child:IsA("GuiObject") and child ~= Title and child ~= MinimizeBtn and child ~= FrameCorner then
                    child.Visible = false
                end
            end
        else
            MinimizeBtn.Text = "—"
            MainFrame.Size = UDim2.new(0, 520, 0, 320)
            MainFrame.CanvasSize = UDim2.new(0, 0, 0, 1150)
            for _, child in ipairs(MainFrame:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.Visible = true
                end
            end
        end
    end)

    ToggleMenuBtn.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        MainFrame.Visible = not MainFrame.Visible
    end)

    local function createGridButton(text, posX, posY)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 230, 0, 34)
        btn.Position = UDim2.new(0, posX, 0, posY)
        btn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
        btn.BackgroundTransparency = 0.3
        btn.TextColor3 = Color3.fromRGB(220, 220, 240)
        btn.Text = text .. " [OFF]"
        btn.Font = Enum.Font.GothamMedium
        btn.TextSize = 11
        btn.Parent = MainFrame
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 8)
        btnCorner.Parent = btn

        aplicarBordeGradiente(btn)
        
        btn.MouseButton1Click:Connect(function()
            reproducirSonido(4590657391, 0.5)
        end)
        
        return btn
    end

    local btnJump = createGridButton("Salto Infinito", 15, 45)
    local btnSuperJump = createGridButton("Super Salto", 275, 45)

    local JumpLabel = Instance.new("TextLabel")
    JumpLabel.Size = UDim2.new(0, 230, 0, 16)
    JumpLabel.Position = UDim2.new(0, 275, 0, 82)
    JumpLabel.BackgroundTransparency = 1
    JumpLabel.Text = "Poder de Salto: 50"
    JumpLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    JumpLabel.Font = Enum.Font.GothamBold
    JumpLabel.TextSize = 10
    JumpLabel.Parent = MainFrame

    local btnJumpDown = Instance.new("TextButton")
    btnJumpDown.Size = UDim2.new(0, 110, 0, 22)
    btnJumpDown.Position = UDim2.new(0, 275, 0, 101)
    btnJumpDown.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnJumpDown.BackgroundTransparency = 0.3
    btnJumpDown.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnJumpDown.Text = "Salto -"
    btnJumpDown.Font = Enum.Font.GothamBold
    btnJumpDown.TextSize = 10
    btnJumpDown.Parent = MainFrame
    Instance.new("UICorner", btnJumpDown).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnJumpDown)

    local btnJumpUp = Instance.new("TextButton")
    btnJumpUp.Size = UDim2.new(0, 110, 0, 22)
    btnJumpUp.Position = UDim2.new(0, 395, 0, 101)
    btnJumpUp.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnJumpUp.BackgroundTransparency = 0.3
    btnJumpUp.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnJumpUp.Text = "Salto +"
    btnJumpUp.Font = Enum.Font.GothamBold
    btnJumpUp.TextSize = 10
    btnJumpUp.Parent = MainFrame
    Instance.new("UICorner", btnJumpUp).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnJumpUp)

    local btnNoclip = createGridButton("Noclip", 15, 130)
    local btnAntiFling = createGridButton("Anti-Fling", 275, 130)
    local btnTpTool = createGridButton("TP Tool", 15, 175)
    local btnSpeedHack = createGridButton("Speed Hack", 275, 175)

    local SpeedLabel = Instance.new("TextLabel")
    SpeedLabel.Size = UDim2.new(0, 230, 0, 16)
    SpeedLabel.Position = UDim2.new(0, 275, 0, 212)
    SpeedLabel.BackgroundTransparency = 1
    SpeedLabel.Text = "Velocidad: 16"
    SpeedLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    SpeedLabel.Font = Enum.Font.GothamBold
    SpeedLabel.TextSize = 10
    SpeedLabel.Parent = MainFrame

    local btnSpeedDown = Instance.new("TextButton")
    btnSpeedDown.Size = UDim2.new(0, 110, 0, 22)
    btnSpeedDown.Position = UDim2.new(0, 275, 0, 231)
    btnSpeedDown.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnSpeedDown.BackgroundTransparency = 0.3
    btnSpeedDown.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnSpeedDown.Text = "Vel -"
    btnSpeedDown.Font = Enum.Font.GothamBold
    btnSpeedDown.TextSize = 10
    btnSpeedDown.Parent = MainFrame
    Instance.new("UICorner", btnSpeedDown).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnSpeedDown)

    local btnSpeedUp = Instance.new("TextButton")
    btnSpeedUp.Size = UDim2.new(0, 110, 0, 22)
    btnSpeedUp.Position = UDim2.new(0, 395, 0, 231)
    btnSpeedUp.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnSpeedUp.BackgroundTransparency = 0.3
    btnSpeedUp.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnSpeedUp.Text = "Vel +"
    btnSpeedUp.Font = Enum.Font.GothamBold
    btnSpeedUp.TextSize = 10
    btnSpeedUp.Parent = MainFrame
    Instance.new("UICorner", btnSpeedUp).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnSpeedUp)

    local btnNoCooldown = createGridButton("No Cooldown", 15, 260)
    local btnEsp = createGridButton("ESP Jugadores", 275, 260)
    local btnAimbot = createGridButton("Aimbot", 15, 305)
    local btnWallCheck = createGridButton("Wall Check", 275, 305)

    local btnAimbotMode = Instance.new("TextButton")
    btnAimbotMode.Size = UDim2.new(0, 230, 0, 26)
    btnAimbotMode.Position = UDim2.new(0, 15, 0, 342)
    btnAimbotMode.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnAimbotMode.BackgroundTransparency = 0.3
    btnAimbotMode.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnAimbotMode.Text = "Objetivo Aimbot: Cabeza"
    btnAimbotMode.Font = Enum.Font.GothamBold
    btnAimbotMode.TextSize = 10
    btnAimbotMode.Parent = MainFrame
    Instance.new("UICorner", btnAimbotMode).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnAimbotMode)

    btnAimbotMode.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        if aimbotTargetMode == "Head" then
            aimbotTargetMode = "Torso"
            btnAimbotMode.Text = "Objetivo Aimbot: Torso"
        else
            aimbotTargetMode = "Head"
            btnAimbotMode.Text = "Objetivo Aimbot: Cabeza"
        end
    end)

    local FovSizeLabel = Instance.new("TextLabel")
    FovSizeLabel.Size = UDim2.new(0, 230, 0, 16)
    FovSizeLabel.Position = UDim2.new(0, 15, 0, 372)
    FovSizeLabel.BackgroundTransparency = 1
    FovSizeLabel.Text = "Tamaño Círculo FOV: " .. fovRadius
    FovSizeLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    FovSizeLabel.Font = Enum.Font.GothamBold
    FovSizeLabel.TextSize = 10
    FovSizeLabel.Parent = MainFrame

    local btnFovMinus = Instance.new("TextButton")
    btnFovMinus.Size = UDim2.new(0, 110, 0, 22)
    btnFovMinus.Position = UDim2.new(0, 15, 0, 391)
    btnFovMinus.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnFovMinus.BackgroundTransparency = 0.3
    btnFovMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnFovMinus.Text = "FOV - "
    btnFovMinus.Font = Enum.Font.GothamBold
    btnFovMinus.TextSize = 10
    btnFovMinus.Parent = MainFrame
    Instance.new("UICorner", btnFovMinus).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnFovMinus)

    local btnFovPlus = Instance.new("TextButton")
    btnFovPlus.Size = UDim2.new(0, 110, 0, 22)
    btnFovPlus.Position = UDim2.new(0, 135, 0, 391)
    btnFovPlus.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnFovPlus.BackgroundTransparency = 0.3
    btnFovPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnFovPlus.Text = "FOV + "
    btnFovPlus.Font = Enum.Font.GothamBold
    btnFovPlus.TextSize = 10
    btnFovPlus.Parent = MainFrame
    Instance.new("UICorner", btnFovPlus).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnFovPlus)

    local btnKillCheck = Instance.new("TextButton")
    btnKillCheck.Size = UDim2.new(0, 230, 0, 34)
    btnKillCheck.Position = UDim2.new(0, 15, 0, 425)
    btnKillCheck.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
    btnKillCheck.BackgroundTransparency = 0.3
    btnKillCheck.TextColor3 = Color3.fromRGB(220, 220, 240)
    btnKillCheck.Text = "Kill Check [ON]"
    btnKillCheck.Font = Enum.Font.GothamMedium
    btnKillCheck.TextSize = 11
    btnKillCheck.Parent = MainFrame

    local killCheckCorner = Instance.new("UICorner")
    killCheckCorner.CornerRadius = UDim.new(0, 8)
    killCheckCorner.Parent = btnKillCheck
    aplicarBordeGradiente(btnKillCheck)
    btnKillCheck.MouseButton1Click:Connect(function() reproducirSonido(4590657391, 0.5) end)

    local btnHitbox = createGridButton("Hitbox Expander", 275, 425)
    local btnFly = createGridButton("Volar", 15, 470)
    local btnFloat = createGridButton("Float", 275, 470)

    local HitboxLabel = Instance.new("TextLabel")
    HitboxLabel.Size = UDim2.new(0, 230, 0, 16)
    HitboxLabel.Position = UDim2.new(0, 275, 0, 510)
    HitboxLabel.BackgroundTransparency = 1
    HitboxLabel.Text = "Tamaño Hitbox: 5"
    HitboxLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    HitboxLabel.Font = Enum.Font.GothamBold
    HitboxLabel.TextSize = 10
    HitboxLabel.Parent = MainFrame

    local btnHitboxDown = Instance.new("TextButton")
    btnHitboxDown.Size = UDim2.new(0, 110, 0, 22)
    btnHitboxDown.Position = UDim2.new(0, 275, 0, 529)
    btnHitboxDown.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnHitboxDown.BackgroundTransparency = 0.3
    btnHitboxDown.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnHitboxDown.Text = "Hitbox -"
    btnHitboxDown.Font = Enum.Font.GothamBold
    btnHitboxDown.TextSize = 10
    btnHitboxDown.Parent = MainFrame
    Instance.new("UICorner", btnHitboxDown).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnHitboxDown)

    local btnHitboxUp = Instance.new("TextButton")
    btnHitboxUp.Size = UDim2.new(0, 110, 0, 22)
    btnHitboxUp.Position = UDim2.new(0, 395, 0, 529)
    btnHitboxUp.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnHitboxUp.BackgroundTransparency = 0.3
    btnHitboxUp.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnHitboxUp.Text = "Hitbox +"
    btnHitboxUp.Font = Enum.Font.GothamBold
    btnHitboxUp.TextSize = 10
    btnHitboxUp.Parent = MainFrame
    Instance.new("UICorner", btnHitboxUp).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnHitboxUp)

    local StretchLabel = Instance.new("TextLabel")
    StretchLabel.Size = UDim2.new(0, 230, 0, 16)
    StretchLabel.Position = UDim2.new(0, 15, 0, 558)
    StretchLabel.BackgroundTransparency = 1
    StretchLabel.Text = "Estirar Pantalla (FOV): 70"
    StretchLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    StretchLabel.Font = Enum.Font.GothamBold
    StretchLabel.TextSize = 10
    StretchLabel.Parent = MainFrame

    local btnStretchMinus = Instance.new("TextButton")
    btnStretchMinus.Size = UDim2.new(0, 110, 0, 22)
    btnStretchMinus.Position = UDim2.new(0, 15, 0, 577)
    btnStretchMinus.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnStretchMinus.BackgroundTransparency = 0.3
    btnStretchMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnStretchMinus.Text = "FOV -"
    btnStretchMinus.Font = Enum.Font.GothamBold
    btnStretchMinus.TextSize = 10
    btnStretchMinus.Parent = MainFrame
    Instance.new("UICorner", btnStretchMinus).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnStretchMinus)

    local btnStretchPlus = Instance.new("TextButton")
    btnStretchPlus.Size = UDim2.new(0, 110, 0, 22)
    btnStretchPlus.Position = UDim2.new(0, 135, 0, 577)
    btnStretchPlus.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btnStretchPlus.BackgroundTransparency = 0.3
    btnStretchPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnStretchPlus.Text = "FOV +"
    btnStretchPlus.Font = Enum.Font.GothamBold
    btnStretchPlus.TextSize = 10
    btnStretchPlus.Parent = MainFrame
    Instance.new("UICorner", btnStretchPlus).CornerRadius = UDim.new(0, 6)
    aplicarBordeGradiente(btnStretchPlus)

    btnStretchMinus.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        stretchFovValue = math.clamp(stretchFovValue - 5, 20, 120)
        StretchLabel.Text = "Estirar Pantalla (FOV): " .. stretchFovValue
        Camera.FieldOfView = stretchFovValue
    end)

    btnStretchPlus.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        stretchFovValue = math.clamp(stretchFovValue + 5, 20, 120)
        StretchLabel.Text = "Estirar Pantalla (FOV): " .. stretchFovValue
        Camera.FieldOfView = stretchFovValue
    end)

    local FovContainer = Instance.new("Frame")
    FovContainer.Name = "FovContainer"
    FovContainer.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
    FovContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    FovContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
    FovContainer.BackgroundTransparency = 1
    FovContainer.Visible = false
    FovContainer.Parent = ScreenGui

    local FovCircleGui = Instance.new("Frame")
    FovCircleGui.Size = UDim2.new(1, 0, 1, 0)
    FovCircleGui.BackgroundTransparency = 1
    FovCircleGui.Parent = FovContainer
    Instance.new("UICorner", FovCircleGui).CornerRadius = UDim.new(1, 0)
    aplicarBordeGradiente(FovCircleGui)

    btnFovMinus.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        fovRadius = math.clamp(fovRadius - 15, 30, 400)
        FovSizeLabel.Text = "Tamaño Círculo FOV: " .. fovRadius
        FovContainer.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
    end)

    btnFovPlus.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        fovRadius = math.clamp(fovRadius + 15, 30, 400)
        FovSizeLabel.Text = "Tamaño Círculo FOV: " .. fovRadius
        FovContainer.Size = UDim2.new(0, fovRadius * 2, 0, fovRadius * 2)
    end)

    local PlayerListFrame = Instance.new("ScrollingFrame")
    PlayerListFrame.Size = UDim2.new(0, 490, 0, 100)
    PlayerListFrame.Position = UDim2.new(0, 15, 0, 613)
    PlayerListFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    PlayerListFrame.BackgroundTransparency = 0.3
    PlayerListFrame.BorderSizePixel = 0
    PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    PlayerListFrame.ScrollBarThickness = 4
    PlayerListFrame.Parent = MainFrame

    Instance.new("UICorner", PlayerListFrame).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(PlayerListFrame)

    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = PlayerListFrame
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 2)

    local function ActualizarListaJugadores()
        for _, child in ipairs(PlayerListFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end

        local count = 0
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer then
                count = count + 1
                local btnPlr = Instance.new("TextButton")
                btnPlr.Size = UDim2.new(1, 0, 0, 25)
                btnPlr.BackgroundColor3 = (selectedPlayer == plr) and Color3.fromRGB(220, 220, 220) or Color3.fromRGB(35, 35, 45)
                btnPlr.BackgroundTransparency = 0.2
                btnPlr.Text = plr.DisplayName .. " (@" .. plr.Name .. ")"
                btnPlr.TextColor3 = (selectedPlayer == plr) and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
                btnPlr.Font = Enum.Font.GothamMedium
                btnPlr.TextSize = 10
                btnPlr.Parent = PlayerListFrame

                btnPlr.MouseButton1Click:Connect(function()
                    reproducirSonido(4590657391, 0.5)
                    selectedPlayer = plr
                    ActualizarListaJugadores()
                end)
            end
        end
        PlayerListFrame.CanvasSize = UDim2.new(0, 0, 0, count * 27)
    end

    Players.PlayerAdded:Connect(ActualizarListaJugadores)
    Players.PlayerRemoving:Connect(function(plr)
        if selectedPlayer == plr then selectedPlayer = nil end
        if espectearPlayer == plr then
            espectearEnabled = false
            espectearPlayer = nil
            Camera.CameraSubject = Humanoid
        end
        ActualizarListaJugadores()
    end)
    ActualizarListaJugadores()

    local btnTp = Instance.new("TextButton")
    btnTp.Size = UDim2.new(0, 155, 0, 32)
    btnTp.Position = UDim2.new(0, 15, 0, 723)
    btnTp.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    btnTp.BackgroundTransparency = 0.1
    btnTp.Text = "TELEPORT"
    btnTp.TextColor3 = Color3.fromRGB(0, 0, 0)
    btnTp.Font = Enum.Font.GothamBold
    btnTp.TextSize = 9
    btnTp.Parent = MainFrame
    Instance.new("UICorner", btnTp).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnTp)

    btnTp.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
            if RootPart then
                RootPart.CFrame = selectedPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
            end
        end
    end)

    local btnAttach = Instance.new("TextButton")
    btnAttach.Size = UDim2.new(0, 155, 0, 32)
    btnAttach.Position = UDim2.new(0, 182, 0, 723)
    btnAttach.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btnAttach.BackgroundTransparency = 0.3
    btnAttach.Text = "PEGAR ABAJO [OFF]"
    btnAttach.TextColor3 = Color3.fromRGB(220, 220, 240)
    btnAttach.Font = Enum.Font.GothamBold
    btnAttach.TextSize = 8
    btnAttach.Parent = MainFrame
    Instance.new("UICorner", btnAttach).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnAttach)

    -- Botón: Pegar atrás de la persona
    local btnAttachBack = Instance.new("TextButton")
    btnAttachBack.Size = UDim2.new(0, 155, 0, 32)
    btnAttachBack.Position = UDim2.new(0, 182, 0, 762)
    btnAttachBack.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btnAttachBack.BackgroundTransparency = 0.3
    btnAttachBack.Text = "PEGAR ATRÁS [OFF]"
    btnAttachBack.TextColor3 = Color3.fromRGB(220, 220, 240)
    btnAttachBack.Font = Enum.Font.GothamBold
    btnAttachBack.TextSize = 8
    btnAttachBack.Parent = MainFrame
    Instance.new("UICorner", btnAttachBack).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnAttachBack)

    -- Botón NUEVO: Pegar a la cabeza de la persona
    local btnAttachHead = Instance.new("TextButton")
    btnAttachHead.Size = UDim2.new(0, 155, 0, 32)
    btnAttachHead.Position = UDim2.new(0, 182, 0, 801)
    btnAttachHead.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btnAttachHead.BackgroundTransparency = 0.3
    btnAttachHead.Text = "PEGAR CABEZA [OFF]"
    btnAttachHead.TextColor3 = Color3.fromRGB(220, 220, 240)
    btnAttachHead.Font = Enum.Font.GothamBold
    btnAttachHead.TextSize = 8
    btnAttachHead.Parent = MainFrame
    Instance.new("UICorner", btnAttachHead).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnAttachHead)

    -- Botón NUEVO: Espectear a la persona seleccionada (ubicado abajo del botón de pegar abajo/atrás/cabeza, en la columna central)
    local btnEspectear = Instance.new("TextButton")
    btnEspectear.Size = UDim2.new(0, 155, 0, 32)
    btnEspectear.Position = UDim2.new(0, 182, 0, 840)
    btnEspectear.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btnEspectear.BackgroundTransparency = 0.3
    btnEspectear.Text = "ESPECTEAR [OFF]"
    btnEspectear.TextColor3 = Color3.fromRGB(220, 220, 240)
    btnEspectear.Font = Enum.Font.GothamBold
    btnEspectear.TextSize = 9
    btnEspectear.Parent = MainFrame
    Instance.new("UICorner", btnEspectear).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnEspectear)

    -- Botón de WalkFling modificado para activar el fling al jugador seleccionado cada vez que se pulsa
    local btnWalkFlingTarget = Instance.new("TextButton")
    btnWalkFlingTarget.Size = UDim2.new(0, 155, 0, 32)
    btnWalkFlingTarget.Position = UDim2.new(0, 350, 0, 723)
    btnWalkFlingTarget.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btnWalkFlingTarget.BackgroundTransparency = 0.3
    btnWalkFlingTarget.Text = "WALKFLING"
    btnWalkFlingTarget.TextColor3 = Color3.fromRGB(220, 220, 240)
    btnWalkFlingTarget.Font = Enum.Font.GothamBold
    btnWalkFlingTarget.TextSize = 10
    btnWalkFlingTarget.Parent = MainFrame
    Instance.new("UICorner", btnWalkFlingTarget).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnWalkFlingTarget)

    btnWalkFlingTarget.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        if selectedPlayer and selectedPlayer.Character and selectedPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local targetChar = selectedPlayer.Character
            local targetHrp = targetChar:FindFirstChild("HumanoidRootPart")
            
            if targetHrp and RootPart then
                btnWalkFlingTarget.Text = "¡FLING!"
                btnWalkFlingTarget.BackgroundColor3 = Color3.fromRGB(150, 150, 150)

                local originalPos = RootPart.CFrame

                local connection
                connection = RunService.Heartbeat:Connect(function()
                    if targetHrp and RootPart and targetHrp.Parent then
                        RootPart.CFrame = targetHrp.CFrame
                        targetHrp.Velocity = Vector3.new(0, 9999, 0)
                        targetHrp.RotVelocity = Vector3.new(99999, 99999, 99999)
                    end
                end)

                task.wait(0.35)
                connection:Disconnect()

                if RootPart then
                    RootPart.CFrame = originalPos
                    RootPart.AssemblyLinearVelocity = Vector3.zero
                    RootPart.AssemblyAngularVelocity = Vector3.zero
                end

                btnWalkFlingTarget.Text = "WALKFLING"
                btnWalkFlingTarget.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
            end
        else
            btnWalkFlingTarget.Text = "SELECCIONA JUGADOR"
            task.delay(1, function()
                btnWalkFlingTarget.Text = "WALKFLING"
            end)
        end
    end)

    btnAttach.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        if attachPermanentEnabled then
            attachPermanentEnabled = false
            attachedPlayer = nil
            btnAttach.Text = "PEGAR ABAJO [OFF]"
            btnAttach.BackgroundColor3 = Color3.fromRGB(25, 25, 35)

            pcall(function()
                if originalPositionCFrame and Character and Character:FindFirstChild("HumanoidRootPart") then
                    Character.HumanoidRootPart.CFrame = originalPositionCFrame
                end
            end)
        else
            if selectedPlayer then
                if attachBackEnabled then
                    attachBackEnabled = false
                    attachedBackPlayer = nil
                    btnAttachBack.Text = "PEGAR ATRÁS [OFF]"
                    btnAttachBack.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end
                if attachHeadEnabled then
                    attachHeadEnabled = false
                    attachedHeadPlayer = nil
                    btnAttachHead.Text = "PEGAR CABEZA [OFF]"
                    btnAttachHead.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end

                pcall(function()
                    if Character and Character:FindFirstChild("HumanoidRootPart") then
                        originalPositionCFrame = Character.HumanoidRootPart.CFrame
                    end
                end)

                attachPermanentEnabled = true
                attachedPlayer = selectedPlayer
                btnAttach.Text = "PEGAR ABAJO [ON]"
                btnAttach.BackgroundColor3 = Color3.fromRGB(150, 150, 150)

                task.spawn(function()
                    while attachPermanentEnabled do
                        pcall(function()
                            if attachedPlayer and attachedPlayer.Parent then
                                local targetChar = attachedPlayer.Character
                                local targetHrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
                                local targetHum = targetChar and targetChar:FindFirstChild("Humanoid")
                                
                                local myChar = LocalPlayer.Character
                                local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
                                local myHum = myChar and myChar:FindFirstChild("Humanoid")

                                if targetHrp and targetHum and targetHum.Health > 0 and myHrp and myHum and myHum.Health > 0 then
                                    myHrp.CFrame = targetHrp.CFrame * CFrame.new(0, -3.5, 0) * CFrame.Angles(math.rad(-90), 0, 0)
                                end
                            else
                                attachPermanentEnabled = false
                            end
                        end)
                        task.wait()
                    end

                    pcall(function()
                        if originalPositionCFrame and Character and Character:FindFirstChild("HumanoidRootPart") then
                            Character.HumanoidRootPart.CFrame = originalPositionCFrame
                        end
                    end)

                    btnAttach.Text = "PEGAR ABAJO [OFF]"
                    btnAttach.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end)
            else
                btnAttach.Text = "SELECCIONA JUGADOR"
                task.delay(1, function()
                    if not attachPermanentEnabled then
                        btnAttach.Text = "PEGAR ABAJO [OFF]"
                    end
                end)
            end
        end
    end)

    -- Lógica del botón "PEGAR ATRÁS"
    btnAttachBack.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        if attachBackEnabled then
            attachBackEnabled = false
            attachedBackPlayer = nil
            btnAttachBack.Text = "PEGAR ATRÁS [OFF]"
            btnAttachBack.BackgroundColor3 = Color3.fromRGB(25, 25, 35)

            pcall(function()
                if originalBackPositionCFrame and Character and Character:FindFirstChild("HumanoidRootPart") then
                    Character.HumanoidRootPart.CFrame = originalBackPositionCFrame
                end
            end)
        else
            if selectedPlayer then
                if attachPermanentEnabled then
                    attachPermanentEnabled = false
                    attachedPlayer = nil
                    btnAttach.Text = "PEGAR ABAJO [OFF]"
                    btnAttach.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end
                if attachHeadEnabled then
                    attachHeadEnabled = false
                    attachedHeadPlayer = nil
                    btnAttachHead.Text = "PEGAR CABEZA [OFF]"
                    btnAttachHead.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end

                pcall(function()
                    if Character and Character:FindFirstChild("HumanoidRootPart") then
                        originalBackPositionCFrame = Character.HumanoidRootPart.CFrame
                    end
                end)

                attachBackEnabled = true
                attachedBackPlayer = selectedPlayer
                btnAttachBack.Text = "PEGAR ATRÁS [ON]"
                btnAttachBack.BackgroundColor3 = Color3.fromRGB(150, 150, 150)

                task.spawn(function()
                    while attachBackEnabled do
                        pcall(function()
                            if attachedBackPlayer and attachedBackPlayer.Parent then
                                local targetChar = attachedBackPlayer.Character
                                local targetHrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
                                local targetHum = targetChar and targetChar:FindFirstChild("Humanoid")
                                
                                local myChar = LocalPlayer.Character
                                local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
                                local myHum = myChar and myChar:FindFirstChild("Humanoid")

                                if targetHrp and targetHum and targetHum.Health > 0 and myHrp and myHum and myHum.Health > 0 then
                                    myHrp.CFrame = targetHrp.CFrame * CFrame.new(0, 0, 1.2)
                                end
                            else
                                attachBackEnabled = false
                            end
                        end)
                        task.wait()
                    end

                    pcall(function()
                        if originalBackPositionCFrame and Character and Character:FindFirstChild("HumanoidRootPart") then
                            Character.HumanoidRootPart.CFrame = originalBackPositionCFrame
                        end
                    end)

                    btnAttachBack.Text = "PEGAR ATRÁS [OFF]"
                    btnAttachBack.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end)
            else
                btnAttachBack.Text = "SELECCIONA JUGADOR"
                task.delay(1, function()
                    if not attachBackEnabled then
                        btnAttachBack.Text = "PEGAR ATRÁS [OFF]"
                    end
                end)
            end
        end
    end)

    -- Lógica del botón NUEVO "PEGAR CABEZA"
    btnAttachHead.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        if attachHeadEnabled then
            attachHeadEnabled = false
            attachedHeadPlayer = nil
            btnAttachHead.Text = "PEGAR CABEZA [OFF]"
            btnAttachHead.BackgroundColor3 = Color3.fromRGB(25, 25, 35)

            pcall(function()
                if originalHeadPositionCFrame and Character and Character:FindFirstChild("HumanoidRootPart") then
                    Character.HumanoidRootPart.CFrame = originalHeadPositionCFrame
                end
            end)
        else
            if selectedPlayer then
                if attachPermanentEnabled then
                    attachPermanentEnabled = false
                    attachedPlayer = nil
                    btnAttach.Text = "PEGAR ABAJO [OFF]"
                    btnAttach.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end
                if attachBackEnabled then
                    attachBackEnabled = false
                    attachedBackPlayer = nil
                    btnAttachBack.Text = "PEGAR ATRÁS [OFF]"
                    btnAttachBack.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end

                pcall(function()
                    if Character and Character:FindFirstChild("HumanoidRootPart") then
                        originalHeadPositionCFrame = Character.HumanoidRootPart.CFrame
                    end
                end)

                attachHeadEnabled = true
                attachedHeadPlayer = selectedPlayer
                btnAttachHead.Text = "PEGAR CABEZA [ON]"
                btnAttachHead.BackgroundColor3 = Color3.fromRGB(150, 150, 150)

                task.spawn(function()
                    while attachHeadEnabled do
                        pcall(function()
                            if attachedHeadPlayer and attachedHeadPlayer.Parent then
                                local targetChar = attachedHeadPlayer.Character
                                local targetHead = targetChar and (targetChar:FindFirstChild("Head") or targetChar:FindFirstChild("HumanoidRootPart"))
                                local targetHum = targetChar and targetChar:FindFirstChild("Humanoid")
                                
                                local myChar = LocalPlayer.Character
                                local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
                                local myHum = myChar and myChar:FindFirstChild("Humanoid")

                                if targetHead and targetHum and targetHum.Health > 0 and myHrp and myHum and myHum.Health > 0 then
                                    -- Posicionarse justo arriba de la cabeza
                                    myHrp.CFrame = targetHead.CFrame * CFrame.new(0, 3, 0)
                                end
                            else
                                attachHeadEnabled = false
                            end
                        end)
                        task.wait()
                    end

                    pcall(function()
                        if originalHeadPositionCFrame and Character and Character:FindFirstChild("HumanoidRootPart") then
                            Character.HumanoidRootPart.CFrame = originalHeadPositionCFrame
                        end
                    end)

                    btnAttachHead.Text = "PEGAR CABEZA [OFF]"
                    btnAttachHead.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end)
            else
                btnAttachHead.Text = "SELECCIONA JUGADOR"
                task.delay(1, function()
                    if not attachHeadEnabled then
                        btnAttachHead.Text = "PEGAR CABEZA [OFF]"
                    end
                end)
            end
        end
    end)

    -- Lógica del botón NUEVO "ESPECTEAR"
    btnEspectear.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        if espectearEnabled then
            espectearEnabled = false
            espectearPlayer = nil
            btnEspectear.Text = "ESPECTEAR [OFF]"
            btnEspectear.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
            if Humanoid then
                Camera.CameraSubject = Humanoid
            end
        else
            if selectedPlayer then
                espectearEnabled = true
                espectearPlayer = selectedPlayer
                btnEspectear.Text = "ESPECTEAR [ON]"
                btnEspectear.BackgroundColor3 = Color3.fromRGB(150, 150, 150)

                task.spawn(function()
                    while espectearEnabled do
                        pcall(function()
                            if espectearPlayer and espectearPlayer.Parent and espectearPlayer.Character then
                                local targetHum = espectearPlayer.Character:FindFirstChild("Humanoid")
                                if targetHum then
                                    Camera.CameraSubject = targetHum
                                end
                            else
                                espectearEnabled = false
                            end
                        end)
                        task.wait()
                    end
                    if Humanoid then
                        Camera.CameraSubject = Humanoid
                    end
                    btnEspectear.Text = "ESPECTEAR [OFF]"
                    btnEspectear.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
                end)
            else
                btnEspectear.Text = "SELECCIONA JUGADOR"
                task.delay(1, function()
                    if not espectearEnabled then
                        btnEspectear.Text = "ESPECTEAR [OFF]"
                    end
                end)
            end
        end
    end)

    local FlyControls = Instance.new("Frame")
    FlyControls.Size = UDim2.new(0, 50, 0, 110)
    FlyControls.Position = UDim2.new(0.9, 0, 0.45, 0)
    FlyControls.BackgroundTransparency = 1
    FlyControls.Visible = false
    FlyControls.Parent = ScreenGui

    local btnUp = Instance.new("TextButton")
    btnUp.Size = UDim2.new(1, 0, 0, 50)
    btnUp.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    btnUp.BackgroundTransparency = 0.3
    btnUp.Text = "▲"
    btnUp.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnUp.TextSize = 18
    btnUp.Parent = FlyControls
    Instance.new("UICorner", btnUp).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnUp)

    local btnDown = Instance.new("TextButton")
    btnDown.Size = UDim2.new(1, 0, 0, 50)
    btnDown.Position = UDim2.new(0, 0, 0, 60)
    btnDown.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    btnDown.BackgroundTransparency = 0.3
    btnDown.Text = "▼"
    btnDown.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnDown.TextSize = 18
    btnDown.Parent = FlyControls
    Instance.new("UICorner", btnDown).CornerRadius = UDim.new(0, 8)
    aplicarBordeGradiente(btnDown)

    btnUp.MouseButton1Down:Connect(function() flyUp = true end)
    btnUp.MouseButton1Up:Connect(function() flyUp = false end)
    btnDown.MouseButton1Down:Connect(function() flyDown = true end)
    btnDown.MouseButton1Up:Connect(function() flyDown = false end)

    local currentTpTool = nil
    local function crearTpTool()
        if not LocalPlayer:FindFirstChild("Backpack") then return end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("TP Tool") then return end
        if LocalPlayer.Backpack:FindFirstChild("TP Tool") then return end

        local tool = Instance.new("Tool")
        tool.Name = "TP Tool"
        tool.RequiresHandle = false
        tool.Parent = LocalPlayer.Backpack

        tool.Activated:Connect(function()
            local mouse = LocalPlayer:GetMouse()
            local targetPos = mouse.Hit
            if targetPos and RootPart then
                RootPart.CFrame = targetPos + Vector3.new(0, 3, 0)
                RootPart.AssemblyLinearVelocity = Vector3.zero
                RootPart.AssemblyAngularVelocity = Vector3.zero
            end
        end)
        currentTpTool = tool
    end

    local function eliminarTpTool()
        if currentTpTool then currentTpTool:Destroy(); currentTpTool = nil end
        if LocalPlayer.Backpack then
            local t = LocalPlayer.Backpack:FindFirstChild("TP Tool")
            if t then t:Destroy() end
        end
    end

    LocalPlayer.CharacterAdded:Connect(function(newChar)
        Character = newChar
        Humanoid = Character:WaitForChild("Humanoid")
        RootPart = Character:WaitForChild("HumanoidRootPart")
        task.wait(0.1)
        if speedHackEnabled then Humanoid.WalkSpeed = currentSpeed end
        if jumpPowerEnabled then
            Humanoid.UseJumpPower = true
            Humanoid.JumpPower = jumpPowerCustom
        end
        if tpToolEnabled then crearTpTool() end
    end)

    btnJump.MouseButton1Click:Connect(function()
        infiniteJumpEnabled = not infiniteJumpEnabled
        btnJump.Text = infiniteJumpEnabled and "Salto Infinito [ON]" or "Salto Infinito [OFF]"
        btnJump.BackgroundColor3 = infiniteJumpEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
    end)

    UserInputService.JumpRequest:Connect(function()
        if infiniteJumpEnabled and Humanoid then
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)

    local function aplicarSalto()
        if Humanoid then
            Humanoid.UseJumpPower = true
            Humanoid.JumpPower = jumpPowerEnabled and jumpPowerCustom or 50
        end
    end

    btnSuperJump.MouseButton1Click:Connect(function()
        jumpPowerEnabled = not jumpPowerEnabled
        btnSuperJump.Text = jumpPowerEnabled and "Super Salto [ON]" or "Super Salto [OFF]"
        btnSuperJump.BackgroundColor3 = jumpPowerEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
        aplicarSalto()
    end)

    btnJumpUp.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        jumpPowerCustom = math.clamp(jumpPowerCustom + 15, 10, 500)
        JumpLabel.Text = "Poder de Salto: " .. jumpPowerCustom
        if jumpPowerEnabled then aplicarSalto() end
    end)

    btnJumpDown.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        jumpPowerCustom = math.clamp(jumpPowerCustom - 15, 10, 500)
        JumpLabel.Text = "Poder de Salto: " .. jumpPowerCustom
        if jumpPowerEnabled then aplicarSalto() end
    end)

    btnNoclip.MouseButton1Click:Connect(function()
        noclipEnabled = not noclipEnabled
        btnNoclip.Text = noclipEnabled and "Noclip [ON]" or "Noclip [OFF]"
        btnNoclip.BackgroundColor3 = noclipEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
    end)

    RunService.Stepped:Connect(function()
        if noclipEnabled and Character then
            for _, part in ipairs(Character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end)

    btnAntiFling.MouseButton1Click:Connect(function()
        antiFlingEnabled = not antiFlingEnabled
        btnAntiFling.Text = antiFlingEnabled and "Anti-Fling [ON]" or "Anti-Fling [OFF]"
        btnAntiFling.BackgroundColor3 = antiFlingEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
    end)

    RunService.Stepped:Connect(function()
        if antiFlingEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character then
                    for _, part in ipairs(plr.Character:GetDescendants()) do
                        if part:IsA("BasePart") then part.CanCollide = false end
                    end
                end
            end
        end
    end)

    btnTpTool.MouseButton1Click:Connect(function()
        tpToolEnabled = not tpToolEnabled
        btnTpTool.Text = tpToolEnabled and "TP Tool [ON]" or "TP Tool [OFF]"
        btnTpTool.BackgroundColor3 = tpToolEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
        if tpToolEnabled then crearTpTool() else eliminarTpTool() end
    end)

    local function aplicarVelocidad()
        if Humanoid then
            Humanoid.WalkSpeed = speedHackEnabled and currentSpeed or 16
        end
    end

    btnSpeedHack.MouseButton1Click:Connect(function()
        speedHackEnabled = not speedHackEnabled
        btnSpeedHack.Text = speedHackEnabled and "Speed Hack [ON]" or "Speed Hack [OFF]"
        btnSpeedHack.BackgroundColor3 = speedHackEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
        aplicarVelocidad()
    end)

    btnSpeedUp.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        currentSpeed = math.clamp(currentSpeed + 4, 16, 200)
        SpeedLabel.Text = "Velocidad: " .. currentSpeed
        if speedHackEnabled then aplicarVelocidad() end
    end)

    btnSpeedDown.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        currentSpeed = math.clamp(currentSpeed - 4, 16, 200)
        SpeedLabel.Text = "Velocidad: " .. currentSpeed
        if speedHackEnabled then aplicarVelocidad() end
    end)

    btnNoCooldown.MouseButton1Click:Connect(function()
        noCooldownEnabled = not noCooldownEnabled
        btnNoCooldown.Text = noCooldownEnabled and "No Cooldown [ON]" or "No Cooldown [OFF]"
        btnNoCooldown.BackgroundColor3 = noCooldownEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
    end)

    task.spawn(function()
        while true do
            if noCooldownEnabled then
                pcall(function()
                    for _, container in ipairs({LocalPlayer.Backpack, Character}) do
                        if container then
                            for _, item in ipairs(container:GetChildren()) do
                                if item:IsA("Tool") then
                                    for _, desc in ipairs(item:GetDescendants()) do
                                        if desc:IsA("NumberValue") or desc:IsA("IntValue") then
                                            local n = desc.Name:lower()
                                            if n:find("cooldown") or n:find("cd") or n:find("delay") or n:find("reload") then
                                                desc.Value = 0
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end)
            end
            task.wait(0.5)
        end
    end)

    btnFloat.MouseButton1Click:Connect(function()
        floatEnabled = not floatEnabled
        btnFloat.Text = floatEnabled and "Float [ON]" or "Float [OFF]"
        btnFloat.BackgroundColor3 = floatEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)

        if floatEnabled then
            if RootPart and not floatPart then
                floatPart = Instance.new("Part")
                floatPart.Name = "FloatPlatform"
                floatPart.Size = Vector3.new(4, 1, 4)
                floatPart.Transparency = 0.5
                floatPart.Anchored = true
                floatPart.CanCollide = true
                floatPart.BrickColor = BrickColor.new("White")
                floatPart.Parent = Workspace
                
                task.spawn(function()
                    while floatEnabled and RootPart and floatPart do
                        floatPart.CFrame = RootPart.CFrame - Vector3.new(0, 3.5, 0)
                        task.wait()
                    end
                end)
            end
        else
            if floatPart then
                floatPart:Destroy()
                floatPart = nil
            end
        end
    end)

    local espFolder = Instance.new("Folder")
    espFolder.Name = "ESP_Container"
    espFolder.Parent = ScreenGui

    local espCache = {}

    local function limpiarESP()
        for _, obj in pairs(espCache) do
            if obj then
                if obj.Highlight then obj.Highlight:Destroy() end
                if obj.Billboard then obj.Billboard:Destroy() end
            end
        end
        espCache = {}
    end

    btnEsp.MouseButton1Click:Connect(function()
        espEnabled = not espEnabled
        btnEsp.Text = espEnabled and "ESP Jugadores [ON]" or "ESP Jugadores [OFF]"
        btnEsp.BackgroundColor3 = espEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
        if not espEnabled then limpiarESP() end
    end)

    btnAimbot.MouseButton1Click:Connect(function()
        aimbotEnabled = not aimbotEnabled
        btnAimbot.Text = aimbotEnabled and "Aimbot [ON]" or "Aimbot [OFF]"
        btnAimbot.BackgroundColor3 = aimbotEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
        FovContainer.Visible = aimbotEnabled
    end)

    btnWallCheck.MouseButton1Click:Connect(function()
        wallCheckEnabled = not wallCheckEnabled
        btnWallCheck.Text = wallCheckEnabled and "Wall Check [ON]" or "Wall Check [OFF]"
        btnWallCheck.BackgroundColor3 = wallCheckEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
    end)

    btnHitbox.MouseButton1Click:Connect(function()
        hitboxEnabled = not hitboxEnabled
        btnHitbox.Text = hitboxEnabled and "Hitbox Expander [ON]" or "Hitbox Expander [OFF]"
        btnHitbox.BackgroundColor3 = hitboxEnabled and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
        if not hitboxEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local hrp = plr.Character.HumanoidRootPart
                    if originalSizes[hrp] then
                        hrp.Size = originalSizes[hrp]
                        hrp.Transparency = 1
                        hrp.CanCollide = false
                    end
                end
            end
        end
    end)

    btnHitboxUp.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        hitboxSize = math.clamp(hitboxSize + 2, 2, 30)
        HitboxLabel.Text = "Tamaño Hitbox: " .. hitboxSize
    end)

    btnHitboxDown.MouseButton1Click:Connect(function()
        reproducirSonido(4590657391, 0.5)
        hitboxSize = math.clamp(hitboxSize - 2, 2, 30)
        HitboxLabel.Text = "Tamaño Hitbox: " .. hitboxSize
    end)

    btnFly.MouseButton1Click:Connect(function()
        flying = not flying
        btnFly.Text = flying and "Volar [ON]" or "Volar [OFF]"
        btnFly.BackgroundColor3 = flying and Color3.fromRGB(150, 150, 150) or Color3.fromRGB(25, 25, 35)
        FlyControls.Visible = flying

        if flying then
            task.spawn(function()
                local bg = Instance.new("BodyGyro")
                local bv = Instance.new("BodyVelocity")
                bg.P = 9e4
                bg.maxTorque = Vector3.new(9e4, 9e4, 9e4)
                bg.Parent = RootPart
                bv.maxForce = Vector3.new(9e4, 9e4, 9e4)
                bv.Velocity = Vector3.zero
                bv.Parent = RootPart

                while flying and Character and RootPart and Humanoid do
                    local moveDir = Humanoid.MoveDirection
                    local camCFrame = Camera.CFrame
                    local flySpeed = 50

                    local velocity = Vector3.zero
                    if moveDir.Magnitude > 0 then
                        velocity = (camCFrame.LookVector * moveDir.Z + camCFrame.RightVector * moveDir.X).Unit * flySpeed
                    end

                    if flyUp then velocity = velocity + Vector3.new(0, flySpeed, 0) end
                    if flyDown then velocity = velocity - Vector3.new(0, flySpeed, 0) end

                    bv.Velocity = velocity
                    bg.CFrame = camCFrame
                    task.wait()
                end

                bg:Destroy()
                bv:Destroy()
            end)
        end
    end)

    local function isVisibleThroughWall(targetPart)
        if not wallCheckEnabled then return true end
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        local ignoreList = {Camera, Character}
        if Character then
            for _, item in ipairs(Character:GetDescendants()) do table.insert(ignoreList, item) end
        end
        raycastParams.FilterDescendantsInstances = ignoreList

        local rayOrigin = Camera.CFrame.Position
        local rayDirection = targetPart.Position - rayOrigin
        local raycastResult = Workspace:Raycast(rayOrigin, rayDirection, raycastParams)

        if raycastResult then
            return raycastResult.Instance:IsDescendantOf(targetPart.Parent)
        end
        return true
    end

    local function getClosestPlayerInFOV()
        local closestPlayer = nil
        local shortestDistance = fovRadius
        local screenSize = Camera.ViewportSize
        local centerScreen = Vector2.new(screenSize.X / 2, screenSize.Y / 2)

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") then
                local hum = plr.Character.Humanoid
                local isAlive = not killCheckEnabled or (hum.Health > 0 and not plr.Character:FindFirstChildOfClass("ForceField"))

                if isAlive then
                    local targetPart
                    if aimbotTargetMode == "Head" then
                        targetPart = plr.Character:FindFirstChild("Head") or plr.Character.HumanoidRootPart
                    else
                        targetPart = plr.Character.HumanoidRootPart
                    end

                    local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)

                    if onScreen then
                        local distance = (Vector2.new(screenPos.X, screenPos.Y) - centerScreen).Magnitude
                        if distance < shortestDistance and isVisibleThroughWall(targetPart) then
                            shortestDistance = distance
                            closestPlayer = targetPart
                        end
                    end
                end
            end
        end
        return closestPlayer
    end

    RunService.RenderStepped:Connect(function()
        if aimbotEnabled then
            local target = getClosestPlayerInFOV()
            if target then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, target.Position)
            end
        end

        if hitboxEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") then
                    local hum = plr.Character.Humanoid
                    if hum.Health > 0 then
                        local hrp = plr.Character.HumanoidRootPart
                        if not originalSizes[hrp] then originalSizes[hrp] = hrp.Size end
                        hrp.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
                        hrp.Transparency = 0.75
                        hrp.Color = Color3.fromRGB(200, 200, 200)
                        hrp.CanCollide = false
                    end
                end
            end
        end

        if espEnabled then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") then
                    local enemyChar = plr.Character
                    local enemyRoot = enemyChar.HumanoidRootPart
                    local enemyHumanoid = enemyChar.Humanoid

                    local data = espCache[plr]
                    if not data then
                        local highlight = Instance.new("Highlight")
                        highlight.Name = "ESPHighlight"
                        highlight.Adornee = enemyChar
                        highlight.FillColor = Color3.fromRGB(200, 200, 200)
                        highlight.FillTransparency = 0.5
                        highlight.OutlineTransparency = 0
                        highlight.Parent = enemyChar

                        local billboard = Instance.new("BillboardGui")
                        billboard.Name = "ESPInfo"
                        billboard.Adornee = enemyRoot
                        billboard.Size = UDim2.new(0, 200, 0, 50)
                        billboard.StudsOffset = Vector3.new(0, 3, 0)
                        billboard.AlwaysOnTop = true

                        local textLabel = Instance.new("TextLabel")
                        textLabel.Size = UDim2.new(1, 0, 1, 0)
                        textLabel.BackgroundTransparency = 1
                        textLabel.TextStrokeTransparency = 0.2
                        textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                        textLabel.Font = Enum.Font.GothamBold
                        textLabel.TextSize = 12
                        textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                        textLabel.Parent = billboard
                        billboard.Parent = espFolder

                        data = {Highlight = highlight, Billboard = billboard, Text = textLabel}
                        espCache[plr] = data
                    end

                    if data.Text and RootPart then
                        local distance = math.floor((RootPart.Position - enemyRoot.Position).Magnitude)
                        data.Text.Text = string.format("%s\nVida: %d/%d\n[%d studs]", plr.Name, enemyHumanoid.Health, enemyHumanoid.MaxHealth, distance)
                    end
                else
                    if espCache[plr] then
                        if espCache[plr].Highlight then espCache[plr].Highlight:Destroy() end
                        if espCache[plr].Billboard then espCache[plr].Billboard:Destroy() end
                        espCache[plr] = nil
                    end
                end
            end
        else
            limpiarESP()
        end
    end)
end

---------------------------------------------------------
-- VERIFICACIÓN DE LA CLAVE Y SISTEMA DE INTENTOS
---------------------------------------------------------
local loginConectado = false

BtnSubmitKey.MouseButton1Click:Connect(function()
    if loginConectado or estaBloqueado then return end
    
    if KeyInput.Text == KEY_CORRECTA then
        reproducirSonido(9060462002, 0.7)
        loginConectado = true
        CargarMenuHacks()
    else
        reproducirSonido(9060461841, 0.7)
        intentosRestantes = intentosRestantes - 1
        
        if intentosRestantes > 0 then
            KeyInput.Text = ""
            KeyInput.PlaceholderText = "¡Clave incorrecta!"
            IntentosLabel.Text = "Intentos restantes: " .. intentosRestantes
            IntentosLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
        else
            estaBloqueado = true
            KeyInput.Text = ""
            KeyInput.PlaceholderText = "Bloqueado (30s)"
            IntentosLabel.Text = "¡Bloqueado por 30 segundos!"
            IntentosLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
            BtnSubmitKey.Active = false
            BtnSubmitKey.BackgroundTransparency = 0.5

            task.spawn(function()
                for i = 30, 1, -1 do
                    IntentosLabel.Text = "Espera " .. i .. " segundos..."
                    task.wait(1)
                end
                intentosRestantes = 5
                estaBloqueado = false
                IntentosLabel.Text = "Intentos restantes: 5"
                IntentosLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
                KeyInput.PlaceholderText = "Introduce la clave..."
                BtnSubmitKey.Active = true
                BtnSubmitKey.BackgroundTransparency = 0.1
            end)
        end
    end
end)
