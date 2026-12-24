local weapon, super = Class(Item,"diamond_dagger")

function weapon:init()
    super.init(self)

    self.name = "Diamond Dagger"

    self.icon = "ui/dagger"

    self.type = "weapon"

    self.description = "A pixelated diamond dagger with a wooden handle."

    self.bonuses = {
        attack = 3,
        defense = 0,
        magic = -1
    }

    self.reactions = {

        rylion = "Noice.",
        rune = "Wouldn't diamonds fit more as accessories?",
        atlas = "Rich find! Would prefer a diamond hammer, though..."

    } -- you can add reactions here like: susie = "Uhhh... Ok." ; and so on

    self.bolt_speed = 8

    self.can_equip = {
        rylion = true
    }

end


return weapon