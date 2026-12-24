local obj, super = Class(Object)


function obj:init(x,y)
    super.init(self,x,y)

    self:setSprite("effects/fireaura")
    self:setOrigin(0.5,0.5)
    self:setScale(1.25)
    
    
end

function obj:update ()
    super.update(self)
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