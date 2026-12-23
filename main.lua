function love.load()
    winWidth = 500
    winHeight = 500

    speed = 10

    sonic = {}
    sonic.size = 20
    sonic.x = winWidth/2 - sonic.size
    sonic.y = winHeight/2 - sonic.size
end

function love.update(dt)
    function love.keypressed(key)
        if key == "right" then
            sonic.x = sonic.x + speed * dt
        end
    end
end

function love.draw()
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end