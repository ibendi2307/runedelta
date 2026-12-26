local item, super = Class(HealItem, "pixelsteak")

function item:init()
    super.init(self)
    
    self.name = "PixelSteak"

    self.type = "item"

    self.shop = "Well-done Steak"

    self.description = "Well-Done steak consisting of pixels, a bit sharp on the edges. Heals 90 HP"

    self.effect = "Heals\n90 HP"

    self.heal_amount = 90

    self.price = 200

    self.target = "ally"

    self.reactions = {
        rune = "Too greasy. I'm about to throw up.",
        rylion = "Finally, my favourite!",
        atlas = "It's too sharp, hurts to eat."

    }

    self.usable_in = "all"
end


return item