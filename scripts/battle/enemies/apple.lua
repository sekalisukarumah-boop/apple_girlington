local Apple, super = Class(EnemyBattler)

function Apple:init()
    super.init(self)

    -- Enemy name
    self.name = "Apple Girlington"
    -- Sets the actor, which handles the enemy's sprites (see scripts/data/actors/Apple.lua)
    self:setActor("dummy")

    -- Enemy health
    self.max_health = 450
    self.health = 450
    -- Enemy attack (determines bullet damage)
    self.attack = 7
    -- Enemy defense (usually 0)
    self.defense = 6
    -- Enemy reward
    self.money = 100

    -- Mercy given when sparing this enemy before its spareable (20% for basic enemies)
    self.spare_points = 20

    -- List of possible wave ids, randomly picked each turn
    self.waves = {
        "basic",
        "aiming",
        "movingarena"
    }

    -- Dialogue randomly displayed in the enemy's speech bubble
    self.dialogue = {
        "Bad!? Apple!?!"
    }

    -- Check text (automatically has "ENEMY NAME - " at the start)
    self.check = "AT 8 DF 6\n* Girl who sells many types of apples.\n* Doesn't like being insulted."

    -- Text randomly displayed at the bottom of the screen each turn
    self.text = {
        "* Smells like burnt honey." 
    }


    -- Register act called "Smile"
    self:registerAct("Smile")
    -- Register party act with Ralsei called "Tell Story"
    -- (second argument is description, usually empty)
    self:registerAct("Fucking Die", "", {"ralsei"})
end

function Apple:onAct(battler, name)
    if name == "Smile" then
        -- Give the enemy 100% mercy
        self:addMercy(100)
        -- Change this enemy's dialogue for 1 turn
        self.dialogue_override = "wdijfhdfhjgfhABADPALE"
        -- Act text (since it's a list, multiple textboxes)
        return {
            "* You smile.[wait:5]\n* The Apple smiles back.",
            "* It seems the Apple just wanted\nto see you happy."
        }

    elseif name == "Fucking Die" then
        for _, enemy in ipairs(Game.battle.enemies) do
            enemy:explode(0, 0, false) 
        end
        Game.battle:startActCutscene(function(cutscene)
            cutscene:text("* You and Ralsei [color:red]KILLED[color:reset] all the enemies. Crazy") 
            cutscene:after(function()
                Game.battle:setState("VICTORY")           
            end)
        end)
    elseif name == "Standard" then --X-Action
        -- Give the enemy 50% mercy
        self:addMercy(50)
        if battler.chara.id == "ralsei" then
            -- R-Action text
            return "* Ralsei bowed politely.\n* The Apple spiritually bowed\nin return."
        elseif battler.chara.id == "susie" then
            -- S-Action: start a cutscene (see scripts/battle/cutscenes/Apple.lua)
            Game.battle:startActCutscene("Apple", "susie_punch")
            return
        else
            -- Text for any other character (like Noelle)
            return "* "..battler.chara:getName().." straightened the\nApple's hat."
        end
    end

    -- If the act is none of the above, run the base onAct function
    -- (this handles the Check act)
    return super.onAct(self, battler, name)
end

return Apple