local weapon, super = Class(Item,"metal_charm")

function weapon:init()
    super.init(self)

    self.name = "M. CHRM"

    self.type = "weapon"

    self.description = "Basic Charm"

    self.bonuses = {
        attack = 0,
        defense = 0,
        magic = 0
    }

    self.reactions = {

    } 

    self.can_equip = {
        rune = true
    }


end


return weapon