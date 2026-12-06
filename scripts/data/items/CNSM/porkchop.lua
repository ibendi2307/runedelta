local item, super = Class(HealItem, "porkchop")

function item:init()
    super.init(self)
    
    self.name = "Porkchop"

    self.type = "item"

    self.shop = "Porkchop"

    self.description = "Porckchop made from cubes, nourishing. Heals 90 HP"

    self.effect = "Heals\n90 HP"

    self.heal_amount = 90

    self.price = 200

    self.target = "ally"

    self.reactions = {
        rune = "Ehhh.",
        rylion = "Steak would be better."

    }

    self.usable_in = "all"
end

return item