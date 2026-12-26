local Dummy, super = Class(Encounter)

function Dummy:init()
    super.init(self)

    -- Text displayed at the bottom of the screen at the start of the encounter
    self.text = "* Pingel faces you!"

    -- Battle music ("battle" is rude buster)
    self.music = "battleR"
    -- Enables the purple grid battle background
    self.background = true

    -- Add the PINGEL enemy to the encounter
    self:addEnemy("pingel")

end


return Dummy