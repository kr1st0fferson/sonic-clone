function love.load()
    winWidth = 500
    winHeight = 500

    speed = 1

    sonic = {}
    sonic.size = 20
    sonic.x = 0
    sonic.y = winHeight/2

    timer = 0
end

function love.update(dt)
    if love.keyboard.isDown("right") then
        sonic.x = (sonic.x + speed)

        timer = timer + dt
        if timer >= 1 then
            timer = 0
            speed = speed + 2
        end
    end
end

function love.draw()
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end