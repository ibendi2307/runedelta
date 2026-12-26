local weapon, super = Class(Item,"silent_hammer")

function weapon:init()
    super.init(self)

    self.name = "Silent Hammer"

    self.icon = "ui/charm"

    self.type = "weapon"

    self.description = "Black hammer with a microphone installed! The microphone is not functional from all the slamming."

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
        atlas = true,
    }


end


return weapon