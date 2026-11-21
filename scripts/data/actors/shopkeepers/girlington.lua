---@class Girlington : Actor
local Girlington, super = Class(Actor, "girlington")

function Girlington:init()
    super.init(self)

    -- The name of the actor
    self.name = "girlington"

    -- The sprites dimensions
    -- The shop uses this to know where to place the shopkeeper
    self.width = 155
    self.height = 109

    -- The path to the shopkeeper sprites
    self.path = "shopkeepers/apple"
    -- The default animation to use
    self.default = "talk"
end

return Girlington