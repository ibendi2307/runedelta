local effect, super = Class(StatusCondition, "resign")

function effect:init()
    super.init(self)

    self.name = "Resign"

    self.desc = "* Change soul to Cyan Soul"
end

function effect:onActionsEnd(battler)
    Game.battle.timer:afterCond(function ()
        if Game.battle.soul ~= nil then
            return true
        else
            return false
        end
    end, function ()
        Game.battle.timer:after(0.5, function ()  -- Stupidly Coded. Needs actual function when soul loads.
            local nsoul = CyanSoul()
            Game.battle:swapSoul(nsoul)
        end)
    end)
end


return effect