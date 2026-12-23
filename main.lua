function love.load()
    winWidth = 500
    winHeight = 500

    speed = 2

    sonic = {}
    sonic.size = 20
    sonic.x = winWidth/2
    sonic.y = winHeight/2
end

function love.update(dt)
    if love.keyboard.isDown("right") then
        sonic.x = (sonic.x + speed)
    end
end

function love.draw()
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end