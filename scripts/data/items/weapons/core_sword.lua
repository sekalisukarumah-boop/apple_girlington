local item, super = Class(HealItem, "core_sword")

function item:init()
    super.init(self)
    -- Display name
        self.name = "CoreSword"
    self.type = "weapon"
    -- Item icon (for equipment)
    self.icon = "ui/menu/icon/sword"

    -- Battle description
    self.effect = ""
    -- Shop description
    self.shop = ""
    -- Menu description
    self.description = "A wooden practice blade with a carbon-\nreinforced core."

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
        attack = 0,
    }
    -- Bonus name and icon (displayed in equip menu)
    self.bonus_name = nil
    self.bonus_icon = nil

    -- Equippable characters (default true for armors, false for weapons)
    self.can_equip = {
        kris = true,
    }

    self.reactions = {
        susie = {
            susie = "Can I eat it?",
            ralsei = "Susie thats a weapon."
        },
        ralsei = "Kris it's a bit... sticky.",
        noelle = "Kris, this is an apple core",
    }
end
function item:convertToLightEquip(chara)
    return "light/appleseed"
end

return item