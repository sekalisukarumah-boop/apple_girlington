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
    self.talk_text = "[emote:shy]...What do\nyou want?"

    self.sell_options_text["items"]   = "Whaddya\ngot?"
    self.sell_options_text["weapons"] = "Whaddya\ngot?"
    self.sell_options_text["armors"]  = "Whaddya\ngot?"
    self.sell_options_text["storage"] = "Whaddya\ngot?"

    self.background = "ui/shop/bg_apple"
    self.shop_music = "mus_apple_shop"
    self.shopkeeper:setActor("girlington")

    self:registerTalk("About You")
    self:registerTalk("Lightners")
    self:registerTalk("Your Items")
    self:registerTalk("Competition")

    self:registerTalkAfter("Rival?", 4, "talk_4", true)

    self:registerItem("crisp_apple")
    self:registerItem("apple_cider")
    self:registerItem("core_sword")
    self:registerItem("crust_crest")
end

function AppleShop:postInit()
    super.postInit(self)
    local pie = Sprite("ui/shop/pie", 0, 0)
    self:addChild(pie)
    self.pie = pie
    pie:setLayer(9999)
    pie:setScale(2)
end

function AppleShop:startTalk(dialogue)
    if dialogue == "About You" then
        self:startDialogue({
            "[emote:idle]* Me?[wait:5] Why,[wait:2] I'm the finest orchardist this side of the Dark World!",
            "[emote:flustered]* Every crisp,[wait:2] juicy,[wait:2][wave]radiant[wave:0]  apple you see here was hand-picked by yours truly~",
            "[emote:idle]* You like the smell of the place,[wait:5] don't you?",
            "[emote:flustered]* It's...[wait:2] \"too sweet\"?", 
            "* Nothing can ever be too sweet!", 
            "[emote:wink]* Except me,[wait:6] I'm the sweetest!"
        })
    elseif dialogue == "Your Items" then
        self:startDialogue({
            "[emote:idle]* You're eyeing the wares,[wait:2] arentcha?[wait:5] Smart choice!",
            "[emote:idle]* Crisp apples,[wait:2] hand-crafted cider,[wait:2] even weapons forged from the toughest seeds!",
            "* These are the only items you\nshould be buying,[wait:5] nothing from anyone else!",
            "[emote:sweet]* Mine taste the best,[wait:5] and will defend you from even the toughest of foes!",
            "[emote:idle]* ...Hmph.[wait:5] Keep having a look around the shop~"
        })
    elseif dialogue == "Lightners" then
        self:startDialogue({
            "* Lightners! Very valuable customers,[wait:5] wouldn't you say?",
            "[emote:shocked]* O-oh! You guys are the Lightners?", 
            "[emote:flustered]* I haven't heard anything bad about y'all!",
            "[emote:sweet]* As long as you buy my apples,[wait:5] I have nothing but compliments to say~",
            "[emote:idle]* Have a safe journey~",
        })
    elseif dialogue == "Competition" then
        self:startDialogue({
            "[emote:flustered]* Competition?[wait:5] Ha![wait:2] As if anyone else could even start to make items as good as mine!",
            "[emote:sweet]* Some pink-haired weirdo tried setting up a rival stand down the road...",
            "[sound:wing][emote:angry]* NOBODY OUT-FRUITS APPLE GIRLINGTON!",
            "[emote:idle]* ...Not that I'm worried or anything.[wait:5] My apples are clearly superior~"
        })
    elseif dialogue == "Rival?" then
        self:startDialogue({
            "[sound:wing][emote:angry]* I SAID SHE'S NOT MY RIVAL!",
            "[emote:angrywaver]* Just because she's all about peace and...[wait:5] \"nice views\" and...[wait:5] ugh,[wait:2] SO annoying...",
            "[emote:sweet]* Isn't it a nice view here?", 
            "* What does she have?[wait:7] Cold air and what?[wait:5][sound:wing][emote:angrywaver]\n* The smells of trampled wheat!?", 
            "[sound:wing][emote:idle]* ...Whatever.",
            "[emote:flustered]* Being mad ruins my complexion anwyay.",
            "[emote:wink]* Let's just stick to talking about nice things,[wait:3] okay?~"
        })
    end
end





return AppleShop