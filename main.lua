if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
    require("lldebugger").start()
end

local anim8 = require 'anim8'
love.graphics.setDefaultFilter('nearest')

function love.load()
    winWidth = 1000
    winHeight = 500

    sonic = {}
    sonic.width = 10
    sonic.height = 10
    sonic.size = 40
    sonic.x = 10
    sonic.y = 390
    sonic.ground = sonic.y  -- makes sonic land on the platform
    sonic.y_velocity = 0    -- whenever sonic hasnt jumped yet, the y-axis velocity will be 0
    sonic.jumpHeight = -380 -- height sonic can reach
    sonic.gravity = -700    -- when sonic falls, he will descend at this rate

    currentSpeed = 50  -- speed at which sonic is currently running in
    acceleration = 10  -- rate at which sonic speeds up
    deacceleration = -25   -- rate at which sonic slows down
    TopSpeed = 500  -- speed sonic can accelerate to
    reachedTop = false

    -- animation stuff below
    sonic.spritesheet = love.graphics.newImage('assets/sonicsheet.png')
    g = anim8.newGrid(32, 32, sonic.spritesheet: getWidth(), sonic.spritesheet: getHeight(), 0, 0, 1)
    IdleFrames = g(1, 1)
    RunningFrames = g('2-4', 1)
    IdleFramesH = g(1,2)
    RunningFramesH = g('2-4', 2)

    IdleAnimation = anim8.newAnimation(IdleFrames, 0.1)
    RunningAnimation = anim8.newAnimation(RunningFrames, 0.2)
    IdleAnimationH = anim8.newAnimation(IdleFramesH, 0.1)
    RunningAnimationH = anim8.newAnimation(RunningFramesH, 0.2)
    -- end of animation stuff lol 

    ground = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}

    direction = 'right' -- direction sonic faces
    prevDirection = ''  -- sonics previous direction

    reachedTop = false  -- boolean variable that represents whether sonic has reached his max speed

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
    -- for debugging lol
    print('current speed= ' .. currentSpeed)
    print('top speed= ' .. TopSpeed)
    print('score = ' .. score)
    -- end

    isMoving = false    -- sonic has not yet started moving,
    reachedTop = false  -- or reached top speed. 

    RunningAnimation: update(dt)
    RunningAnimationH: update(dt)

    -- sonic moves right
    if love.keyboard.isDown('right') then
        prevDirection = direction
        direction = 'right'
        sonic.x = sonic.x + currentSpeed * dt
        isMoving = true

        if currentSpeed <= TopSpeed then
            currentSpeed = currentSpeed + acceleration  -- sonic speeds up till he reaches top speed
        else
            reachedTop = true
        end

    elseif direction == 'right' and reachedTop == true and currentSpeed >= 100 then
        currentSpeed = currentSpeed + deacceleration    -- sonic slows down to a stop
        sonic.x = sonic.x + currentSpeed * dt
        isMoving = true
    end

    -- sonic moves left
    if love.keyboard.isDown('left') then
        prevDirection = direction
        direction = 'left'
        sonic.x = sonic.x - currentSpeed * dt
        isMoving = true

        if currentSpeed <= TopSpeed then
            currentSpeed = currentSpeed + acceleration
        else
            reachedTop = true
        end

    elseif direction == 'left' and reachedTop == true and currentSpeed >= 100 then
        currentSpeed = currentSpeed + deacceleration    -- sonic slows down to a stop
        sonic.x = sonic.x - currentSpeed * dt
        isMoving = true
    end

    -- if sonic goes off screen
    if sonic.x+sonic.size > winWidth then
        sonic.x = winWidth - sonic.size
    elseif sonic.x < 0 then
        sonic.x = 0
    end

    jumps = false
    -- sonic jumps up
    if love.keyboard.isDown('up') then
        jumps = true
        if sonic.y_velocity == 0 then   -- checks if sonic is on the ground
            sonic.y_velocity = sonic.jumpHeight
        end
    end

    -- the physics of sonics jump
    if sonic.y_velocity ~= 0 then   -- checks if sonic has jumped
        sonic.y = sonic.y + sonic.y_velocity * dt   -- makes sonic ascend
        sonic.y_velocity = sonic.y_velocity - sonic.gravity * dt    -- applies gravity to sonic
        jumps = true
    end

    -- makes sure sonic lands on the ground
    if sonic.y > sonic.ground then  -- checks if sonic has jumped
        sonic.y_velocity = 0
        sonic.y = sonic.ground
    end

    -- function that checks if sonic has collided with an object 
    -- called AABB collision detection
    local function checkCollision(a, b)
        local a_left = a.x
        local a_right = a.x + a.width
        local a_top = a.y
        local a_bottom = a.y + a.height

        local b_left = b.x
        local b_right = b.x + b.width
        local b_top = b.y
        local b_bottom = b.y + b.height

        return  a_right > b_left
        and a_left < b_right
        and a_bottom > b_top
        and a_top < b_bottom
    end

    if checkCollision(rings, sonic) then
        score = score + 1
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
    if direction == 'right' and isMoving == false then
        IdleAnimation: draw(sonic.spritesheet, sonic.x, sonic.y, nil, 2)

    elseif direction == 'left' and isMoving == false then
        IdleAnimationH: draw(sonic.spritesheet, sonic.x, sonic.y, nil, 2)
    end

    -- drawing sonics running animation
    if isMoving == true and direction == 'right' then
        RunningAnimation: draw(sonic.spritesheet, sonic.x, sonic.y, nil, 2)

    elseif isMoving == true and direction == 'left' then
        RunningAnimationH: draw(sonic.spritesheet, sonic.x, sonic.y, nil, 2)
    end

    -- sonic turns into a ball when he jumps
    if jumps == true then
        -- the blue ball
        love.graphics.setColor(0,0,1)
        love.graphics.circle("fill", sonic.x+sonic.size, sonic.y+sonic.size, 20)

        -- the white highlight on top of the blue
        love.graphics.setColor(1,1,1)
        love.graphics.circle("fill", sonic.x+sonic.size+5, sonic.y+30, 2)
    end

    -- drawing rings
    love.graphics.setColor(love.math.colorFromBytes(255, 255, 41))
    love.graphics.rectangle("fill", rings.x, rings.y, rings.width, rings.height)

    -- drawing score
    love.graphics.setColor(1,1,1)
    love.graphics.printf(tostring(score), 0, 0, winHeight, "center")
end