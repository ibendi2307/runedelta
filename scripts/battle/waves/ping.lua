local ping, super = Class(Wave)

function ping:onStart()
    -- Every 0.5 seconds...
    self.timer:every(1 / 2, function()
        local y = MathUtils.random(Game.battle.arena:getBottom(), Game.battle.arena:getTop())
        local x = MathUtils.random(Game.battle.arena:getLeft(), Game.battle.arena:getRight())
        local bullet = self:spawnBullet("smallbullet", x,y, 0, 0)
    end)
end


return ping