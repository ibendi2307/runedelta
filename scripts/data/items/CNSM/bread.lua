local item, super = Class(HealItem, "bread")

function item:init()
    super.init(self)
    
    self.name = "Bread"

    self.type = "item"

    self.shop = "Straight from the oven"

    self.description = "Bread made from cubes, crusty. Heals whole party 45 HP"

    self.effect = "Heals\nparty\n45 HP"

    self.heal_amount = 45

    self.price = 250

    self.target = "party"

    self.reactions = {
        rune = "Plain.",
        rylion = "Bread... that's it?"

    }

    self.usable_in = "all"
end

return item