--// TELEPORT 1-10 ONLY (SIN _double, SIN REJOIN) SECUENCIAL + TOGGLE
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local FINAL_POS = Vector3.new(1187, 620, -737)

local partsSet = {
    {Parent="1", Name="1"},
    {Parent="2", Name="2"},
    {Parent="3", Name="3"},
    {Parent="4", Name="4"},
    {Parent="5", Name="5"},
    {Parent="6", Name="6"},
    {Parent="7", Name="7"},
    {Parent="8", Name="8"},
    {Parent="9", Name="9"},
    {Parent="10", Name="10"},
}

-- Guardar loop activo
if _G.TeleportLoop then
    -- Si ya estaba activo, lo detenemos
    _G.TeleportLoop = false
    return
end
_G.TeleportLoop = true

-- Obtener HumanoidRootPart
local function getHRP()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:WaitForChild("HumanoidRootPart")
end

-- Buscar parte
local function findPart(name, parentName)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name == name and obj.Parent and obj.Parent.Name == parentName then
            return obj
        end
    end
end

-- Loop secuencial
spawn(function()
    local hrp = getHRP()
    while _G.TeleportLoop do
        for _, info in ipairs(partsSet) do
            if not _G.TeleportLoop then break end -- chequea si se desactiva

            local part = findPart(info.Name, info.Parent)
            if part then
                part.Anchored = false
                part.CanCollide = false
                part.CFrame = hrp.CFrame * CFrame.new(0,3,0)
            end
            task.wait(0.5)
        end

        -- Teletransportar jugador después de la última parte
        if _G.TeleportLoop then
            hrp.CFrame = CFrame.new(FINAL_POS)
        end

        task.wait(20) -- espera antes de repetir el ciclo
    end
end)
