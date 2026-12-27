if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
    require("lldebugger").start()
end

function love.load()
    winWidth = 800
    winHeight = 500

    sonic = {}
    sonic.size = 20
    sonic.x = 700
    sonic.y = 430
    sonic.ground = sonic.y  -- makes sonic land on the platform
    sonic.y_velocity = 0    -- whenever sonic hasnt jumped yet, the y-axis velocity will be 0
    sonic.jumpHeight = -300 -- height sonic can reach
    sonic.gravity = -500    -- when sonic falls, he will descend at this rate

    ground = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}

    speed = 5
    maxSpeed = 500

    timer = 0

    direction = ''
end

-- i miss the sun
-- and i wanna draw :(

function love.update(dt)

    if love.keyboard.isDown('right') then
        direction = 'right'
        sonic.x = sonic.x + speed * dt

        if speed <= maxSpeed then   -- sonic slowly speeds up until he reaches his max speed
            speed = speed + 3
        end

    elseif love.keyboard.isDown('left') then
        direction = 'left'
        sonic.x = sonic.x - speed * dt

        if speed <= maxSpeed then   -- sonic slowly speeds up until he reaches his max speed
            speed = speed + 3
        end

    elseif speed >= 0 and direction == 'right' then  -- sonic slows down until speed is 0
        speed = speed - 2
        sonic.x = sonic.x + speed * dt

    elseif speed >= 0 and direction == 'left' then
        speed = speed - 2
        sonic.x = sonic.x - speed * dt

    elseif speed == 0 then  -- if speed is zero, sonic stops.
        sonic.x = 10
    end

    if love.keyboard.isDown('left') then
        sonic.x = sonic.x - speed
    end

    print('speed = ' .. speed)

    -- if sonic goes off screen
    if sonic.x+sonic.size > winWidth then
        sonic.x = winWidth - sonic.size
    elseif sonic.x < 0 then
        sonic.x = 0
    end

    -- sonic jumps up
    if love.keyboard.isDown('up') then
        if sonic.y_velocity == 0 then   -- checks if sonic is on the ground
            sonic.y_velocity = sonic.jumpHeight
        end
    end

    -- the physics of sonics jump
    if sonic.y_velocity ~= 0 then   -- checks if sonic has jumped
        sonic.y = sonic.y + sonic.y_velocity * dt   -- makes sonic ascend
        sonic.y_velocity = sonic.y_velocity - sonic.gravity * dt    -- applies gravity to sonic
    end

    -- makes sure sonic lands on the ground
    if sonic.y > sonic.ground then  -- checks if sonic has jumped
        sonic.y_velocity = 0
        sonic.y = sonic.ground
    end

    -- resets
    if love.keyboard.isDown("space") then
        love.load()
    end
end

function love.draw()
    -- drawing the ground
    love.graphics.setColor(1,1,1)
    for i, tile in ipairs(ground) do
        if tile == 1 then
            love.graphics.rectangle("line", (i-1)*20, 450, 20, 20)
        end
    end

    -- drawing sonic
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end