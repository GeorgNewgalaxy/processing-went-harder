function len(t)
  local count = 0
  for _, _ in pairs(t) do
      count = count + 1
  end
  return count
end

function return_biased_fluctuation_recipe(bias_item, bias_strength)
  local base_recipe = {{type = "item", name = "quantum-scrap", amount = 1, probability = 0.7},
                       {type = "fluid", name = "water", amount = 1, probability = 0.2},
                       {type = "item", name = "iron-ore", amount = 1, probability = 0.1},
                       {type = "item", name = "copper-ore", amount = 1, probability = 0.1},
                       {type = "item", name = "uranium-235", amount = 1, probability = 0.09},
                       {type = "item", name = "uranium-238", amount = 1, probability = 0.08},
                       {type = "item", name = "stone", amount = 1, probability = 0.05},
                       {type = "item", name = "coal", amount = 1, probability = 0.04},
                       {type = "item", name = "crushed-sulfur-1", amount = 1, probability = 0.035},
                       {type = "item", name = "iron-plate", amount = 1, probability = 0.03},
                       {type = "item", name = "copper-plate", amount = 1, probability = 0.03},
                       {type = "item", name = "iron-gear-wheel", amount = 1, probability = 0.01},
                       {type = "item", name = "crushed-sulfur-2", amount = 1, probability = 0.008},
                       {type = "item", name = "copper-cable", amount = 1, probability = 0.005},
                       {type = "item", name = "plastic-bar", amount = 1, probability = 0.003},
                       {type = "item", name = "crushed-sulfur-3", amount = 1, probability = 0.001},
                       {type = "fluid", name = "crude-oil", amount = 1, probability = 0.0005}}
  
  local modified_recipe = base_recipe
  local probability_modification = 0
  if bias_item and bias_strength then
    for i=1,len(modified_recipe),1 do
      if modified_recipe[i].name == bias_item then
        probability_modification = modified_recipe[i].probability*(bias_strength/100)
        modified_recipe[i].probability = modified_recipe[i].probability + probability_modification
      end
    end

    for i=1,len(modified_recipe),1 do
      if not(modified_recipe[i].name == bias_item) then
        modified_recipe[i].probability = modified_recipe[i].probability - probability_modification/(len(modified_recipe) - 1)
        if modified_recipe[i].probability < 0 then
          modified_recipe[i].probability = 0
        end
      end
    end
  end

  return modified_recipe
end

function table_contains(table, element)
  for _, value in pairs(table) do
    if value == element then
      return true
    end
  end
  return false
end

function rgb_convert(r, g, b)
  return {r = r/255.0, g = g/255.0, b = b/255.0}
end

local created_compound_icons_names = {}
local created_compound_icons = {}

function create_compound_icon(names, positions, scales)
  local icon = {}
  for idx, name in ipairs(names) do
    if table_contains(created_compound_icons_names, name) then
      -- not a base icon
    else
      -- TODO
    end
  end
end

helper = {}
helper.len = len
helper.return_biased_fluctuation_recipe = return_biased_fluctuation_recipe
helper.table_contains = table_contains
helper.rgb_convert = rgb_convert

return helper