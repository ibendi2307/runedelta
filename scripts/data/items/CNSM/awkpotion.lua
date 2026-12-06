local item, super = Class(TensionItem, "awkpotion")

function item:init()

    super.init(self)
    
    self.name = "Awkward Potion"

    self.type = "item"

    self.shop = "Faliure"

    self.description = "Water with something in it\nGives 32 TP"

    self.effect = "Gives\n32 TP"

    self.tp_amount = 32


    self.price = 125



    
end

return item