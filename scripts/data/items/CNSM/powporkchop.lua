local item, super = Class(HealItem, "powporkchop")

function item:init()
    super.init(self)
    
    self.name = "PowerPorkchop"

    self.type = "item"

    self.shop = "Powerporkchop"

    self.description = "Porckchop made of energy, nourishing. Overly nourishing, to be fair. Heals 90 HP"

    self.effect = "Heals\n90 HP"

    self.heal_amount = 90

    self.price = 200

    self.target = "ally"

    self.reactions = {
        rune = "Makes me shiver. I don't like it.",
        rylion = "Is this like an energy drink?",
        atlas = "Fills me with energy! (It actually consists of it)"

    }

    self.usable_in = "all"
end

return item