local weapon, super = Class(Item,"nitro_pin")

function weapon:init()
    super.init(self)

    self.name = "Nitro Pin"

    self.icon = "ui/charm"

    self.type = "weapon"

    self.description = "A pink gem with a slight whirl of wind revolving around it."

    self.bonuses = {
        attack = 0,
        defense = 2,
        magic = 3
    }

    self.reactions = {
        rylion = "What's the point of nitro, anyway?",
        rune = "Do I look extra flashy now?",
        atlas = "No thanks. I already HAVE nitro."
    } 

    self.can_equip = {
        rune = true,
        runeNEW = true
    }


end


return weapon