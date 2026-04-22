local noise = require("noise")
helper = require("prototypes.helper")

helper = require("prototypes.helper")
recipies_to_remove = {"electric-mining-drill"}

for _,tech in pairs(data.raw["technology"]) do
    -- if helper.table_contains(tech_to_remove, tech.name) then
    tech.enabled = false
    -- end
end


-- for _,recipe_ in pairs(data.raw["recipe"]) do
--     if helper.table_contains(recipies_to_remove, recipe_.name) then
--         recipe_.enabled = false
--     end
--     if recipe_.name == "electric-mining-drill" then
--         recipe_.enabled = false
--     end
-- end

--Tiles--

data.raw.tile["concrete"].autoplace = {
    probability_expression = noise.var("concrete_enabled_switch")
}

-- 2. Define the switch
data:extend({
    {
        type = "noise-expression",
        name = "concrete_enabled_switch",
        expression = noise.to_noise_expression(-100000) 
    },
    {
        type = "noise-expression",
        name = "force_concrete_on",
        expression = noise.to_noise_expression(1)
    }
})
