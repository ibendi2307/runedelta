local character, super = Class(PartyMember, "rylion")

function character:init()
    super.init(self)

    self.name = "Leon"

    self:setActor("rylionact")

    self.level = Game.chapter

    self.title = "Fire Lion\nThe first one here."
    self.soul_priority = 1
    self.soul_color = {1, 0.32, 0}
    self.color = {1, 0.32, 0}

    self.has_spells = true
    self.has_act = false
    self:addSpell("pyroburst")
    self.has_xact = true

    self.xact_color = {1, 0.32, 0}
    self.attack_bar_color = {1, 0.32, 0}
    self.attack_box_color = {1, 0.32, 0}
    self.attack_sprite = "effects/claw"
    self.menu_icon = "party/rylion/head"
    self.head_icons = "party/rylion/icon"
    self.name_sprite = "party/rylion/name"
    self.xact_name = "L-Action"

    self.menu_icon_offset = {0, 
    2}

    self.health = 100

    

    self.stats = {
        health = 100,
        attack = 12,
        defense = 2,
        magic = 2
    }

    self.max_stats = {
        health = 160,
        attack = 14,
        magic = 3
    }

    
end

return character