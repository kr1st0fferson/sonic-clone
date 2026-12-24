function love.load()
    winWidth = 500
    winHeight = 500

    speed = 1

    sonic = {}
    sonic.size = 20
    sonic.x = 0
    sonic.y = winHeight/2

    timer = 0

    direction = ''
    prevDirection = ''

    maxSpeed = 8    -- placeholder value lol
end

-- i miss the sun

function love.update(dt)

    function increaseSpeed()
        timer = timer + dt
        if timer >= 0.15 then      -- speed will increase every 0.15 second(s)
            timer = 0
            if speed <= maxSpeed then
                speed = speed + 0.25
            end
        end
    end

    -- to move right
    if love.keyboard.isDown("right") then
        prevDirection = direction
        direction = 'right'

        -- increases sonic's speed
        sonic.x = (sonic.x + speed)
        increaseSpeed()
    end

    if love.keyboard.isDown("left") then
        prevDirection = direction
        direction = 'left'

        if prevDirection == 'right' then
            while speed ~= 0 do
                speed = speed - dt
            end
        end

        sonic.x = (sonic.x - speed)
        increaseSpeed()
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