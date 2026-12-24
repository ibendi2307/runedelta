local armor, super = Class(Item,"resigncore")

function armor:init()
    super.init(self)

    self.name = "ResignCore"

    self.icon = "ui/armor"

    self.type = "armor"

    self.description = "Metal plate with cyan casing, has a faint cyan glow around it. Has a port on it..?"

    self.bonuses = {
        attack = 1,
        defense = 3,
        magic = 0
    }

    self.reactions = {
        rune = "It's satisfying to look at...",
        rylion = "Boring.",
        atlas = "Huh, I needed this for a while."

    } 



end


return armor