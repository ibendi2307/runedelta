local effect, super = Class(EnemyStatusCondition, "atklow")

function effect:init ()
    super.init(self)
    
    self.default_turns = 1
	
	self.amplifier = 1
	
	-- The icon of the effect.
	self.icon = "ui/dagger"
	
	self.hidden = false
	
	self.ampadd = false




end

---@param battler EnemyBattler
function effect:onStatus(battler)
    battler.attack = battler.attack * 0.75
end

function effect:onCure(battler)
    battler.attack = battler.attack / 0.75
    
end

return effect