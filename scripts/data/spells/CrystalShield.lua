local spell, super = Class(Spell, "crystal_shield")

function spell:init()

    super.init(self)
    self.name = "Crystal Shield"

    self.cast_name = nil
    self.cost = 64  
    self.target = "ally"
    




end


function spell:onCast(u,t)
    t:inflictStatus("crshield")
end



return spell