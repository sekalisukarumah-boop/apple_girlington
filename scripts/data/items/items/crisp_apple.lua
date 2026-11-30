local item, super = Class(HealItem, "crisp_apple")

function item:init()
    super.init(self)
    -- Display name
        self.name = "CrispApple"
    -- Name displayed when used in battle (optional)
    self.use_name = "CRISP APPLE"

    -- Item type (item, key, weapon, armor)
    self.type = "item"
    -- Item icon (for equipment)
    self.icon = nil

    -- Amount healed (HealItem variable)
        self.heal_amount = 100
        self.heal_amounts = {
        ["susie"] = 130
    }

    -- Battle description
    self.effect = "Heals\n" .. self.heal_amount .. "HP"
    -- Shop description
    self.shop = "Crispy apple\nthat heals\n" .. self.heal_amount .. "HP"
    -- Menu description
    self.description = "A freshly-picked red apple.\nThe kind that crunches when bitten. +100 HP"

    -- Default shop price (sell price is halved)
    self.price = 240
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
        susie = "Same texture as crisps!",
        ralsei = {
            ralsei = "What a loud crunch!",
            susie = "Heh, I can do it louder!"
        },
        noelle = "Ow, my teeth!"
    }
end

return item