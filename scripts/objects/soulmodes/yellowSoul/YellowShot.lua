local object, super = Class(Object)

function object:init(x, y, angle) 
    super.init(self,x,y,10,10)
    self.layer = BATTLE_LAYERS["above_bullets"]
    self.rotation = angle
    self:setOrigin(0.5,0.5)
    self:setSprite("souls/yellow/yellow_bullet")
    self:setHitbox(1,1,10,10)
    self:setScale(2)

    self.physics = {
        speed = 16,
        direction = angle
    }

    self.damage = 1
    self.bulletshit = {}
end


function object:update()
    super.update(self)
    local sx, sy = self:localToScreenPos()
    if (sx >=  SCREEN_WIDTH + self.sprite.width)
    or (sx <=             0 - self.sprite.width)
    or (sy >= SCREEN_HEIGHT + self.sprite.width)
    or (sy <=             0 - self.sprite.width)
    then
        self:remove()
    end


    local bullets = TableUtils.filter(Game.stage:getObjects(Bullet), function (v)
        if self.bulletshit[v] then return false end
        return true
    end)

    for _, bullet in ipairs(bullets) do
        if self:collidesWith(bullet) and bullet.hp ~= nil then
            if bullet.hp > 1 then
                bullet.hp = bullet.hp - self.damage
            else
                bullet:remove()
            end
            self:remove()
            print("removed by collision")
        end
    end

end







function object:destroy()
    
end


function object:setSprite(sprite)
    if self.sprite then
        self.sprite:remove()
    end
    self.sprite = Sprite(sprite, 0, 0)
    self:addChild(self.sprite)
    self:setSize(self.sprite:getSize())
end


return object