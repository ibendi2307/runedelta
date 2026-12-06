local effect, super = Class(StatusCondition, "atklow")

function effect:init ()
    super.init(self)
    

    self.name = "damage Reduction"

end

return effect