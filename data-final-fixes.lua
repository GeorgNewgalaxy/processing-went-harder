require("prototypes.technology")

local to_hide = {"boiler", "steam-engine", "burner-mining-drill", "electric-mining-drill", "steel-plate"}

for _, name in pairs(to_hide) do
  if data.raw.recipe[name] then
    data.raw.recipe[name].enabled = false
    data.raw.recipe[name].hidden = true
  end
end