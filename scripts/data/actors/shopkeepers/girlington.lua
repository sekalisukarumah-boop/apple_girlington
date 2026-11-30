---@class Girlington : Actor
local Girlington, super = Class(Actor, "girlington")

function Girlington:init()
    super.init(self)

    -- The name of the actor
    self.name = "girlington"

    -- The sprites dimensions
    -- The shop uses this to know where to place the shopkeeper
    self.width = 160
    self.height = 111

    -- The path to the shopkeeper sprites
    self.path = "shopkeepers/apple"
    -- The default animation to use
    self.default = "default"
    self.voice = "apple_3"

    self.talk_sprites = {
        ["talk"] = 0.125,
        ["flustered_talk"] = 0.125,
        ["angry_hair_bob_talk"] = 3/30,
        ["shy_talk"] = 3/30,
        ["shocked"] = 3/30,
    }

        self.animations = {
        ["idle"] = {"idle_tap", function(sprite, wait)
            while true do
                sprite:setFrame(1)
                wait(MathUtils.randomInt(1, 5))
                sprite:setFrame(2)
                wait(3/30)
                sprite:setFrame(3)
                wait(3/30)
                sprite:setFrame(4)
                wait(3/30)
                sprite:setFrame(5)
                wait(3/30)
                sprite:setFrame(6)
                wait(3/30)
                sprite:setFrame(7)
                wait(3/30)
                sprite:setFrame(8)
                wait(3/30)
                sprite:setFrame(9)
                wait(3/30)
            end
        end},
        ["angry"] = {"angry_hair_bob", function(sprite, wait)
            while true do
                sprite:setFrame(1)
                wait(3/30)
                sprite:setFrame(2)
                wait(3/30)
                sprite:setFrame(3)
                wait(3/30)
                sprite:setFrame(4)
                wait(3/30)
            end
        end}
    }

    self.offsets = { 
        ["shocked"]  = {-7, 2}
    }


end

function Girlington:onTalkStart(text, sprite)
    if sprite.sprite == "idle_tap" then
        sprite:setSprite("talk")
    elseif sprite.sprite == "flustered" then
        sprite:setSprite("flustered_talk")
    elseif sprite.sprite == "angry_hair_bob" then
        sprite:setSprite("angry_hair_bob_talk")
    elseif sprite.sprite == "shy" then
        sprite:setSprite("shy_talk")
    end
end

function Girlington:onTalkEnd(text, sprite)
    if sprite.sprite == "talk" then
        sprite:setAnimation("idle")
    elseif sprite.sprite == "flustered_talk" then
        sprite:setSprite("flustered")
    elseif sprite.sprite == "angry_hair_bob_talk" then
        sprite:setAnimation("angry")
    elseif sprite.sprite == "shy_talk" then
        sprite:setAnimation("shy")
    end
end

return Girlington