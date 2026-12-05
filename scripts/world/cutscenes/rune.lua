return {
    ---@param cutscene WorldCutscene
    Isu = function (cutscene)
        local rune = cutscene:getCharacter("rune")
        if rune then
        cutscene:look(rune, "up")
        cutscene:wait(cutscene:text("* Rune gained 0 XP and 8 Gold", {advance = true, skip = false}))
        cutscene:alert(rune)
        cutscene:wait(cutscene:text("* Who said that?", {advance = true, skip = false}))
        cutscene:wait(3)
        cutscene:look(rune, "down")
        local Dtxt = DialogueText("[style:GONER][speed:0.25]I SEE YOU", rune.x - 310, rune.y,SCREEN_WIDTH, 480, {align = "center", font_size = 140})
        Dtxt.layer = 13
        Game.world:addChild(Dtxt)
        while not Dtxt:isDone() do
            cutscene:wait(0)
        end
        cutscene:mapTransition("room2")
        love.window.minimize()



        
        

        end
    end
}