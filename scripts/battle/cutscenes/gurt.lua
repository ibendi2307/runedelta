return {
    ---@param cutscene BattleCutscene

    evil_ralsee = function(cutscene, battler, enemy)

        cutscene:text("* Heh... Kris.[wait:1.5]\n I think I...", "surprise_smile", "ralsei")

        cutscene:text("*  I'm [color:red,style:dark,shakc:10]EVIL[color:reset,style:reset,shake:reset] now.", "roaring", "ralsei")


         local ralsei = cutscene:getCharacter("ralsei")

        ralsei:setAnimation({ "battle/spell", 0.05, false })
        Assets.playSound("spellcast")
        cutscene:text("* Ralsei cast SPELL THAT KILLS YOU!")
        cutscene:wait(0.5)
        
        Assets.playSound("damage")
        Assets.playSound("ominous")

         local susie = cutscene:getCharacter("susie")

        enemy:onDefeatFatal(999, battler)
        susie:setAnimation({ "shock_right", 0.15, false })
        ralsei:setAnimation({ "battle/idle", 0.15, false })
        Assets.playSound("sussurprise")


        Game.battle.encounter.music = "none"

         if susie then
             cutscene:wait(1.5)

        cutscene:text("* .[wait:1] .[wait:1] .", "shock", "susie")
        cutscene:text("* .[wait:1] .[wait:1] .", "shock_nervous", "susie")

        cutscene:text("* Something wrong,[wait:2] Susie?", "pleading", "ralsei")
        ralsei:setAnimation({ "laugh", 0.15, false })

        cutscene:text("* Dude.", "angry_unsure", "susie")
        cutscene:text("* You just....", "angry_down", "susie")

        cutscene:text("* [color:red,style:dark,shakc:10]GENOCIDED[color:reset,style:reset,shake:reset] that guy!\n* [wait:2]Like[wait:1] what the fuck?!", "angry_down", "susie")

        cutscene:text("* Susie.", "no_glasses_closed", "ralsei")
        ralsei:setAnimation({ "walk_unhappy/up1", 0, false })
        cutscene:text("* We are rated T, [wait:1.5] for teens.", "no_glasses_closed", "ralsei")

        cutscene:text("* You just swore!", "determined_up_open", "ralsei")

        cutscene:text("* RALSEI! YOU JUST KILLED A PERSON!", "angry", "susie")
        cutscene:text("* THE GAME WON'T BE FUCKING T RATED\n* ANYWAY!", "angry", "susie")

        cutscene:text("* That's it...", "angry_surprise", "ralsei")
                 susie:setAnimation({ "shock_down", 0.15, false })
        cutscene:text("* I'm BANISHING you from this game!", "angrier", "ralsei")

        cutscene:text("* Because you said the F-word.", "blush_smile", "ralsei")

        cutscene:text("* Ralsei I SWEAR TO GAs-", "angry", "susie")
        

         susie:setAnimation({ "exasperated_right", 0.15, false })

        
        cutscene:text("* Ralsei cast SPELL THAT KILLS YOU!")
         ralsei:setAnimation({ "battle/spell", 0.05, false })
        Assets.playSound("spellcast")
        cutscene:wait(0.5)

        susie:hurt(999, true, {1,0,0}, {swoon = true})
        Assets.playSound("damage")
        Assets.playSound("ominous")
        

        cutscene:wait(3)
        ralsei:setAnimation({ "battle/idle", 0.15, false })
        cutscene:text("* Kris.", "smile_b", "ralsei")
        cutscene:text("* You better keep that fucking \nmouth of yours filtered.", "surprise_neutral", "ralsei")
        cutscene:text("* We don't want to lose that T ranking,\n do we?", "wink", "ralsei") 

        cutscene:text("* You had no words before this.")
        cutscene:text("* You for sure won't after this.")

        Game:removePartyMember("susie")
         end
    end
}