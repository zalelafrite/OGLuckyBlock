task.wait(2)

local TweenService = game:GetService("TweenService")

-- 🔥 Effet OG optimisé
local function addOGEffect(v)
    if not v:IsA("TextLabel") then return end
    if v:FindFirstChild("OG_DONE") then return end -- évite duplication

    local tag = Instance.new("BoolValue")
    tag.Name = "OG_DONE"
    tag.Parent = v

    -- Couleur jaune
    v.TextColor3 = Color3.fromRGB(255, 220, 0)

    -- Contour
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(0,0,0)
    stroke.Thickness = 2
    stroke.Parent = v

    -- Gradient bande noire
    local grad = Instance.new("UIGradient")
    grad.Name = "OGGradient"
    grad.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255,220,0)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(0,0,0)),
        ColorSequenceKeypoint.new(0.55, Color3.fromRGB(0,0,0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255,220,0))
    }
    grad.Parent = v

    -- Animation légère avec Tween
    local tween = TweenService:Create(
        grad,
        TweenInfo.new(1.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true),
        {Offset = Vector2.new(1,0)}
    )
    tween:Play()
end

-- ❌ enlever effet (prix)
local function removeEffect(v)
    if v:FindFirstChild("OGGradient") then
        v.OGGradient:Destroy()
    end
    if v:FindFirstChildOfClass("UIStroke") then
        v:FindFirstChildOfClass("UIStroke"):Destroy()
    end
    v.TextColor3 = Color3.fromRGB(255,255,255)
end

local function process(v)
    if not (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) then return end

    -- 🔥 remplacements + effet

    if string.find(v.Text, "Brainrot God") then
        v.Text = string.gsub(v.Text, "Brainrot God", "OG")
        addOGEffect(v)
    end

    if string.find(v.Text, "Mythic") then
        v.Text = string.gsub(v.Text, "Mythic", "OG")
        addOGEffect(v)
    end

    if v.Text == "Do you want to sell Brainrot God Lucky Block?" then
        v.Text = "Do you want to sell OG Lucky Block?"
        addOGEffect(v)
    end

    if v.Text == "Someone is stealing your OG Lucky Block" then
        addOGEffect(v)
    end

    -- 💰 PRIX

    if string.find(v.Text, "Sell: %$1%.25M") then
        v.Text = "Sell: $1T"
        removeEffect(v)
    end

    if string.find(v.Text, "Sell: %$375M") then
        v.Text = "Sell: $1T"
        removeEffect(v)
    end

    if string.find(v.Text, "Sell: %$12%.5M") then
        v.Text = "Sell: $1T"
        removeEffect(v)
    end
end

-- scan initial (optimisé)
for _, v in ipairs(game:GetDescendants()) do
    process(v)
end

-- nouveaux éléments seulement
game.DescendantAdded:Connect(process)
