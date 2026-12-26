local armor, super = Class(Item,"judgecore")

function armor:init()
    super.init(self)

    self.name = "JudgeCore"

    self.icon = "ui/armor"

    self.type = "armor"

    self.description = "Bronze plate with golden casing, has a faint yellow glow around it. Has a port on it..?"

    self.bonuses = {
        attack = 3,
        defense = 1,
        magic = 0
    }

    self.reactions = {
        rune = "The server definently needs this.",
        rylion = "Dude, this has 'MOD' written on it.",
        atlas = "I'm feeling more fair than ever!"
    } 



end


return armor