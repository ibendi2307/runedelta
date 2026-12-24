local character, super = Class(PartyMember, "atlas")

function character:init()
    super.init(self)

    -- Display name
    self.name = "Atlas"

    -- Actor (handles overworld/battle sprites)
    self:setActor("atlas")

    -- Display level (saved to the save file)
    self.level = 1
    -- Default title / class (saved to the save file)
    self.title = "Server Owner\nFreshly created\nthis world."

    -- Determines which character the soul comes from (higher number = higher priority)
    self.soul_priority = 1
    -- The color of this character's soul (optional, defaults to red)

    -- Whether the party member can act / use spells
    self.has_act = false
    self.has_spells = true

    -- Whether the party member can use their X-Action
    self.has_xact = true
    -- X-Action name (displayed in this character's spell menu)
    self.xact_name = "A-Action"

    -- Current health (saved to the save file)
    self.health = 90
    -- Base stats (saved to the save file)
    self.stats = {
        health = 90,
        attack = 5,
        defense = 2,
        magic = 7
    }
    -- Max stats from level-ups 
    -- Party members which will also get stronger when this character gets stronger, even if they're not in the party
    self.stronger_absent = {"kris","susie","ralsei"}

    -- Weapon icon in equip menu
    self.weapon_icon = "ui/menu/equip/sword"

    -- Equipment (saved to the save file)
    self.has_spells = true
    self.has_act = false

    self.lw_armor_default = "light/bandage"

    -- Character color (for action box outline and hp bar)
    self.color = {0.48, 0.9, 0.92}
    -- Damage color (for the number when attacking enemies) (defaults to the main color)
    self.dmg_color = {0.48, 0.9, 0.92}
    -- Attack bar color (for the target bar used in attack mode) (defaults to the main color)
    self.attack_bar_color = {0.48, 0.9, 0.92}
    -- Attack box color (for the attack area in attack mode) (defaults to darkened main color)
    self.attack_box_color = {0.48, 0.9, 0.92}
    -- X-Action color (for the color of X-Action menu items) (defaults to the main color)
    self.xact_color = {0.48, 0.9, 0.92}

    -- Head icon in the equip / power menu
    self.menu_icon = "party/atlas/head"
    -- Path to head icons used in battle
    self.head_icons = "party/atlas/icon"
    -- Name sprite
    self.name_sprite = "party/atlas/name"

    -- Effect shown above enemy after attacking it
    self.attack_sprite = "effects/attack/cut"
    -- Sound played when this character attacks
    self.attack_sound = "laz_c"
    -- Pitch of the attack sound
    self.attack_pitch = 1

    -- Battle position offset (optional)
    self.battle_offset = {2, 1}
    -- Head icon position offset (optional)
    self.head_icon_offset = nil
    -- Menu icon position offset (optional)
    self.menu_icon_offset = nil

    -- Message shown on gameover (optional)
    self.gameover_message = nil
end


return character
