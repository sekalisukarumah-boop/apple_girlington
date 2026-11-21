local item, super = HookSystem.hookScript("wood_blade")

function item:init()
    super.init(self)
    -- Equippable characters (default true for armors, false for weapons)
    TableUtils.merge(self.can_equip, {
        aj = true
    }, true)

    -- Character reactions
    TableUtils.merge(self.reactions, {
        zenore = "no i'd probably burn it plus its yours Kris",
        aj = "A bit big for me but ok!"
    }, true)
end

return item