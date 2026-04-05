-- [[ CONFIGURAÇÕES INICIAIS ]] --
local player = game.Players.LocalPlayer
local mouse = player:GetMouse()
local camera = game.Workspace.CurrentCamera
local runService = game:GetService("RunService")

-- Criar a UI Principal de Atalhos (Botões que aparecem na tela)
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AtalhosMobile"
screenGui.Parent = game:GetService("CoreGui")

local layout = Instance.new("UIListLayout")
layout.Parent = screenGui
layout.FillDirection = Enum.FillDirection.Vertical
layout.Padding = UDim.new(0, 5)

-- Função para criar botões de ligar/desligar na tela
local function criarBotaoAtalho(nome, cor, callback)
    local btn = Instance.new("TextButton")
    btn.Name = nome
    btn.Size = UDim2.new(0, 100, 0, 40)
    btn.BackgroundColor3 = cor
    btn.Text = nome
    btn.Visible = false -- Começa invisível até ser ativado no Hub
    btn.Parent = screenGui
    
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- [[ VARIÁVEIS DE ESTADO ]] --
local states = {
    Aimbot = false,
    Fly = false,
    ESP = false,
    Hitbox = false
}

-- [[ 1. SISTEMA DE AIMBOT & LOCK-ON ]] --
-- Cor "Vermelho Roxeado": Color3.fromRGB(150, 0, 255)
local function getClosestEnemy()
    local closest = nil
    local dist = math.huge
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            -- Verifica se é inimigo (opcional: cheque o TeamColor)
            local d = (player.Character.HumanoidRootPart.Position - v.Character.HumanoidRootPart.Position).Magnitude
            if d < dist then
                dist = d
                closest = v
            end
        end
    end
    return closest
end

runService.RenderStep:Connect(function()
    if states.Aimbot then
        local target = getClosestEnemy()
        if target and target.Character then
            -- Trava de mira (Lock-on)
            camera.CFrame = CFrame.new(camera.CFrame.Position, target.Character.HumanoidRootPart.Position)
            -- Sinalizador (Opcional: mudar cor do alvo ou highlight)
        end
    end
end)

-- [[ 2. EXPANDED HITBOX ]] --
local function expandHitbox()
    for _, v in pairs(game.Players:GetPlayers()) do
        if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            v.Character.HumanoidRootPart.Size = states.Hitbox and Vector3.new(15, 15, 15) or Vector3.new(2, 2, 2)
            v.Character.HumanoidRootPart.Transparency = states.Hitbox and 0.7 or 1
            v.Character.HumanoidRootPart.Color = Color3.fromRGB(150, 0, 255)
        end
    end
end

-- [[ 3. BOTÕES DE ATALHO (VISIBILIDADE) ]] --

-- Exemplo: Botão de Fly
local btnFly = criarBotaoAtalho("FLY: OFF", Color3.fromRGB(50, 50, 50), function()
    states.Fly = not states.Fly
    -- Aqui entraria a lógica do Fly (BodyVelocity)
    print("Fly alterado para: ", states.Fly)
end)

-- [[ FUNÇÕES DO PAINEL PRINCIPAL (SIMULADO) ]] --
-- Quando você clicar no seu HUB para ativar o Aimbot:
local function toggleAimbotNoPainel()
    states.Aimbot = not states.Aimbot
    btnAimbot.Visible = states.Aimbot -- Mostra o botão na tela
end

-- [[ VELOCIDADE E PULO ]] --
local function setSpeed(value)
    player.Character.Humanoid.WalkSpeed = value
end

local function setJump(value)
    player.Character.Humanoid.JumpPower = value
end

print("Hub de Testes Carregado!")
