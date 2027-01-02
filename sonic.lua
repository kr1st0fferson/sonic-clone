-- lua turns the 'Objext:extend()' into Object.extend(Object)
Sonic = Object:extend()

function Sonic:new()    -- lua turns this into Sonic.new(self)
    self.width = 10
    self.height = 10
    self.size = 40
    self.x = 10
    self.y = 390
    self.ground = self.y  -- makes sonic land on the platform
    self.y_velocity = 0    -- whenever sonic hasnt jumped yet, the y-axis velocity will be 0
    self.jumpHeight = -380 -- height sonic can reach
    self.gravity = -700    -- when sonic falls, he will descend at this rate
end

function Sonic:update(dt)
end