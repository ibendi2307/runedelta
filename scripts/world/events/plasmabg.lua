local ev, super = Class(Event, "facbg")

function ev:init(data)
    super.init(self, data.x, data.y,20,20,data)
    self.risen = false
    self.timer = 0
    self:setOrigin(0.5,1)
    self:setParallax(0.1, 1)
    self:setScale(Game.world.width / 1000, Game.world.height / 1000)
    self:setPosition(Game.world.width / 2, Game.world.height * 2)
    self:setSprite("background/gradient_fac")
    self.sprite:setWrap(true, false)
    self.stayt = 0
end


function ev:update()
    super.update(self)

    self.timer = self.timer + 1

    if self.timer % 5 == 0 then
        print(self.timer % 100)
        if self.stayt > 0 then
            self.stayt = self.stayt - 1
            return
        end
        if self.risen == true then
        self.scale_y = self.scale_y / 1.02
        -- print("down")
            if self.scale_y <= Game.world.height / 1000 then
                self.risen = false
            end
        elseif self.scale_y <= Game.world.height / 1000 * 3 and not self.risen and self.stayt == 0 then
            --print("rise")
            self.scale_y = self.scale_y * 1.02
            if self.scale_y >= Game.world.height / 1000 * 3 then
                self.risen = true
                self.stayt = 5
            end
        end
    end
    if self.timer >= 999999 then
        self.timer = 0
    end

    if self.timer % 25 == 0 then
        local r = MathUtils.random(1, 12)
        if r <= 10 then
            Game.world:addChild(Plasmaparticle(MathUtils.random(0, Game.world.width), Game.world.height))
        end
    end

end

function ev:draw()
    super.draw(self)
end

return ev