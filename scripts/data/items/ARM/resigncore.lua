local armor, super = Class(Item,"resigncore")

function armor:init()
    super.init(self)

    self.name = "ResignCore"

    self.type = "armor"

    self.description = "PlaceHolder"

    self.bonuses = {
        attack = 0,
        defense = 0,
        magic = 0
    }

    self.reactions = {

    } 



end


return armor