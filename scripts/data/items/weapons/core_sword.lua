local item, super = Class(HealItem, "core_sword")

function item:init()
    super.init(self)
    -- Display name
        self.name = "CoreSword"
    self.type = "weapon"

    self.reactions = {
        susie = "What's this!? A CHOPSTICK?",
        ralsei = "That's yours, Kris...",
        noelle = "(It has bite marks...)",
    }
end

return item