local spell, super = Class(Spell, "pyroburst")

function spell:init()
    super.init(self)
    
    self.name = "PyroBurst"

    self.cast_name = nil
    self.cost = 32
    self.tags = {"BURNING"}
    self.target = "ally"
    self.description = "Envelope your party member in flames to empower.\nStackable up to 5 times."
    self.effect = "BOOST ATK\n& ATK SPD"


    

end

function spell:onCast(u,t)
    t:inflictStatus("burning", 2)
end

return spell