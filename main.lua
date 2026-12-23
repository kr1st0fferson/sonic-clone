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

    maxSpeed = 8    -- placeholder value lol
end

-- i miss the sun

function love.update(dt)
    -- to move right
    if love.keyboard.isDown("right") then
        direction = 'right'

        timer = timer + dt
        if timer >= 0.15 then      -- speed will increase every 0.15 second(s)
            timer = 0
            if speed <= maxSpeed then
                speed = speed + 0.25
            end
        end
        -- increases sonic's speed
        sonic.x = (sonic.x + speed)
    end

    if love.keyboard.isDown("left") then
        direction = 'right'

        sonic.x = (sonic.x - speed)

        timer = timer + dt
        if timer >= 0.15 then      -- speed will increase every 0.15 second(s)
            timer = 0
            if speed ~= 3 then
                speed = speed + 0.15
            end
        end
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