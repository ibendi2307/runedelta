local effect, super = Class(EnemyStatusCondition, "atklow")

function effect:init ()
    super.init(self)
    

    self.name = "Damage Reduction"



end

---@param battler EnemyBattler
function effect:onStatus(battler)
    battler.attack = battler.attack * 0.75
end

function effect:onCure(battler)
    battler.attack = battler.attack / 0.75
    
end

return effect