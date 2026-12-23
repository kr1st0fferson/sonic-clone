function love.load()
    winWidth = 500
    winHeight = 500

    speed = 1
    
    sonic = {}
    sonic.size = 20
    sonic.x = winWidth/2 - sonic.size
    sonic.y = winHeight/2 - sonic.size

    
end

function love.update(dt)
    
end

function love.draw()
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end