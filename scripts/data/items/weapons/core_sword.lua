local item, super = Class(Item, "core_sword")

function item:init()
    super.init(self)
    -- Display name
    self.name = "CoreSword"
    -- Type
    self.type = "weapon"
    -- Item icon (for equipment)
    self.icon = "ui/menu/icon/sword"

    -- Battle description
    self.effect = ""
    -- Shop description
    self.shop = "Fibrous\nshortsword"
    -- Menu description
    self.description = "A sticky sword with seeds reinforcing its core"

    -- Default shop price (sell price is halved)
    self.price = 450
    -- Whether the item can be sold
    self.can_sell = true

    -- Consumable target mode (ally, party, enemy, enemies, or none)
    self.target = "none"
    -- Where this item can be used (world, battle, all, or none)
    self.usable_in = "all"
    -- Item this item will get turned into when consumed
    self.result_item = nil
    -- Will this item be instantly consumed in battles?
    self.instant = false

    -- Equip bonuses (for weapons and armor)
    self.bonuses = {
       attack = 12,
       defense = -2
    }
    -- Bonus name and icon (displayed in equip menu)
    self.bonus_name = "Stickiness UP"
    self.bonus_icon = "ui/menu/icon/sticky"

    -- Equippable characters (default true for armors, false for weapons)
    self.can_equip = {
        kris = true,
    }

    self.reactions = {
        susie = {
            susie = "Can I eat it?",
            ralsei = "Susie, it's already browning."
        },
        ralsei = "It's a bit... sticky.",
        noelle = "Kris, go plant this!",
    }
end
function item:convertToLightEquip(chara)
    return "light/appleseed"
end

return item