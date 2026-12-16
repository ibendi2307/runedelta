local effect, super = Class(StatusCondition, "burning")

function effect:init()
    super.init(self)

    self.name = "BURNING"

    self.desc = "* BURNING WITH POWER. ATK & ATK SPD INCREASED"

    self.desc = "* BURNING WITH POWER. ATK & ATK SPD INCREASED. DEALS " .. 5 * 1 + 6 .. " DMG"

end



function effect:onMerge(battler, new)
    if battler.burnstack == nil then
        battler.burnstack = 2 
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 11
        battler.chara:addStatBuff("attack", 4, 4)
        self.desc = "* BURNING WITH POWER. ATK & ATK SPD INCREASED. DEALS " .. 5 * battler.burnstack + 6 .. " DMG"
    elseif battler.burnstack == 2 then
        battler.burnstack = 3
        battler.chara:addStatBuff("attack", 5, 5)
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 13
        self.desc = "* BURNING WITH POWER. ATK & ATK SPD INCREASED. DEALS " .. 5 * battler.burnstack + 6 .. " DMG"
    elseif battler.burnstack == 3 then
        battler.burnstack = 4
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 15
        battler.chara:addStatBuff("attack", 6, 6)
        self.desc = "* BURNING WITH POWER. ATK & ATK SPD INCREASED. DEALS " .. 5 * battler.burnstack + 6 .. " DMG"
    elseif battler.burnstack == 4 then
        battler.burnstack = 5
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 17
        battler.chara:addStatBuff("attack", 7, 7)
        self.desc = "* BURNING WITH POWER. ATK & ATK SPD INCREASED. DEALS  " .. 5 * battler.burnstack + 6 .. " DMG"
    end
    
end

---@param battler EnemyBattler

function effect:onStatus(battler)
    self.vfx = Game.battle:addChild(Fireaura(battler.x,battler.y - 40))
    self.vfx:setLayer(BATTLE_LAYERS["below_battlers"])
    battler.tick = 0
    local weapon = battler.chara:getWeapon()
    if battler.chara:getWeapon().bolt_speed == nil then
        battler.oldspeed = 8
    end
    if battler.oldspeed == nil then
        battler.oldspeed = 8
    end
    battler.oldspeed = battler.chara:getWeapon().bolt_speed
    print(weapon.bolt_speed)
    print(battler.oldspeed)
    weapon.bolt_speed = 9
    battler.chara:addStatBuff("attack", 2, 2)
end


function effect:onTurnStart(battler)
    if battler.burnstack == nil then
        battler:hurt(5 * 1 + 6, true)
    else
        battler:hurt(5 * battler.burnstack + 6, true)
    end
    
end

function effect:onCure(battler, reason)
    self.vfx:remove()
    local weapon = battler.chara:getWeapon()
    weapon.bolt_speed = battler.oldspeed
    print(battler.oldspeed)
    battler.chara:resetBuffs()
end


return effect