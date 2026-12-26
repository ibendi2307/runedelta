return {
    -- The inclusion of the below line tells the language server that the first parameter of the cutscene is `WorldCutscene`.
    -- This allows it to fetch us useful documentation that shows all of the available cutscene functions while writing our cutscenes!

    ---@param cutscene WorldCutscene
    fall = function(cutscene, event)
        --- how was the fall
        local rylion = cutscene:getCharacter("rylion")
        cutscene:setAnimation('rylion', 'ball')
        cutscene:wait(cutscene:slideTo('rylion', 'fall', 0.75, 'in-sine'))

        cutscene:setAnimation('rylion', 'battle/defeat')
        cutscene:shakeCamera(6, 0)
        Assets.playSound('impact', 2, 0.95)
        cutscene:wait(3)
        if Game:getFlag("SodaSecret") == false then
            cutscene:setSpeaker(rylion)
            cutscene:text("* Ugh...", "shadowed")
            cutscene:text("* Should've known climbing random trusses isn't a good idea.", "neutral_away")
            cutscene:text("* Welp, [wait:1]I hope Atlas won't be mad at me for taking a detour anyway.", "closed")

        end
        cutscene:resetSprite('rylion')
        Game:setFlag("SodaSecret", true)

    end
}   
