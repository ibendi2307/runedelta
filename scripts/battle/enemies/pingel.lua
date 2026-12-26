local Pingel, super = Class(EnemyBattler)

function Pingel:init()
    super.init(self)

    -- Enemy name
    self.name = "Pingel"
    -- Sets the actor, which handles the enemy's sprites (see scripts/data/actors/dummy.lua)
    self:setActor("pingel")

    -- Enemy health
    self.max_health = 140
    self.health = 140
    -- Enemy attack (determines bullet damage)
    self.attack = 5
    -- Enemy defense (usually 0)
    self.defense = 0
    -- Enemy reward
    self.money = 80

    self:setAnimation({ "pingel_idle", 0.25, true })

    -- Mercy given when sparing this enemy before its spareable (20% for basic enemies)
    self.spare_points = 20

    -- List of possible wave ids, randomly picked each turn
    self.waves = {
        "basic",
        "aiming"
    }

    -- Dialogue randomly displayed in the enemy's speech bubble
    self.dialogue = {
        "NOTICE ME!!!",
        "I'm VERY important!",
        "How DARE you ignore me?!"
    }

    -- Check text (automatically has "ENEMY NAME - " at the start)
    self.check = "AT 5 DF 0\n* A red ball with legs\n* It's fuming! And it's begging for attention."

    -- Text randomly displayed at the bottom of the screen each turn
    self.text = {
        "* You feel the urge to check your DMs..",
        "* The power of ignorance is\nin the air.",
        "* !!!!!!!!!!!!!!",
    }
    -- Text displayed at the bottom of the screen when the enemy has low health
    self.low_health_text = "* Pingel seems to finally shut up."

    -- Register act called "Smile"
    self:registerAct("Read")
    -- Register party act with Ralsei called "Tell Story"
    -- (second argument is description, usually empty)
    self:registerAct("Mark as read")
end

function Pingel:onAct(battler, name)
    if name == "Read" then
        -- Give the enemy 100% mercy
        self:addMercy(100)
        -- Change this enemy's dialogue for 1 turn
        self.dialogue_override = "FINALLY!"
        -- Act text (since it's a list, multiple textboxes)
        return {
            "* You read Pingel's message.[wait:5]\n* It's satisfied!",
        }

    elseif name == "Mark as read" then
        -- Loop through all enemies
        for _, enemy in ipairs(Game.battle.enemies) do
            -- Make the enemy tired
            enemy:setTired(true)
        end
        return "* You slapped a sticker that says 'READ' onto Pingel's face.\n It's even more angry. And [color:blue,style:dark]TIRED[color:reset,style:reset] of you, too."

    elseif name == "Standard" then --X-Action
        -- Give the enemy 50% mercy
        self:addMercy(50)
        if battler.chara.id == "ralsei" then
            Game.battle:startActCutscene("gurt", "evil_ralsee")
        return
        elseif battler.chara.id == "susie" then
            -- S-Action: start a cutscene (see scripts/battle/cutscenes/dummy.lua)
            Game.battle:startActCutscene("dummy", "susie_punch")
           return
        else
            return ""
        end
    end

    -- If the act is none of the above, run the base onAct function
    -- (this handles the Check act)
    return super.onAct(self, battler, name)
end

return Pingel