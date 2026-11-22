local item, super = Class(LightEquipItem, "light/appleseed")

function item:init()
    super.init(self)

    -- Display name
    self.name = "AppleSeed"

    -- Item type (item, key, weapon, armor)
    self.type = "weapon"
    -- Whether this item is for the light world
    self.light = true

    -- Item description text (unused by light items outside of debug menu)
    self.description = "If only it was the whole thing."

    -- Light world check text
    self.check = "Weapon 1 AT\n*If only it was the\nwhole thing."

    -- Where this item can be used (world, battle, all, or none)
    self.usable_in = "all"
    -- Item this item will get turned into when consumed
    self.result_item = nil

    -- Equip bonuses (for weapons and armor)
    self.bonuses = {
        attack = 1,
        defense = 0
    }

    -- Default dark item conversion for this item
    self.dark_item = "core_sword"
end

return item