local effect, super = Class(EnemyStatusCondition, "atklow")

function effect:init ()
    super.init(self)
    
    self.default_turns = 1
	
	self.amplifier = 1
	
	-- The icon of the effect.
	self.icon = "ui/dagger"
	
	self.hidden = false
	
	self.ampadd = false

	self.old = nil



end

---@param battler EnemyBattler
function effect:onStatus(battler)
	self.old = battler.attack
    battler.attack = battler.attack * 0.75
end

function effect:onCure(battler)
    battler.attack = self.old
    
end

return effect