if os.getenv("LOCAL_LUA_DEBUGGER_VSCODE") == "1" then
    require("lldebugger").start()
end

function love.load()
    winWidth = 500
    winHeight = 500

    sonic = {}
    sonic.size = 20
    sonic.x = 0
    sonic.y = winHeight/2

    timer = 0

    newDirection = ''
    prevDirection = ''

    speed = 1
    maxSpeed = 5    -- placeholder value lol
end

-- i miss the sun
-- and i wanna draw :(

function love.update(dt)

    function changeSpeed(direction)
        if direction == "right"
        or direction == "left" then
            timer = timer + dt
            if timer >= 0.15 then   -- decreases speed every 0.15s 
                timer = 0

                if speed >= 2 then  -- decreases speed until speed = 2 (i hope)
                    speed = speed - 1
                end
            end
        end
    end

    function changeDirection(string)
        prevDirection = newDirection
        newDirection = string
    end

    if love.keyboard.isDown("right") then
        sonic.x = sonic.x + speed

        if speed <= maxSpeed then   -- if speed doesnt reach max speed, keep incrementing
            speed = speed + dt
        end

        changeDirection('right')
    end

    if love.keyboard.isDown('left') then
        sonic.x = sonic.x - speed

        if speed <= maxSpeed then   -- if speed doesnt reach max speed, keep incrementing
            speed = speed + dt
        end

        changeDirection('left')
    end

    -- resets
    if love.keyboard.isDown("space") then
        love.load()
    end
end

function love.draw()
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end