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

    -- resets
    if love.keyboard.isDown("space") then
        love.load()
    end
end

function love.draw()
    love.graphics.setColor(0,0,1)
    love.graphics.rectangle("fill", sonic.x, sonic.y, sonic.size, sonic.size)
end