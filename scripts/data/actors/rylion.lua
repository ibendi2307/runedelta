local actor, super = Class(Actor, "rylionact")

function actor:init()
    super.init(self)

    self.name = "Leon"

    self.color = {1, 0.32, 0}

    --change when overworld sprites will be implemented

    self.width = 33
    self.height = 52

    self.hitbox = { 5, 38.5, 23, 14 }

    ------
    
    self.path = "party/rylion"

    self.default = "walk"

    self.voice = nil

    self.portrait_path = "face/rylion"

    self.portrait_offset = {-15, -10}

    self.can_blush = true

    self.talk_sprites = {}

    self.animations = {
        ["battle/idle"]         = {"battle/idle", 0.2, true},

        ["ball"]                = {"ball", 0.2, true},
        ["jump_ball_slow"]      = {"ball", 0.1, true},

        ["battle/attack"]       = {"battle/attack", 1/15, false},
        ["battle/act"]          = {"battle/act", 1/15, false},
        ["battle/spell"]        = {"battle/act", 1/15, false},
        ["battle/item"]         = {"battle/item", 1/12, false, next="battle/idle"},
        ["battle/spare"]        = {"battle/act", 1/15, false, next="battle/idle"},

        ["battle/attack_ready"] = {"battle/attackready", 0.2, true},
        ["battle/act_ready"]    = {"battle/actready", 0.2, true},
        ["battle/spell_ready"]  = {"battle/spellready", 0.2, true},
        ["battle/item_ready"]   = {"battle/itemready", 0.2, true},
        ["battle/defend_ready"] = {"battle/defend", 1/15, true},

        ["battle/act_end"]      = {"battle/idle", 1/15, false, next="battle/idle"},

        ["battle/hurt"]         = {"battle/hurt", 1/15, false, temp=true, duration=0.5},
        ["battle/defeat"]       = {"battle/defeat", 1/15, false},
        ["battle/swooned"]      = {"battle/defeat", 1/15, false},

        ["battle/transition"]   = {"battle/transition", 0.2, true},
        ["battle/intro"]        = {"battle/attack", 1/15, true},
        ["battle/victory"]      = {"battle/victory", 1/10, false},
        ["battle/transition_out"] = {"battle/transition", 1/15, false}
    }


    self.offsets = {
        ["battle/attackready"] = {3, 2},
        ["battle/attack"] = {-10, -7},
        ["battle/itemready"] = {7, 0},
        ["battle/item"] = {7, -15},
        ["battle/spellready"] = {-17, -29},
        ["ball"] = {2, 10}
    }

end

function actor:onTextSound(node,state)
    
    Assets.playSound("blips/rylion")
end



return actor