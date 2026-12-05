local Soul, super = Class(Soul)

function Soul:init(x, y, angle)
    super.init(self, x, y, angle)

    self.color = {1,1,0}
    self.rotation = (angle or 0) - math.pi/2

    self.holdtimer = 0 -- implement charge shots 
    self.charge_sfx = nil

    self.charge_speed = 1
end


function Soul:update()
    super.update(self)
    print(self.hold_timer)
    if Input.pressed("confirm") and self.holdtimer == 0 then
        self:FireShoot("basic")
    end

 --[[  if Input.released("confirm") then
        self.hold_timer = 0
        if self.charge_sfx then
            self.charge_sfx:stop()
            self.charge_sfx = nil
        end
        if self.holdtimer < 40 and self.holdtimer > 10 then
            self:FireShoot("basic")
        elseif self.holdtimer >= 40 then
            self:FireShoot("big")
        end
    end

    if Input.down("confirm") then
        self.holdtimer = self.holdtimer + self.charge_speed*DTMULT
        if self.holdtimer >= 20 and not self.charge_sfx then
            self.charge_sfx = Assets.getSound("chargeshot_charge")
            self.charge_sfx:setLooping(true)
            self.charge_sfx:setPitch(0.1)
            self.charge_sfx:setVolume(0)
            local timer = 0
                Game.battle.timer:during(2/3, function()
                    timer = timer + DT
                    if self.charge_sfx then
                        self.charge_sfx:setVolume(MathUtils.rangeMap(timer, 0,2/3, 0,0.3))
                    end
                end, function()
                    if self.charge_sfx then
                        self.charge_sfx:setVolume(0.3)
                    end    
                end)
                self.charge_sfx:play()
        end
    end]]

    if Input.pressed("cancel") then
        self.rotation = self.rotation - math.pi/2
    end


    if Input.pressed("menu") then
        self.rotation = self.rotation + math.pi/2
    end
end



function Soul:FireShoot(type)
    local shot
    if type == "basic" then
        if #Game.stage:getObjects(YellowShot) >= 3 then return end
        print(#Game.stage:getObjects(YellowShot))
        shot = Game.battle:addChild(YellowShot(self.x, self.y, self.rotation + math.pi/2))
        Assets.playSound("heartshot")
    end
end

return Soul