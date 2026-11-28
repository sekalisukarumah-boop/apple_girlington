---@class AppleShop : Shop
local AppleShop, super = Class(Shop, "aple_shop")

function AppleShop:init()
    super.init(self)

     -- text :p
    self.encounter_text = "[emote:idle]* Oh![wait:2] Customers![wait:5]\n* Step right up and\ntry everything in sight~"
    self.shop_text = "[emote:flustered]* Don't just stare...!"
    self.leaving_text = "[sound:wing][emote:angry]* Leaving ALREADY?![wait:10]\n[emote:angrywaver][wait:5][sound:wing][emote:flustered]* Fine![wait:2] Tell everyone\nmy apples are great~"

    -- Shown when you're in the BUY menu
    self.buy_menu_text = "[emote:idle]Everything you could\npossibly want!"
    -- Shown when you're about to buy something.
    self.buy_confirmation_text = "Fork over\n%s?"
    -- Shown when you refuse to buy something
    self.buy_refuse_text = "[emote:idle]You HAVE\nto try one!"
    -- Shown when you buy something
    self.buy_text = "[emote:idle]Good taste,\nyou have~"
    -- Shown when you buy something and it goes in your storage
    self.buy_storage_text = "[emote:idle]Right into\nyour storage."
    -- Shown when you don't have enough money to buy something
    self.buy_too_expensive_text = "[emote:angry]Not enough money!?"
    -- Shown when you don't have enough space to buy something.
    self.buy_no_space_text = "[emote:angry]Empty your\npockets!\nMake room!"
    -- Shown when you sold everything
    self.sell_everything_text = "[emote:flustered]You're\ncleaned out!"
    -- Shown when something doesn't have a sell price
    self.sell_no_price_text = "[emote:shocked]Ew,[wait:5] keep\nthat junk\naway!"
    -- Shown when you're in the SELL menu
    self.sell_menu_text = "[emote:idle]Got something\ngood to\nshow me?"
    -- Shown when you try to sell an empty spot
    self.sell_nothing_text = "[emote:flustered]That's\nliterally\nair."
    -- Shown when you're about to sell something.
    self.sell_confirmation_text = "Trade it\nfor %s ?"
    -- Shown when you refuse to sell something
    self.sell_refuse_text = "[emote:flustered]Changed your\nmind?"
    -- Shown when you sell something
    self.sell_text = "[emote:idle]Ooo,\nthis for me?"
    -- Shown when you have nothing in a storage
    self.sell_no_storage_text = "[emote:flustered]That's empty."
    -- Shown when you enter the talk menu.
    self.talk_text = "[emote:flustered]...What do\nyou want?"

    self.sell_options_text["items"]   = "Whaddya\ngot?"
    self.sell_options_text["weapons"] = "Whaddya\ngot?"
    self.sell_options_text["armors"]  = "Whaddya\ngot?"
    self.sell_options_text["storage"] = "Whaddya\ngot?"

    self.background = "ui/shop/bg_apple"
    self.shop_music = "mus_apple_shop"
    self.shopkeeper:setActor("girlington")

    self:registerItem("crisp_apple")
    self:registerItem("apple_cider")
    self:registerItem("core_sword")
    self:registerItem("crust_crest")
end

function AppleShop:startTalk(dialogue)
    if dialogue == "a" then
        self:startDialogue({
            "",
        })
    elseif dialogue == "b" then
        self:startDialogue({
            "",
        })
    elseif dialogue == "c" then
        self:startDialogue({
            "",
        })
    elseif dialogue == "d" then
        self:startDialogue({
            "",
        })
    end
end



return AppleShop