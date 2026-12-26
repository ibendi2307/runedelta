local item, super = Class(HealItem, "jjsoda")

function item:init()
    super.init(self)
    
    self.name = "JJSoda"

    self.light = false

    self.type = "item"

    self.shop = "."

    self.description = "A blocky can of soda. Inside is a glowing blue liquid. It tastes perfect. Heals 250 HP"

    self.effect = "Heals\n90 HP"

    self.heal_amount = 250

    self.price = 650    

    self.target = "ally"

    self.reactions = {
        rune = "Huh? Tastes like iron...",
        rylion = "It's strawberry flavoured, not a fan.",
        atlas = "That felt awesome! From now on, my new favourite."

    }

    self.usable_in = "all"
end


return item