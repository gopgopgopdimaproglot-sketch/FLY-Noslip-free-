local coin = script.Parent
local cooldown = false

local function onTouch(otherPart)
    -- Проверяем, что коснулся именно игрок, а не другой объект
    local character = otherPart.Parent
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    
    if humanoid and not cooldown then
        local player = game.Players:GetPlayerFromCharacter(character)
        
        if player then
            cooldown = true
            
            -- Ищем таблицу статистики игрока
            local leaderstats = player:FindFirstChild("leaderstats")
            local coinsStat = leaderstats and leaderstats:FindFirstChild("Coins")
            
            if coinsStat then
                -- Добавляем монету игроку
                coinsStat.Value = coinsStat.Value + 1
                
                -- Визуально скрываем монету на время перезарядки
                coin.Transparency = 1
                coin.CanCollide = false
                
                -- Ждем 5 секунд перед повторным появлением монеты
                task.wait(5)
                
                coin.Transparency = 0
                coin.CanCollide = true
                cooldown = false
            end
        end
    end
end

coin.Touched:Connect(onTouch)
