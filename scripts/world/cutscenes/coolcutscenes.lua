return {
    -- The inclusion of the below line tells the language server that the first parameter of the cutscene is `WorldCutscene`.
    -- This allows it to fetch us useful documentation that shows all of the available cutscene functions while writing our cutscenes!

    ---@param cutscene WorldCutscene
    cooldialogue = function(cutscene, event)
            cutscene:text("* [color:#3d22bf]The World Revolving[color:reset] [color:yellow]Big[color:reset] [color:pink]Shot[color:reset] [color:green]Penumbra Phantasm[color:reset]", "neutral", "ralsei")
            -- if you find this good for you -RetroPizza
    end
}
