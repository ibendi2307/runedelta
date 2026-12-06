local weapon, super = Class(Item,"red_dagger")

function weapon:init()
    super.init(self)

    self.name = "Red Dagger"

    self.icon = "gui/dagger"

    self.type = "weapon"

    self.description = "Actually, it's more of an orange dagger."

    self.bonuses = {
        attack = 0,
        defense = 0,
        magic = 0
    }

    self.reactions = {

        rylion = "Made this myself.",
        rune = "That's very sharp... How do I put it on?",
        runeNEW = "That's very sharp... How do I put it on?"


    } -- you can add reactions here like: susie = "Uhhh... Ok." ; and so on


    self.can_equip = {
        rylion = true
    }

end


return weapon