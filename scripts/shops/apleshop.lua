---@class AppleShop : Shop
local AppleShop, super = Class(Shop, "aple_shop")

function AppleShop:init()
    super.init(self)

     -- text :p
    self.encounter_text = "* Oh![wait:2] Customers![wait:5]\n* Step right up and\n try everything in sight!"
    self.shop_text = "* Don't just\nstare!"
    self.leaving_text = "* Leaving ALREADY?![wait:5]\n* Fine![wait:2] Tell everyone\n my apples are great!"

    -- Shown when you're in the BUY menu
    self.buy_menu_text = "Everything you could\npossibly want!"
    -- Shown when you're about to buy something.
    self.buy_confirmation_text = "Fork it over\nfor %s ?"
    -- Shown when you refuse to buy something
    self.buy_refuse_text = "You HAVE\nto try one!"
    -- Shown when you buy something
    self.buy_text = "Good taste\nyou have!"
    -- Shown when you buy something and it goes in your storage
    self.buy_storage_text = "Right into\nyour storage."
    -- Shown when you don't have enough money to buy something
    self.buy_too_expensive_text = "Not enough money!?"
    -- Shown when you don't have enough space to buy something.
    self.buy_no_space_text = "Empty your\npockets!\nMake room!"
    -- Shown when you sold everything
    self.sell_everything_text = "You're\ncleaned out!"
    -- Shown when something doesn't have a sell price
    self.sell_no_price_text = "Ew,[wait:5] keep\nthat junk\naway!"
    -- Shown when you're in the SELL menu
    self.sell_menu_text = "Got something\ngood to\nshow me?"
    -- Shown when you try to sell an empty spot
    self.sell_nothing_text = "That's\nliterally\nair."
    -- Shown when you're about to sell something.
    self.sell_confirmation_text = "Trade it\nfor %s ?"
    -- Shown when you refuse to sell something
    self.sell_refuse_text = "Changed your\nmind?"
    -- Shown when you sell something
    self.sell_text = "Ooo,\nthis for me?"
    -- Shown when you have nothing in a storage
    self.sell_no_storage_text = "That's empty."
    -- Shown when you enter the talk menu.
    self.talk_text = "...What do\nyou want?"

    self.sell_options_text["items"]   = "Hm,\nhow interesting."
    self.sell_options_text["weapons"] = "Hm,\nhow interesting."
    self.sell_options_text["armors"]  = "Hm,\nhow interesting."
    self.sell_options_text["storage"] = "Hm,\nhow interesting."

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