local weapon, super = Class(Item,"diamond_dagger")

function weapon:init()
    super.init(self)

    self.name = "Diamond Dagger"

    self.icon = "ui/dagger"

    self.type = "weapon"

    self.description = "Diamond dagger made from cubes."

    self.bonuses = {
        attack = 2,
        defense = 0,
        magic = -1
    }

    self.reactions = {

        rylion = "Neat.",
        rune = "Shiny. Maybe I could have a pin from diamonds.",
        runeNEW = "That's very sharp... How do I put it on?"


    } -- you can add reactions here like: susie = "Uhhh... Ok." ; and so on

    self.bolt_speed = 8

    self.can_equip = {
        rylion = true
    }

end


return weapon