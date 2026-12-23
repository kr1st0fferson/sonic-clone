function love.load()
    winWidth = 500
    winHeight = 500
end

function love.update(dt)
end

function love.draw()
    pixelSize = 20

    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", winWidth/2, winHeight/2, pixelSize, pixelSize)
end