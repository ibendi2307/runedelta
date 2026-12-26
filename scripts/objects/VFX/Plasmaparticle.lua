local obj, super = Class(Object)



function obj:init(x,y)
    super.init(self,x,y)

    self:setSprite("background/particle_fac")
    self:setOrigin(0.5,0.5)
    self:setScale(MathUtils.random(0.5,1.5))
    self.physics.speed_y = - love.math.random(5, 10)

    self.orig_x = x
    self.wave_magnitude = 24
    self.wave_speed = love.math.random(2, 5)
    self.random_offset = love.math.random()
end


function obj:update ()
    super.update(self)
    local time_value = Kristal.getTime() + self.random_offset

    local disp_x = Utils.wave(time_value * self.wave_speed, -self.wave_magnitude, self.wave_magnitude)
    self.x = self.orig_x + disp_x
    if self.y < 0 then
        self:remove()
    end
end

function obj:setSprite(sprite)
    if self.sprite then
        self.sprite:remove()
    end
    self.sprite = Sprite(sprite, 0, 0)
    self.sprite:play(1/10, true)
    self:addChild(self.sprite)
    self:setSize(self.sprite:getSize())
end

return obj