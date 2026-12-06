local spell, super = Class(Spell, "ban_hammer")

function spell:init()
    super.init(self)
    self.name = "Ban Hammer"

    self.cast_name = nil
    self.cost = 32
    self.target = "enemy"
    

end


function spell:onCast(u,t)
    local allbattlers = Game.battle.enemies
    local atk = u.chara:getStats(false)["attack"]
    local magic = u.chara:getStats(false)["magic"]
    local formula = 4 * (atk + magic / 2)
    t:hurt(formula, false)
    if #allbattlers ~= 1 then
        t.wave_override = "none"
    else
        t:inflictStatus("atklow", 1) -- add here an effect for attack decrease (written for myself)
    end
end

return spell
