local spell, super = Class(Spell, "ban_hammer")

function spell:init()
    super.init(self)
    self.name = "Ban Hammer"

    self.cast_name = nil
    self.cost = 32
    self.target = "enemy"
    

end


function spell:onCast(u,t)
    
end

return spell
