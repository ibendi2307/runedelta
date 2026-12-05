local spell, super = Class(Spell, "characterise")

function spell:init()

    super.init(self)
    self.name = "Characterise"

    self.cast_name = nil
    self.cost = 80  
    self.tags = {"SOUL CHANGE"}
    self.target = "party"
    




end


function spell:onCast(u,t)
    if u.chara:checkArmor("judgecore") then
        u:inflictStatus("judge", 2)
    elseif u.chara:checkArmor("resigncore") then
        u:inflictStatus("resign", 2)
    end
end

return spell


