---Resets every box pushing puzzle in the room
---@param event TileButton The event that executes this script
return function(event)
    -- Since we're calling this script from a Tile Button, we only get the event

    -- This will make it so the TileButton can't be activated by 
    -- the followers, only by the player
    -- We can't configure this in the properties since the `blocks` 
    -- property only tells if the button can be activated 
    -- by the player AND followers not one or the other.
    event.npc_activated = false
    Assets.playSound("noise")
    Assets.playSound("him_quick")
    -- Get every PushBlock in the current scene and reset it to its default position
    for _, pushblock in ipairs(Game.stage:getObjects(PushBlock)) do
        pushblock:reset()
    end

    -- Prevents the player from moving while the blocks are resetting, if you don't do this, the player
    -- can step where the blocks are supposed to go and get stuck in the collision.
    Game.lock_movement = true
    Game.world.timer:after(.4, function ()
        Game.lock_movement = false
    end)
end