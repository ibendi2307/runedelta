local spell, super = Class(Spell, "overcharge")



function spell:init()
    super.init(self)
    
    self.name = "Overcharge"

    self.cast_name = nil
    self.cost = 48
    self.target = "party"
    self.description = "Envelope your party member in flames to empower.\nStackable up to 5 times."
    self.effect = "BOOST ATK\n& ATK SPD"


    
end



return spell