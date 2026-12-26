local item, super = Class(TensionItem, "awkpotion")

function item:init()

    super.init(self)
    
    self.name = "Awk. Potion"

    self.type = "item"

    self.shop = "Faliure"

    self.description = "Water with something in it.\nGives 32 TP in battle."

    self.effect = "Gain\n32 TP in battle."

    self.tp_amount = 32


    self.price = 125



    
end

return item