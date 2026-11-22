---@class AppleShop : Shop
local AppleShop, super = Class(Shop, "aple_shop")

function AppleShop:init()
    super.init(self)
    self.encounter_text = "[emote:flustered]* This is dummy text"
    self.shop_text = "* A certain fluffy boy needs to supply me with things to say..."
    self.leaving_text = "* "
    self.buy_menu_text = "Checking out the wares?"
    self.buy_confirmation_text = "Only for %s"
    self.buy_refuse_text = "What my stuff not good enough?"
    self.buy_text = "Thanks for that. "
    self.buy_storage_text = "Thanks, it'll be in your STORAGE."
    self.buy_too_expensive_text = "Not enough money."
    self.sell_no_price_text = "Y'think I want that?"
    self.sell_menu_text = "What junk do you have?"
    self.sell_nothing_text = "Im not buying nothing."
    self.sell_refuse_text = "No?"
    self.sell_text = "Thanks for that."
    self.sell_no_storage_text = "You don't have anything \nto sell"
    self.sell_everything_text = "That's it for that."
    self.talk_text = "Not like time matters here"
    self.sell_options_text.items = "Alright, give me an ITEM."
    self.sell_options_text.weapons = "What WEAPON will you give me?"
    self.sell_options_text.armors = "What ARMOR will you give me?"
    self.sell_options_text.storage = "Alright, give me an ITEM."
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