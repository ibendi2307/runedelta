local effect, super = Class(StatusCondition, "crshield")

function effect:init()
    super.init(self)

    self.name = "Crystal Shield"

    self.desc = "* Breaks after one hit by fully absorbing it"

    self.vfx = nil
end

function effect:onStatus(battler)
    self.vfx = Game.battle:addChild(CrystalShield(battler.x,battler.y - 40))
    self.vfx:setLayer(BATTLE_LAYERS["above_battlers"])
    
end

function effect:onHurt(battler, amount)
    battler:cureStatus("crshield")
	return 0 * amount
end

function effect:onCure(battler)
    self.vfx:remove()
end



return effect