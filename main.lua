if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
    require("lldebugger").start()
end

local anim8 = require 'anim8'
love.graphics.setDefaultFilter('nearest')

function love.load()
    winWidth = 800
    winHeight = 500

    sonic = {}
    sonic.width = 10
    sonic.height = 10
    sonic.size = 20
    sonic.x = 10
    sonic.y = 390
    sonic.ground = sonic.y  -- makes sonic land on the platform
    sonic.y_velocity = 0    -- whenever sonic hasnt jumped yet, the y-axis velocity will be 0
    sonic.jumpHeight = -320 -- height sonic can reach
    sonic.gravity = -500    -- when sonic falls, he will descend at this rate

    sonic.spritesheet = love.graphics.newImage('assets/sonicsheet.png')
    g = anim8.newGrid(32, 32, sonic.spritesheet: getWidth(), sonic.spritesheet: getHeight(), 0, 0, 1)
    IdleFrames = g(1, 1)
    RunningFrames = g('2-4', 1)
    IdleFramesH = g(1,2)

    IdleAnimation = anim8.newAnimation(IdleFrames, 0.1)
    RunningAnimation = anim8.newAnimation(RunningFrames, 0.1)
    IdleAnimationH = anim8.newAnimation(IdleFramesH, 0.1)

    ground = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}

    speed = 100
    maxSpeed = 500  -- max speed that sonic can reach

    direction = 'right' -- direction sonic faces
    prevDirection = ''  -- sonics previous direction

    reachedMax = false  -- boolean variable that represents whether sonic has reached his max speed

    rings = {}
    rings.x = 100
    rings.y = 430
    rings.width = 15
    rings.height = 15

    score = 0

    isMoving = false    -- boolean variable that represents whether sonic is moving or not
end

-- i miss the sun
-- and i wanna draw :(

function love.update(dt)
    isMoving= false

    -- if sonic is not moving, play it's idle animation
    --[[ if isMoving == false then
        if direction == 'right' then
            IdleAnimation: update(dt)
        end

        if direction == 'left' then
            IdleAnimationH: update(dt)
        end
    end ]]

    IdleAnimation: update(dt)
    IdleAnimationH: update(dt)

    -- sonic moves right
    if love.keyboard.isDown('right') then
        prevDirection = direction
        direction = 'right'
        sonic.x = sonic.x + speed * dt
        isMoving = true

        if speed <= maxSpeed then   -- sonic slowly speeds up until he reaches his max speed
            speed = speed + 3
        else
            reachedMax = true
        end

    elseif speed >= 100
    and reachedMax == true
    and direction == 'right' then
        speed = speed - 2   -- sonic slows down until speed is 0
        sonic.x = sonic.x + speed * dt
        isMoving = true

    elseif speed < maxSpeed and isMoving == false then
        speed = 0
    end

    -- sonic moves left
    if love.keyboard.isDown('left') then
        prevDirection = direction
        direction = 'left'
        sonic.x = sonic.x - speed * dt
        isMoving = true

        if speed <= maxSpeed then
            speed = speed + 3
        else
            reachedMax = true
        end

    elseif speed >= 0
    and direction == 'left'
    and reachedMax == true then
        speed = speed - 2
        sonic.x = sonic.x - speed * dt
        isMoving = true

    elseif speed < maxSpeed and isMoving == false then
        speed = 0
    end

    -- if sonic changes direction AND has reached max speed
    if not (prevDirection == direction)
    and reachedMax == true then
        speed = 5   -- sonic skids (eh kinda)
    end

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

    -- drawing sonics standing pose
    if direction == 'right' then
        IdleAnimation: draw(sonic.spritesheet, sonic.x, sonic.y, nil, 2)

    elseif direction == 'left' then
        IdleAnimationH: draw(sonic.spritesheet, sonic.x, sonic.y, nil, 2)
    end


    -- drawing rings
    love.graphics.setColor(love.math.colorFromBytes(255, 255, 41))
    love.graphics.rectangle("fill", rings.x, rings.y, rings.width, rings.height)
end