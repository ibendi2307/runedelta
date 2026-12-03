local effect, super = Class(StatusCondition, "burning")

function effect:init()
    super.init(self)

    self.name = "BURNING"

    self.desc = "* BURNING WITH POWER. ATK & ATK SPD INCREASED"
end



function effect:onMerge(battler, new)
    if battler.burnstack == nil then
        battler.burnstack = 2 
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 11
        battler.chara:addStatBuff("attack", 4, 4)
    elseif battler.burnstack == 2 then
        battler.burnstack = 3
        battler.chara:addStatBuff("attack", 5, 5)
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 13
    elseif battler.burnstack == 3 then
        battler.burnstack = 4
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 15
        battler.chara:addStatBuff("attack", 6, 6)
    elseif battler.burnstack == 4 then
        battler.burnstack = 5
        print(battler.burnstack)
        local weapon = battler.chara:getWeapon()
        weapon.bolt_speed = 17
        battler.chara:addStatBuff("attack", 7, 7)
    end
    
end

function effect:onStatus(battler)
    battler.tick = 0
    local weapon = battler.chara:getWeapon()
    battler.oldspeed = battler.chara:getWeapon().bolt_speed
    if battler.oldspeed == nil then
        battler.oldspeed = 8
    end
    print(weapon.bolt_speed)
    print(battler.oldspeed)
    weapon.bolt_speed = 9
    battler.chara:addStatBuff("attack", 2, 2)
end




function effect:onUpdate(b)
    super.onUpdate(self)
    b.tick = b.tick + 1

    local tickmult = 1
    local dmgmult = 1

    if  b.burnstack ~= nil then
        tickmult = b.burnstack * 0.1
    end

    if  b.burnstack ~= nil then
        dmgmult = b.burnstack
    end



    if b.tick % 100 * tickmult == 0 then
        b:hurt(1 * dmgmult,true)
    end

    if b.tick == 2000 then
        b.tick = 0
    end
    

end

function effect:onCure(battler, reason)
    local weapon = battler.chara:getWeapon()
    weapon.bolt_speed = battler.oldspeed
    print(battler.oldspeed)
    battler.chara:resetBuffs()
end


return effect