-- Siesta Workflow Test: Game Loop
local player = {
    x = 100,
    y = 100,
    speed = 300, -- Pixels per second
    size = 40
}

function love.load()
    print("Report. Engine initialized. Scale vectors set.")
end

function love.update(dt)
    -- Frame-rate independent movements calculated by Raph
    local dx, dy = 0, 0
    if love.keyboard.isDown("left") or love.keyboard.isDown("a") then
        dx = -1
    elseif love.keyboard.isDown("right") or love.keyboard.isDown("d") then
        dx = 1
    end
    if love.keyboard.isDown("up") or love.keyboard.isDown("w") then
        dy = -1
    elseif love.keyboard.isDown("down") or love.keyboard.isDown("s") then
        dy = 1
    end

    -- Normalize vector so diagonal movement is not faster
    if dx ~= 0 and dy ~= 0 then
        local length = math.sqrt(dx * dx + dy * dy)
        dx = dx / length
        dy = dy / length
    end

    player.x = player.x + dx * player.speed * dt
    player.y = player.y + dy * player.speed * dt

    -- Clamp player to window boundaries
    player.x = math.max(0, math.min(player.x, love.graphics.getWidth() - player.size))
    player.y = math.max(0, math.min(player.y, love.graphics.getHeight() - player.size))
end

function love.draw()
    -- Smooth draw loops
    love.graphics.clear(0.1, 0.1, 0.15)
    love.graphics.setColor(0.2, 0.6, 0.8)
    love.graphics.rectangle("fill", player.x, player.y, player.size, player.size)

    -- HUD UI details
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Use WASD / Arrows to Move", 15, 15)
    love.graphics.print("Sia PM Engine - Connected", 15, 35)
end
