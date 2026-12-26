local weapon, super = Class(Item,"fancy_dagger")

function weapon:init()
    super.init(self)

    self.name = "Fancy Dagger"

    self.icon = "ui/dagger"

    self.type = "weapon"

    self.description = "Dagger with a decorated handle and a twisted blade."

    self.bonuses = {
        attack = 0,
        defense = 0,
        magic = 0
    }

    self.reactions = {

        rylion = "I'm liking this.",
        rune = "Too fancy for my liking.",
        atlas = "So hard to hold, it's falling through my fingers!"


    } -- you can add reactions here like: susie = "Uhhh... Ok." ; and so on


    self.can_equip = {
        rylion = true
    }

end


return weapon