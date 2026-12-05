return {
    ---@param cutscene WorldCutscene
    leon_talks = function(cutscene, event)

        cutscene:text("* Rylion decided he's\nnot shy of talking anymore.")
        cutscene:text("* Heya.", "neutral", "rylion")
        cutscene:text("* I talk now.", "neutral_away", "rylion")

        local ralsei = cutscene:getCharacter("ralsei")
        local susie = cutscene:getCharacter("susie")
        local noelle = cutscene:getCharacter("noelle")

        if susie and ralsei and noelle then
            cutscene:text("* Uhhh...", "nervous", "susie")
            cutscene:text("* WHO[wait:1] are you? Exactly?", "neutral", "susie")

            cutscene:text("* We've been walking around for \na while now.", "neutral", "rylion")
            cutscene:text("* And you're just now asking that?..", "disbelief", "rylion")

            cutscene:text("* I mean...[wait:1] \nyou just now started talking.", "confused_surprise_b", "noelle")
            cutscene:text("* Obviously we'll start asking questions!", "confused_surprise", "noelle")

            cutscene:text("* Fair enough.", "squint", "rylion")

            cutscene:text("* Are you answering my question or what?", "suspicious", "susie")

            cutscene:text("* Okay, jeez, be patient.", "neutral_away", "rylion")
            cutscene:text("* I'm Leon. But, I prefer Rylion.", "closed", "rylion")

            cutscene:text("* A pleasure to meet you then, Rylion!", "blush_smile", "ralsei")
            
            



        return
        end
    end
}