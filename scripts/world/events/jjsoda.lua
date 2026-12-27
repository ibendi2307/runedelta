local ev, super = Class(Interactable, "soda")

function ev:init(x, y, properties)
    super.init(self, x, y, nil, properties)
    self:setSprite("objects/jjsoda")
end

function ev:onInteract(plr,dir)
    Game.world:startCutscene("soda","jjs")
end

return ev