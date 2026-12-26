local item, super = Class(HealItem, "glowbread")

function item:init()
    super.init(self)
    
    self.name = "Glowbread"

    self.type = "item"

    self.shop = "Straight from the oven"

    self.description = "Cubes of bread, crusty. For some reason, they glow purple. Heals 45 HP to the whole party."

    self.effect = "Party heal 45 HP"

    self.heal_amount = 45
    self.price = 250

    self.target = "party"

    self.reactions = {
        rune = "Plain.",
        rylion = "It shimmers when I bite it.",
        atlas = "Food I can process! Yum!"
    }

    self.usable_in = "all"
end

return item