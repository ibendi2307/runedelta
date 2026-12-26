local weapon, super = Class(Item,"metal_charm")

function weapon:init()
    super.init(self)

    self.name = "Metal Charm"

    self.icon = "ui/charm"

    self.type = "weapon"

    self.description = "It's shiny. Not much beside that."

    self.bonuses = {
        attack = 0,
        defense = 0,
        magic = 0
    }

    self.reactions = {
        rylion = "I already have a gold charm.",
        rune = "A bit rusty.",
        atlas = "Where do you expect me to put this on? My eye?"
    } 

    self.can_equip = {
        rune = true,
        runeNEW = true
    }


end


return weapon