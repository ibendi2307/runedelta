local armor, super = Class(Item,"resigncore")

function armor:init()
    super.init(self)

    self.name = "ResignCore"

    self.icon = "ui/armor"

    self.type = "armor"

    self.description = "Metal plate with cyan casing, has a faint cyan glow around it. Has a port on it..?"

    self.bonuses = {
        attack = 0,
        defense = 0,
        magic = 0
    }

    self.reactions = {

    } 



end


return armor