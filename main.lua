if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
    require("lldebugger").start()
end

function love.load()
    winWidth = 500
    winHeight = 500

    sonic = {}
    sonic.size = 20
    sonic.x = 20
    sonic.y = winHeight/2

    timer = 0

    newDirection = ''
    prevDirection = ''

    speed = 2
    maxSpeed = 5    -- placeholder value lol

    isMax = false
    DidSonicChangeDirection = false

    ground = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}
    
end

-- i miss the sun
-- and i wanna draw :(

function love.update(dt)

    if love.keyboard.isDown("right") then
        sonic.x = sonic.x + speed

        if speed <= maxSpeed then   -- if speed doesnt reach max speed, keep incrementing
            speed = speed + dt
            isMax = false   -- sonic hasnt reached his max speed
        else
            isMax = true
        end

        -- update direction
        prevDirection = newDirection
        newDirection = 'right'

        --[[ if prevDirection == 'left'
        and isMax == 'true' then
            speed = 0
            isMax = false
        end ]]
    end

    if love.keyboard.isDown('left') then
        sonic.x = sonic.x - speed

        -- copy pasted lol
        if speed <= maxSpeed then
            speed = speed + dt
            isMax = false
        else
            isMax = true
        end

        -- update direction
        prevDirection = newDirection
        newDirection = 'left'
    end

    -- speed is back to 1 when sonic stops running
    if not (love.keyboard.isDown('left') or love.keyboard.isDown('right')) then
        if speed >= 1 then
            speed = speed - 1
        end

        -- sonic keeps moving even when you let go of the button cuz of inertia
        -- wip because sonic keeps on moving infinitely, gotta figure out how to make him come to a stop
        if newDirection == 'right' then
            sonic.x = sonic.x + speed
        end

        if newDirection == 'left' then
            sonic.x = sonic.x - speed
        end
    end

    if love.keyboard.isDown('up') then
        for i=1, 100 do
            sonic.y = sonic.y - 9 * dt
        end
    end

    -- if sonic changes direction AND has reached max speed
    if prevDirection ~= newDirection
    and isMax == true then
        speed = 2   -- sonic skids
    end

    -- resets
    if love.keyboard.isDown("space") then
        love.load()
    end
end

function love.draw()
    love.graphics.setColor(1,1,1)
    for i, tile in ipairs(ground) do
        if tile == 1 then
            love.graphics.rectangle("line", i*20, 300, 20, 20)
        end
    end
    
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end