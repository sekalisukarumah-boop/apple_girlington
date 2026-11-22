local item, super = Class(Item, "apple_cider")

function item:init()
    super.init(self)

    -- Display name
    self.name = "AppleCider"
    -- Name displayed when used in battle (optional)
    self.use_name = "APPLE CIDER"

    -- Item type (item, key, weapon, armor)
    self.type = "item"
    -- Item icon (for equipment)
    self.icon = nil
    -- Amount healed (HealItem variable)
        self.heal_amount = 140
        self.heal_amounts = {
        ["susie"] = 180
    }
    -- Whether this item is for the light world
    self.light = false

    -- Battle description
    self.effect = "Heals\n" .. self.heal_amount .. "HP"
    -- Shop description
    self.shop = "Apple cider\nheals\n" .. self.heal_amount .. "HP"
    -- Menu description
    self.description = "Made by apples, for apples, of apples.\nHopefully not prepared on HARD mode. +140 HP"

    -- Default shop price (sell price is halved)
    self.price = 400
    -- Whether the item can be sold
    self.can_sell = true

 -- Consumable target mode (ally, party, enemy, enemies, or none)
    self.target = "ally"
    -- Where this item can be used (world, battle, all, or none)
    self.usable_in = "all"
    -- Item this item will get turned into when consumed
    self.result_item = nil
    -- Will this item be instantly consumed in battles?
    self.instant = false

    -- Equip bonuses (for weapons and armor)
    self.bonuses = {}
    -- Bonus name and icon (displayed in equip menu)
    self.bonus_name = nil
    self.bonus_icon = nil

    -- Equippable characters (default true for armors, false for weapons)
    self.can_equip = {}

    -- Character reactions (key = party member id)
    self.reactions = {
        susie = "Fancy apple juice? I'm not complaining!",
        ralsei = {
            ralsei = "Mmm, tastes like autumn!",
            susie = "Give it here!!"
        },
        noelle = "Kris, stop looking at me like that..."
    }
end

return item