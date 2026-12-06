local armor, super = Class(Item,"judgecore")

function armor:init()
    super.init(self)

    self.name = "JudgeCore"

    self.icon = "ui/armor"

    self.type = "armor"

    self.description = "Bronze plate with golden casing, has a faint yellow glow around it. Has a port on it..?"

    self.bonuses = {
        attack = 0,
        defense = 0,
        magic = 0
    }

    self.reactions = {

    } 



end


return armor