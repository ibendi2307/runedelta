local ev, super = Class(Event, "skiesbg")

function ev:init(data)
    super.init(self, data.x, data.y,20,20,data)

    self:setOrigin(0.5,0.5)

    self:setParallax(15)

    self:setSprite("background/Skies")
    self.sprite:setWrap(true)
end

function ev:update()
    super.update(self)
    
end

function ev:draw()
    super.draw(self)
end

return ev