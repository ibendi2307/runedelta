return {
    -- The inclusion of the below line tells the language server that the first parameter of the cutscene is `WorldCutscene`.
    -- This allows it to fetch us useful documentation that shows all of the available cutscene functions while writing our cutscenes!

    ---@param cutscene WorldCutscene
    jjs = function(cutscene, event)
        -- Open textbox and wait for completion
        cutscene:text("* There are some soda cans lying on the ground.")

        local atlas = cutscene:getCharacter("atlas")
        if atlas then
            cutscene:text("Huh.[wait:5].[wait:5].[wait:5]\n What are these.[wait:5].[wait:5].", "atlas")
            cutscene:text("Strange. It feels like I had these kind of soda cans before.[wait:5].[wait:5].", "atlas")
            
        end

        cutscene:text("* You decided that taking one wouldn't hurt.")
        cutscene:text("* Take it?")
        local option = cutscene:choicer({"Take", "Do not"})

        if option == 1 then
            cutscene:text("* Got the JJSoda!")
            Game.inventory:tryGiveItem('jjsoda')
            Game:setFlag("SodaAcq", true)
            Game.world:getEvent(1):remove()
        else
            cutscene:text("* You decided it's best to leave it alone.")
        end
    end
}   
