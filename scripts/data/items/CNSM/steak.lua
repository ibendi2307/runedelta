local item, super = Class(HealItem, "steak")

function item:init()
    super.init(self)
    
    self.name = "Steak"

    self.type = "item"

    self.shop = "Well-done Steak"

    self.description = "Well-Done steak made from cubes, nourishing. Heals 90 HP"

    self.effect = "Heals\n90 HP"

    self.heal_amount = 90

    self.price = 200

    self.target = "ally"

    self.reactions = {
        rune = "Too greasy. Make me wanna throw up.",
        rylion = "Tasty, Classic, Perfect!"

    }

    self.usable_in = "all"
end


return item