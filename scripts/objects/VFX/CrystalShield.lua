local obj, super = Class(Object)



function obj:init(x,y)
    super.init(self,x,y)

    self:setSprite("effects/crystal")
    self:setOrigin(0.5,0.5)
    self:setScale(0.5)
    
    
end



function obj:setSprite(sprite)
    if self.sprite then
        self.sprite:remove()
    end
    self.sprite = Sprite(sprite, 0, 0)
    self:addChild(self.sprite)
    self:setSize(self.sprite:getSize())
    self.sprite:setColor(1,1,1, 0.5)
end

return obj