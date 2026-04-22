local BASEICON = "__base__/graphics/icons/"
local helper = require("prototypes.helper")

local electric_fan = table.deepcopy(data.raw.recipe["light-armor"])

electric_fan.enabled = true
electric_fan.name = "electric-fan"
electric_fan.ingredients = {{"iron-plate", 2}, {"copper-cable", 6}, {"stone-brick", 1}}
electric_fan.result = "electric-fan"
electric_fan.energy_required = 1
electric_fan.category = "crafting"

local IronOreRefining1 = {
    enabled = false,
    name = "iron-ore-refining-1",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/iron_ore_refining_1.png",
    icon_size = 128,

    ingredients = {{type = "item", name = "iron-ore", amount = 10}},
    results = {{type = "fluid", name = "molten-iron-oxide", amount = 80}},

    category = "ore-refining",

    energy_required = 4,
}

local oreRefinery1 = {
    enabled = false,
    name = "ore-refinery-1",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/ore_refinery_1_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 10}, {type = "item", name = "stone-brick", amount = 10}, {type = "item", name = "temperature-control-unit", amount = 2}},
    results = {{type = "item", name = "ore-refinery-1", amount = 1}},

    category = "crafting"
}

local deoxidizer1 = {
    enabled = false,
    name = "deoxidizer-1",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/deoxidizer_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 10}, {type = "item", name = "stone-brick", amount = 10}, {type = "item", name = "mixer-unit", amount = 1}},
    results = {{type = "item", name = "deoxidizer-1", amount = 1}},

    category = "crafting"
}

local moltenIronOxideDeoxidation = {
    enabled = false,
    name = "molten-iron-oxide-deoxidation",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/molten_iron_deoxidation_with_coal.png",
    icon_size = 128,

    ingredients = {{type = "fluid", name = "molten-iron-oxide", amount = 100}, {type = "item", name = "coal", amount = 5}},
    results = {{type = "fluid", name = "molten-iron", amount = 100}},

    category = "liquid-resourse-deoxidation",

    energy_required = 4,
}

local rawSulfurCrushing = {
    name = "raw-sulfur-crushing",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/raw_crushed_sulfur.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "raw-sulfur", amount = 1}},
    results = {{type = "item", name = "raw-crushed-sulfur", amount = 1}},

    category = "crushing"
}

local temperature_control_unit = {
    name = "temperature-control-unit",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/temperature_control_unit.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "electric-fan", amount = 1}, {type = "item", name = "copper-cable", amount = 2}, {type = "item", name = "stone-brick", amount = 1}},
    results = {{type = "item", name = "temperature-control-unit", amount = 1}},

    category = "crafting"
}

local rawSulfurWashing = {
    name = "raw-sulfur-washing",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_1.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "raw-crushed-sulfur", amount = 3}, {type = "fluid", name = "water", amount = 10}},
    results = {{type = "item", name = "crushed-sulfur-1", amount = 2}, {type = "fluid", name = "water-soluable-sulfide-sludge", amount = 10}},
    main_product = "crushed-sulfur-1",

    energy_required = 2,

    category = "washing",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local crushedSulfur1Oxidisation = {
    name = "crushed-sulfur-1-oxidisation",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/fluids/sulfur_gas_mixture.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "crushed-sulfur-1", amount = 1}},
    results = {{type = "fluid", name = "sulfur-gas-mixture", amount = 10}, {type = "item", name = "stone", amount = 1}},
    main_product = "sulfur-gas-mixture",

    energy_required = 2,

    category = "oxidisation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local waterEvaporation = {
    name = "water-evaporation",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/salt.png",
    icon_size = 48,

    ingredients = {{type = "fluid", name = "water", amount = 100}},
    results = {{type = "item", name = "salt", amount = 1}},

    energy_required = 5,

    crafting_machine_tint =
    {
      primary = {r = 0, g = 206.0/255.0, b = 247.0/255.0, a = 1.000}, --rgb(0, 206, 247)
      secondary = {r = 40.0/255.0, g = 218.0/255.0, b = 167.0/255.0, a = 1.000}, --rgb(40, 218, 167)
      tertiary = {r = 255.0/255.0, g = 255.0/255.0, b = 255.0/255.0, a = 1.000}, --rgb(255, 255, 255)
      quaternary = {r = 196.0/255.0, g = 249.0/255.0, b = 249.0/255.0, a = 1.000}, --rgb(196, 249, 249)
    },

    category = "chemistry",
}

local hydrochloricAcid = {
    name = "hydrochloric-acid",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/hydrochloric_acid.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "salt", amount = 1}, {type = "fluid", name = "sulfuric-acid", amount = 10}},
    results = {{type = "fluid", name = "hydrochloric-acid", amount = 10}},

    energy_required = 1,

    crafting_machine_tint =
    {
      primary = {r = 243.0/255.0, g = 247.0/255.0, b = 0.0/255.0, a = 1.000}, --rgb(243, 247, 0)
      secondary = {r = 255.0/255.0, g = 255.0/255.0, b = 255.0/255.0, a = 1.000}, --rgb(255, 255, 255)
      tertiary = {r = 0.0/255.0, g = 255.0/255.0, b = 34.0/255.0, a = 1.000}, --rgb(0, 255, 34)
      quaternary = {r = 0.0/255.0, g = 255.0/255.0, b = 128.0/255.0, a = 1.000}, --rgb(0, 255, 128)
    },

    category = "chemistry",
}

local crushedSulfur1washing = {
    name = "crushed-sulfur-1-washing",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_2.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "crushed-sulfur-1", amount = 3}, {type = "fluid", name = "hydrochloric-acid", amount = 10}},
    results = {{type = "item", name = "crushed-sulfur-2", amount = 2}},

    energy_required = 2,

    category = "washing",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local crushedSulfur2Oxidisation = {
    name = "crushed-sulfur-2-oxidisation",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/fluids/sulfur_gas_mixture.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "crushed-sulfur-2", amount = 1}},
    results = {{type = "fluid", name = "sulfur-gas-mixture", amount = 20}},
    main_product = "sulfur-gas-mixture",

    energy_required = 1.5,

    category = "oxidisation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local sulfurGasMixtureCentrefuging = {
    name = "sulfur-gas-mixture-centrefuging",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/sulfur_gas_mixture.png",
    icon_size = 48,

    ingredients = {{type = "fluid", name = "sulfur-gas-mixture", amount = 100}},
    results = {{type = "fluid", name = "hydrogen-sulfide", amount = 10}, {type = "fluid", name = "sulfur-dioxide", amount = 25}, {type = "fluid", name = "sulfur-trioxide", amount = 15}},
    main_product = "sulfur-dioxide",

    energy_required = 1,

    category = "centrefugal-separation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

-- 3 H2S + SO3 -> 4S + 3 H2O

local sulfurDioxideCrushedSulfur3 = {
    name = "sulfur-dioxide-crushed-sulfur-3",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_3.png",
    icon_size = 48,

    ingredients = {{type = "fluid", name = "hydrogen-sulfide", amount = 20}, {type = "fluid", name = "sulfur-dioxide", amount = 10}},
    results = {{type = "item", name = "crushed-sulfur-3", amount = 3}},

    energy_required = 4,

    category = "liquid-resourse-deoxidation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local sulfurTrioxideCrushedSulfur3 = {
    name = "sulfur-trioxide-crushed-sulfur-3",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_3.png",
    icon_size = 48,

    ingredients = {{type = "fluid", name = "hydrogen-sulfide", amount = 30}, {type = "fluid", name = "sulfur-trioxide", amount = 10}},
    results = {{type = "item", name = "crushed-sulfur-3", amount = 4}},

    energy_required = 4,

    category = "liquid-resourse-deoxidation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local ozone = {
    name = "ozone",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/ozone.png",
    icon_size = 48,

    ingredients = {},
    results = {{type = "fluid", name = "ozone", amount = 10}},

    energy_required = 4,

    category = "ozonation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local hydrogen_peroxide = {
    name = "hydrogen-peroxide",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/hydrogen_peroxide.png",
    icon_size = 48,

    ingredients = {{type = "fluid", name = "ozone", amount = 10}, {type = "fluid", name = "water", amount = 30}},
    results = {{type = "fluid", name = "hydrogen-peroxide", amount = 10}},

    energy_required = 1,

    category = "oxidisation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local sulfuric_acid = {
    name = "sulfuric-acid",
    type = "recipe",

    icon = BASEICON .. "fluid/sulfuric-acid.png",--"__processing-went-harder__/graphics/fluids/hydrogen_peroxide.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "hydrogen-peroxide", amount = 10}, {type = "fluid", name = "sulfur-dioxide", amount = 10}},
    results = {{type = "fluid", name = "sulfuric-acid", amount = 20}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local petroleum_gas_enrichment_to_light_oil = {
    name = "petroleum-gas-enrichment-to-light-oil",
    type = "recipe",

    icon = BASEICON .. "fluid/light-oil.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "coal", amount = 1}, {type = "item", name = "crushed-sulfur-3", amount = 1}, {type = "fluid", name = "petroleum-gas", amount = 50}},
    results = {{type = "fluid", name = "light-oil", amount = 50}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local light_oil_enrichment_to_heavy_oil = {
    name = "light-oil-enrichment-to-heavy-oil",
    type = "recipe",

    icon = BASEICON .. "fluid/heavy-oil.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "coal", amount = 1}, {type = "item", name = "crushed-sulfur-3", amount = 1}, {type = "fluid", name = "light-oil", amount = 50}},
    results = {{type = "fluid", name = "heavy-oil", amount = 50}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

-- heavy-hydrocarbons

local heavy_oil_enrichment_to_heavy_hydrocarbons = {
    name = "heavy-oil-enrichment-to-heavy-hydrocarbons",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/heavy_hydrocarbons.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "coal", amount = 1}, {type = "item", name = "crushed-sulfur-3", amount = 1}, {type = "fluid", name = "heavy-oil", amount = 50}},
    results = {{type = "fluid", name = "heavy-hydrocarbons", amount = 50}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local heavy_hydrocarbons_refining = {
    name = "heavy-hydrocarbons-refining",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/heavy_hydrocarbons.png",
    icon_size = 48,

    ingredients = {{type = "fluid", name = "heavy-hydrocarbons", amount = 50}, {type = "fluid", name = "water", amount = 50}},
    results = {{type = "fluid", name = "light-oil", amount = 10}, {type = "fluid", name = "heavy-oil", amount = 10}, {type = "fluid", name = "naphtha", amount = 20}, {type = "item", name = "bitumen", amount = 1}},
    main_product = "naphtha",

    energy_required = 1,

    category = "centrefugal-separation",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local petroleum_gas_cracking_to_methane = {
    name = "petroleum-gas-cracking-to-methane",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/fluids/methane.png",
    icon_size = 48,

    ingredients = {{type = "fluid", name = "petroleum-gas", amount = 20}, {type = "fluid", name = "water", amount = 30}},
    results = {{type = "fluid", name = "methane", amount = 10}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local coal_gasification = {
    name = "coal-gasification",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/fluids/hydrogen.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "coal", amount = 2}, {type = "fluid", name = "steam", amount = 100}},
    results = {{type = "fluid", name = "hydrogen", amount = 20}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local methane_sulfation = {
    name = "methane-sulfation",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/recipies/methane_sulfation.png",
    icon_size = 192,

    ingredients = {{type = "fluid", name = "methane", amount = 20}, {type = "item", name = "crushed-sulfur-3", amount = 2}},
    results = {{type = "fluid", name = "carbon-disulfide", amount = 20}, {type = "fluid", name = "hydrogen-sulfide", amount = 40}},
    localised_description = "Reacting methane and sulfur in order to obtain carbon disulfide and hydrogen sulfide for further processing needs",

    energy_required = 1,

    category = "chemistry",
    main_product = "carbon-disulfide"

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local sulfur_based_solid_fuel = {
    name = "sulfur-based-solid-fuel",
    type = "recipe",
    enabled = false,

    icon = BASEICON .. "solid-fuel.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "crushed-sulfur-1", amount = 1}, {type = "item", name = "coal", amount = 2}, {type = "fluid", name = "petroleum-gas", amount = 10}},
    results = {{type = "item", name = "solid-fuel", amount = 1}},
    localised_description = "Basic solid fuel manufactured with the use of sulfur",

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local hydrogen_sulfide_from_hydrogen_and_sulfur = {
    name = "hydrogen-sulfide-from-hydrogen-and-sulfur",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/fluids/hydrogen_sulfide.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "crushed-sulfur-3", amount = 1}, {type = "fluid", name = "hydrogen", amount = 10}},
    results = {{type = "fluid", name = "hydrogen-sulfide", amount = 10}},
    localised_description = "Sulfur and hydrogen combined give hydrogen sulfide",

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local solid_rocket_fuel_from_sulfur = {
    name = "solid-rocket-fuel-from-sulfur",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/solid_rocket_fuel.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "crushed-sulfur-2", amount = 2}, {type = "item", name = "solid-fuel", amount = 1}, {type = "fluid", name = "hydrogen", amount = 20}},
    results = {{type = "item", name = "solid-rocket-fuel", amount = 1}},
    localised_description = "Solid rocket fuel",

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local solid_fuel_from_naptha = {
    name = "solid-fuel-from-naptha",
    type = "recipe",
    enabled = true,

    icon = BASEICON .. "solid-fuel.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "naphtha", amount = 20}, {type = "item", name = "coal", amount = 1}},
    results = {{type = "item", name = "solid-fuel", amount = 1}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local bitumen_washing = {
    name = "bitumen-washing",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/fluids/asphalt_solution.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "bitumen", amount = 2}, {type = "fluid", name = "carbon-disulfide", amount = 50}},
    results = {{type = "fluid", name = "asphalt-solution", amount = 50}, {type = "item", name = "resin", amount = 1}},
    main_product = "asphalt-solution",

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local fluid_wagon_2 = {
    name = "fluid-wagon-2",
    type = "recipe",
    enabled = true,

    icon = BASEICON .. "fluid-wagon.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "steel-plate", amount = 30}},
    results = {{type = "item", name = "fluid-wagon-2", amount = 1}},

    energy_required = 1,

    category = "crafting",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local asphalt_brick = {
    name = "asphalt-brick",
    type = "recipe",
    enabled = true,

    icon = BASEICON .. "stone-brick.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "asphalt-solution", amount = 10}},
    results = {{type = "item", name = "asphalt-brick", amount = 1}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local non_crushing_miner = {
    name = "non-crushing-miner",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/items/non_crushing_miner_item.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-plate", amount = 10}},
    results = {{type = "item", name = "non-crushing-miner", amount = 1}},

    energy_required = 1,

    category = "crafting",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local sulfur_brick = {
    name = "sulfur-brick",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/items/sulfur_brick.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "crushed-sulfur-3", amount = 10}},
    results = {{type = "item", name = "sulfur-brick", amount = 1}},

    energy_required = 1,

    category = "crafting",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local un_sulfur_brick = {
    name = "un-sulfur-brick",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/recipies/un_sulfur_brick.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "sulfur-brick", amount = 1}},
    results = {{type = "item", name = "crushed-sulfur-3", amount = 10}},

    energy_required = 1,

    category = "crafting",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local crude_oil_condensation = {
    name = "crude-oil-condensation",
    type = "recipe",
    enabled = true,

    icon = BASEICON .. "coal.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "steam", amount = 5}, {type = "fluid", name = "crude-oil", amount = 20}, {type = "item", name = "coal", amount = 1}},
    results = {{type = "item", name = "coal", amount = 3}},

    energy_required = 1,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local greek_fire = {
    name = "greek-fire",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/fluids/greek_fire.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "crude-oil", amount = 100}, {type = "item", name = "crushed-sulfur-2", amount = 5}},
    results = {{type = "fluid", name = "greek-fire", amount = 100}},

    energy_required = 3,

    category = "chemistry",

    -- group = "intermediate-products",
    -- subgroup = "raw-resources",
    -- order = "a"
}

local quantum_fluctuationing = {
    name = "quantum-fluctuationing-to-resources",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/fluids/greek_fire.png",
    icon_size = 64,

    ingredients = {},
    results = helper.return_biased_fluctuation_recipe(),

    energy_required = 1,
    main_product = "water",

    category = "quantum-fluctuationing",

    -- group = "production",
    -- subgroup = "smelting-machine",
    -- order = "a"
}

local quantum_science_pack = {
    name = "quantum-science-pack",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/quantum_science_pack.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "processing-unit", amount = 2}, {type = "item", name = "fluctuation-data-card", amount = 5}, {type = "fluid", name = "hydrogen", amount = 50}},
    results = {{type = "item", name = "quantum-science-pack", amount = 1}},

    energy_required = 30,

    category = "quantum-fluctuationing",
}

local blank_fluctuation_data_card = {
    name = "blank-fluctuation-data-card",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/items/blank_fluctuation_data_card.png",
    icon_size = 70,

    ingredients = {{type = "item", name = "processing-unit", amount = 1}, {type = "item", name = "plastic-bar", amount = 1}, {type = "item", name = "iron-plate", amount = 1}},
    results = {{type = "item", name = "blank-fluctuation-data-card", amount = 1}},

    energy_required = 1,

    category = "crafting",
}

local iron_plate_fluctuation = {
    name = "iron-plate-fluctuation",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/recipies/iron_plate_fluctuation.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 100}, {type = "item", name = "blank-fluctuation-data-card", amount = 5}},
    results = {{type = "item", name = "iron-plate", amount = 99}, {type = "item", name = "iron-plate", amount = 1, probability = 0.5}, {type = "item", name = "fluctuation-data-card", amount = 1, probability = 0.5}, {type = "item", name = "blank-fluctuation-data-card", amount = 4}},

    energy_required = 30,
    main_product = "fluctuation-data-card",

    category = "crafting",
}

local fluctuation_data_card_from_quantum_scrap = {
    name = "fluctuation-data-card-from-quantum-scrap",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/recipies/fluctuation_data_card_from_quantum_scrap.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "blank-fluctuation-data-card", amount = 1}, {type = "item", name = "quantum-scrap", amount = 5}},
    results = {{type = "item", name = "fluctuation-data-card", amount = 1}},

    energy_required = 5,

    category = "quantum-fluctuationing",
}

local quantum_plant = {
    name = "quantum-plant",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/quantum_plant_item.png",
    icon_size = 300,

    ingredients = {{type = "item", name = "steel-plate", amount = 10}, {type = "item", name = "processing-unit", amount = 10}, {type = "item", name = "plastic-bar", amount = 100}},
    results = {{type = "item", name = "quantum-plant", amount = 1}},

    energy_required = 5,

    category = "crafting",
}

local molten_iron_casting = {
    name = "molten-iron-casting",
    type = "recipe",

    enabled = false,

    icon = BASEICON .. "iron-plate.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "molten-iron", amount = 100}},
    results = {{type = "item", name = "iron-plate", amount = 7}, {type = "item", name = "solid-iron-oxide", amount = 1, probability = 0.5}},

    main_product = "iron-plate",

    energy_required = 10,

    category = "casting"
}

local molten_iron_casting_with_water = {
    name = "molten-iron-casting-with-water",
    type = "recipe",

    enabled = false,

    icon = "__processing-went-harder__/graphics/recipies/molten_iron_casting_with_water.png",
    icon_size = 100,

    ingredients = {{type = "fluid", name = "molten-iron", amount = 100}, {type = "fluid", name = "water", amount = 100}},
    results = {{type = "item", name = "iron-plate", amount = 6}, {type = "item", name = "solid-iron-oxide", amount = 1, probability = 0.9}, {type = "fluid", name = "steam", amount = 100, temperature = 165}},

    main_product = "iron-plate",

    energy_required = 2,

    category = "casting"
}

local casting_machine = {
    name = "casting-machine",
    type = "recipe",

    enabled = false,

    icon = "__processing-went-harder__/graphics/items/casting_machine_item.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "stone-brick", amount = 5}, {type = "item", name = "pipe", amount = 5}, {type = "item", name = "temperature-control-unit", amount = 2}},
    results = {{type = "item", name = "casting-machine", amount = 1}},

    energy_required = 1,

    category = "crafting"
}

local car_wagon = {
    name = "car-wagon",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/car_wagon_item.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "steel-plate", amount = 5}, {type = "item", name = "iron-plate", amount = 5}, {type = "item", name = "iron-gear-wheel", amount = 4}},
    results = {{type = "item", name = "car-wagon", amount = 1}},

    energy_required = 1,

    category = "crafting"
}

local metallurgy_science_pack = {
    name = "metallurgy-science-pack",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/metallurgy_science.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "molten-iron", amount = 20}, {type = "item", name = "temperature-control-unit", amount = 1}, {type = "item", name = "stone", amount = 1}},
    results = {{type = "item", name = "metallurgy-science-pack", amount = 1}},

    energy_required = 4,

    category = "ore-refining"
}

local mixer_unit = {
    name = "mixer-unit",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/mixer_unit.png",
    icon_size = 80,

    ingredients = {{type = "item", name = "iron-stick", amount = 2}, {type = "item", name = "iron-plate", amount = 4}, {type = "item", name = "speed-control-unit", amount = 1}},
    results = {{type = "item", name = "mixer-unit", amount = 1}},

    energy_required = 4,

    category = "crafting"
}

local speed_control_unit = {
    name = "speed-control-unit",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/speed_control_unit.png",
    icon_size = 70,

    ingredients = {{type = "item", name = "iron-plate", amount = 2}, {type = "item", name = "stone-brick", amount = 1}, {type = "item", name = "electronic-circuit", amount = 2}},
    results = {{type = "item", name = "speed-control-unit", amount = 1}},

    energy_required = 4,

    category = "crafting"
}

local solid_iron_oxide_melting = {
    enabled = false,
    name = "solid-iron-oxide-melting",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/solid_iron_oxide_melting.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "solid-iron-oxide", amount = 2}},
    results = {{type = "fluid", name = "molten-iron-oxide", amount = 20}},

    energy_required = 2,

    category = "ore-refining"
}

local inserter_rail = {
    name = "inserter-rail",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/inserter_rail_item.png",
    icon_size = 32,

    ingredients = {{type = "item", name = "steel-plate", amount = 2}, {type = "item", name = "concrete", amount = 2}, {type = "item", name = "copper-cable", amount = 4}, {type = "fluid", name = "lubricant", amount = 10}},
    results = {{type = "item", name = "inserter-rail", amount = 2}},

    energy_required = 2,

    category = "crafting-with-fluid"
}

local glass = {
    name = "glass",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/glass.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "refined-sand", amount = 2}},
    results = {{type = "item", name = "glass", amount = 1}},

    energy_required = 2,

    category = "smelting"
}

local lightning_rocket = {
    name = "lightning-rocket",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/lightning_rocket.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "solid-rocket-fuel", amount = 1}, {type = "item", name = "advanced-circuit", amount = 1}, {type = "item", name = "steel-plate", amount = 1}, {type = "item", name = "copper-cable", amount = 10}},
    results = {{type = "item", name = "lightning-rocket", amount = 1}},

    energy_required = 5,

    category = "crafting"
}

local lightning_rocket_launcher = {
    name = "lightning-rocket-launcher",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/lightning_rocket_launcher_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "steel-plate", amount = 10}, {type = "item", name = "processing-unit", amount = 10}},
    results = {{type = "item", name = "lightning-rocket-launcher", amount = 1}},

    energy_required = 5,

    category = "crafting"
}

local lightning_rocket_launching = {
    name = "lightning-rocket-launching",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/lightning_rocket_launching.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "lightning-rocket", amount = 1}},
    results = {{type = "item", name = "energy", amount = 1}},

    energy_required = 15,

    category = "lightning-rocket-launching"
}

local advanced_chemical_plant = {
    name = "advanced-chemical-plant",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/advanced_chemical_plant_item.png",
    icon_size = 128,

    ingredients = {{type = "item", name = "steel-plate", amount = 10}, {type = "item", name = "plastic-bar", amount = 100}, {type = "item", name = "processing-unit", amount = 15}},
    results = {{type = "item", name = "advanced-chemical-plant", amount = 1}},

    energy_required = 15,

    category = "crafting"
}

local nitrogen_from_air = {
    name = "nitrogen-from-air",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/nitrogen.png",
    icon_size = 64,

    ingredients = {},
    results = {{type = "fluid", name = "nitrogen", amount = 10}},

    energy_required = 5,

    category = "advanced-chemistry"
}

local ammonia_from_hydrogen_and_nitrogen = {
    name = "ammonia-from-hydrogen-and-nitrogen",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/ammonia.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "nitrogen", amount = 10}, {type = "fluid", name = "hydrogen", amount = 30}},
    results = {{type = "fluid", name = "ammonia", amount = 40}},

    energy_required = 5,

    category = "advanced-chemistry"
}

local iron_ore_dissolusion_with_sulfuric_acid = {
    name = "iron-ore-dissolusion-with-sulfuric-acid",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/fluids/ferric_sulphate_slurry.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-ore", amount = 10}, {type = "fluid", name = "sulfuric-acid", amount = 50}},
    results = {{type = "fluid", name = "ferric-sulphate-slurry", amount = 40}},

    energy_required = 5,

    category = "advanced-chemistry"
}

local ferric_sulphate_slurry_filtering = {
    name = "ferric-sulphate-slurry-filtering",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/iron_sulphate_slurry_filtering.png",
    icon_size = 100,

    ingredients = {{type = "fluid", name = "ferric-sulphate-slurry", amount = 40}},
    results = {{type = "item", name = "titanium-oxyhydroxide", amount = 1}, {type = "item", name = "iron-sulphate", amount = 9}},

    energy_required = 5,

    category = "advanced-chemistry",

    group = "production",
    subgroup = "smelting-machine",
    order = "a"
}

local iron_oxide_from_iron_sulphate = {
    name = "iron-oxide-from-iron-sulphate",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/solid_iron_oxide.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "iron-sulphate", amount = 10}, {type = "fluid", name = "ammonia", amount = 30}},
    results = {{type = "item", name = "solid-iron-oxide", amount = 10}},

    energy_required = 1,

    category = "advanced-chemistry",
}

local sand = {
    name = "sand",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/sand.png",
    icon_size = 48,

    ingredients = {{type = "item", name = "stone", amount = 1}},
    results = {{type = "item", name = "sand", amount = 2}},

    energy_required = 1,

    category = "crushing",
}

local titanium_oxyhydroxide_calcination = {
    name = "titanium-oxyhydroxide-calcination",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/titanium_oxyhydroxide_calcination.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "titanium-oxyhydroxide", amount = 3}},
    results = {{type = "item", name = "titanium-dioxide", amount = 2}},

    energy_required = 3,

    category = "smelting",

    group = "intermediate-products",
    subgroup = "raw-resource",
    order = "h"
}

local crusher = {
    name = "crusher",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/crusher_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 10}, {type = "item", name = "electric-engine-unit", amount = 5}, {type = "item", name = "lemon-battery", amount = 3}},
    results = {{type = "item", name = "crusher", amount = 1}},

    energy_required = 3,

    category = "crafting",

    group = "production",
    subgroup = "production-machine",
    order = "i"
}

local sifter = {
    name = "sifter",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/items/sifter_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 10}, {type = "item", name = "steel-plate", amount = 10}, {type = "item", name = "electronic-circuit", amount = 2}, {type = "item", name = "copper-cable", amount = 20}},
    results = {{type = "item", name = "sifter", amount = 1}},

    energy_required = 5,

    category = "crafting",

    group = "production",
    subgroup = "production-machine",
    order = "h"
}

local sand_sifting = {
    name = "sand-sifting",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/sand_sifting.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "sand", amount = 10}},
    results = {{type = "item", name = "refined-sand", amount = 6}, {type = "item", name = "gravel", amount = 4}},
    main_product = "refined-sand",

    energy_required = 4,

    category = "sifting",
}

local gravel_brick = {
    name = "gravel-brick",
    type = "recipe",

    icon = BASEICON .. "stone-brick.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "gravel", amount = 3}},
    results = {{type = "item", name = "stone-brick", amount = 2}},

    energy_required = 3,

    category = "smelting",
}

local lemon_battery = {
    name = "lemon-battery",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/technology/lemon_battery.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "iron-plate", amount = 3}, {type = "item", name = "copper-plate", amount = 1}, {type = "item", name = "lemon", amount = 1}},
    results = {{type = "item", name = "lemon-battery", amount = 1}, {type = "item", name = "squeezed-lemon", amount = 1}},

    energy_required = 5,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local electronics_science_pack = {
    name = "electronics-science-pack",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/electronics_science_pack.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-plate", amount = 3}, {type = "item", name = "copper-plate", amount = 3}, {type = "item", name = "electronic-circuit", amount = 1}},
    results = {{type = "item", name = "electronics-science-pack", amount = 1}},

    energy_required = 10,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "science-pack",
}

local electric_mining_drill = {
    name = "modded-electric-mining-drill",
    type = "recipe",
    enabled = false,

    icon = BASEICON .. "electric-mining-drill.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-plate", amount = 10}, {type = "item", name = "iron-gear-wheel", amount = 5}, {type = "item", name = "electric-engine-unit", amount = 3}, {type = "item", name = "lemon-battery", amount = 1}},
    results = {{type = "item", name = "electric-mining-drill", amount = 1}},

    energy_required = 1,

    category = "crafting",
}

local electric_engine_unit = {
    name = "modded-electric-engine-unit",
    type = "recipe",
    enabled = false,

    icon = BASEICON .. "electric-engine-unit.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-plate", amount = 5}, {type = "item", name = "copper-cable", amount = 10}},
    results = {{type = "item", name = "electric-engine-unit", amount = 1}},

    energy_required = 10,

    category = "crafting",
}

local valve = {
    name = "valve",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/valve.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "iron-plate", amount = 5}, {type = "item", name = "iron-gear-wheel", amount = 1}},
    results = {{type = "item", name = "valve", amount = 1}},

    energy_required = 10,

    category = "crafting",
}

local lemon_farm = {
    name = "lemon-farm",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/lemon_farm_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 20}, {type = "item", name = "lemon", amount = 10}, {type = "item", name = "inserter", amount = 3}},
    results = {{type = "item", name = "lemon-farm", amount = 1}},

    energy_required = 0.5,

    category = "crafting",
}

local lemon_farming = {
    name = "lemon-farming",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/lemon.png",
    icon_size = 96,

    ingredients = {{type = "fluid", name = "water", amount = 100}},
    results = {{type = "item", name = "lemon", amount = 1}},

    energy_required = 30,

    category = "lemon-farming",
}

local lemon_science_pack = {
    name = "lemon-science-pack",
    type = "recipe",
    enabled = true,

    icon = "__processing-went-harder__/graphics/items/lemon_science_pack.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-plate", amount = 3}, {type = "item", name = "copper-plate", amount = 3}, {type = "item", name = "lemon", amount = 1}, {type = "item", name = "stone-brick", amount = 1}},
    results = {{type = "item", name = "lemon-science-pack", amount = 1}},

    energy_required = 10,

    category = "crafting",
}

local discharger = {
    name = "discharger",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/discharger_item.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-plate", amount = 3}, {type = "item", name = "copper-plate", amount = 10}, {type = "item", name = "stone-brick", amount = 10}},
    results = {{type = "item", name = "discharger", amount = 1}},

    energy_required = 0.5,

    category = "crafting",
}

local discharged_lemon_battery_recycling = {
    name = "discharged-lemon-battery-recycling",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/recipies/discharged_lemon_battery_recycling.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "discharged-lemon-battery", amount = 1}},
    results = {{type = "item", name = "iron-plate", amount = 2}, {type = "item", name = "iron-citrate", amount = 1}, {type = "item", name = "copper-citrate", amount = 1}},

    energy_required = 5,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "raw-material",
    order = "a"
}

local CopperOreRefining1 = {
    enabled = false,
    name = "copper-ore-refining-1",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/copper_ore_refining_1.png",
    icon_size = 128,

    ingredients = {{type = "item", name = "copper-ore", amount = 10}},
    results = {{type = "fluid", name = "molten-copper-oxide", amount = 80}},

    category = "ore-refining",

    energy_required = 4,
}

local moltenCopperOxideDeoxidation = {
    enabled = false,
    name = "molten-copper-oxide-deoxidation",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/molten_copper_oxide_deoxidation.png",
    icon_size = 128,

    ingredients = {{type = "fluid", name = "molten-copper-oxide", amount = 100}},
    results = {{type = "fluid", name = "molten-copper", amount = 100}},

    category = "liquid-resourse-deoxidation",

    energy_required = 4,
}

local molten_copper_casting = {
    name = "molten-copper-casting",
    type = "recipe",

    enabled = false,

    icon = BASEICON .. "copper-plate.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "molten-copper", amount = 100}},
    results = {{type = "item", name = "copper-plate", amount = 7}, {type = "item", name = "solid-copper-oxide", amount = 1, probability = 0.5}},

    main_product = "copper-plate",

    energy_required = 10,

    category = "casting"
}

local solid_copper_oxide_melting = {
    enabled = false,
    name = "solid-copper-oxide-melting",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/solid_copper_oxide_melting.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "solid-copper-oxide", amount = 2}},
    results = {{type = "fluid", name = "molten-copper-oxide", amount = 20}},

    energy_required = 2,

    category = "ore-refining"
}

local iron_citrate_heating = {
    enabled = false,
    name = "iron-citrate-heating",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/iron_citrate_heating.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-citrate", amount = 1}},
    results = {{type = "item", name = "solid-iron-oxide", amount = 1}},

    energy_required = 4,

    category = "smelting"
}

local copper_citrate_heating = {
    enabled = false,
    name = "copper-citrate-heating",
    type = "recipe",

    icon = "__processing-went-harder__/graphics/recipies/copper_citrate_heating.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "copper-citrate", amount = 1}},
    results = {{type = "item", name = "solid-copper-oxide", amount = 1}},

    energy_required = 4,

    category = "smelting"
}

local lemon_juicing = {
    name = "lemon-juicing",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/fluids/lemon_juice.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "lemon", amount = 1}},
    results = {{type = "fluid", name = "lemon-juice", amount = 60}, {type = "item", name = "squeezed-lemon", amount = 1}},

    category = "lemon-stuff",

    energy_required = 2,

    group = "intermediate-products",
    subgroup = "raw-material",
    order = "a"
}

local lemon_battery_from_juice = {
    name = "lemon-battery-from-juice",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/lemon_battery.png",
    icon_size = 100,

    ingredients = {{type = "fluid", name = "lemon-juice", amount = 40}, {type = "item", name = "iron-plate", amount = 3}, {type = "item", name = "copper-plate", amount = 1}},
    results = {{type = "item", name = "lemon-battery", amount = 1}},

    category = "lemon-stuff",

    energy_required = 0.5,

    group = "intermediate-products",
    subgroup = "raw-material",
    order = "a"
}

local lemon_machine = {
    name = "lemon-machine",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/lemon_machine_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 5}, {type = "item", name = "electronic-circuit", amount = 5}, {type = "item", name = "assembling-machine-1", amount = 1}},
    results = {{type = "item", name = "lemon-machine", amount = 1}},

    category = "crafting",

    energy_required = 0.5,

    group = "production",
    subgroup = "production-machine",
    order = "b"
}

local electromagnetic_science_pack = {
    name = "electromagnetic-science-pack",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/electromagnetic_science_pack.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-stick", amount = 2}, {type = "item", name = "iron-plate", amount = 2}, {type = "item", name = "copper-cable", amount = 20}, {type = "item", name = "lemon-battery", amount = 1}},
    results = {{type = "item", name = "electromagnetic-science-pack", amount = 1}},

    energy_required = 5,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "science-pack",
}

local electromagnet = {
    name = "electromagnet",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/electromagnet.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "purified-iron-stick-1", amount = 1}, {type = "item", name = "copper-cable", amount = 10}, {type = "item", name = "wood-plate", amount = 1}},
    results = {{type = "item", name = "electromagnet", amount = 1}},

    energy_required = 5,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local assembling_machine_1_1 = {
    name = "assembling-machine-1_1",
    type = "recipe",
    enabled = false,

    icons = {
        {
            icon = "__base__/graphics/icons/assembling-machine-1.png",
            icon_size = 64,
            tint = {r = 0.3, g = 0.3, b = 0.5, a = 1}
        }
    },

    ingredients = {{type = "item", name = "assembling-machine-1", amount = 1}, {type = "item", name = "electromagnet", amount = 5}, {type = "item", name = "inserter", amount = 3}},
    results = {{type = "item", name = "assembling-machine-1_1", amount = 1}},

    energy_required = 1,

    category = "crafting",
}

local wood_plate = {
    name = "wood-plate",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/wood_plate.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "wood", amount = 1}},
    results = {{type = "item", name = "wood-plate", amount = 4}, {type = "item", name = "wood-chips", amount = 10}},

    energy_required = 5,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local organic_items = {
    {name = "raw-fish", amount_produced = 5, amount_required = 1, time = 5},
    {name = "squeezed-lemon", amount_produced = 1, amount_required = 2, time = 5},
}

composting_unlocks = {
    {
        type = "unlock-recipe",
        recipe = "composter"
    },
    {
        type = "unlock-recipe",
        recipe = "soil"
    },
    {
        type = "unlock-recipe",
        recipe = "soil-with-wood-chips"
    },
    {
        type = "unlock-recipe",
        recipe = "lemon-farming-with-soil"
    }
}

for _, item in pairs(organic_items) do
    local recipe_name = "compost-from-" .. item.name

    data:extend({
      {
        type = "recipe",
        name = recipe_name,
        category = "composting",
        enabled = false,
        energy_required = item.time,
        ingredients = {{item.name, item.amount_required}},
        result = "compost",
        result_count = item.amount_produced,
        group = "intermediate-products",
        subgroup = "intermediate-product",
      }
    })

    table.insert(composting_unlocks, {
        type = "unlock-recipe",
        recipe = recipe_name
    })
end

local composter = {
    name = "composter",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/composter_item.png",
    icon_size = 96,

    ingredients = {{type = "item", name = "iron-plate", amount = 10}, {type = "item", name = "stone-brick", amount = 10}, {type = "item", name = "electric-engine-unit", amount = 2}},
    results = {{type = "item", name = "composter", amount = 1}},

    energy_required = 5,

    category = "crafting",

    group = "production",
    subgroup = "production-machine",
}

local soil = {
    name = "soil",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/soil.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "compost", amount = 2}, {type = "item", name = "sand", amount = 1}},
    results = {{type = "item", name = "soil", amount = 2}},

    energy_required = 1,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local soil_with_wood_chips = {
    name = "soil-with-wood-chips",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/soil.png",
    icon_size = 100,

    ingredients = {{type = "item", name = "compost", amount = 2}, {type = "item", name = "sand", amount = 1}, {type = "item", name = "wood-chips", amount = 1}},
    results = {{type = "item", name = "soil", amount = 3}},

    energy_required = 2,

    category = "crafting",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local lemon_farming_with_soil = {
    name = "lemon-farming-with-soil",
    type = "recipe",
    enabled = false,

    icons = {
        {
            icon = "__processing-went-harder__/graphics/items/lemon.png",
            icon_size = 96,
        },
        {
            icon = "__processing-went-harder__/graphics/items/soil.png",
            icon_size = 100,
            shift = {-10, -10},
            scale = 0.25,
        }
    },

    ingredients = {{type = "item", name = "soil", amount = 1}, {type = "fluid", name = "water", amount = 100}},
    results = {{type = "item", name = "lemon", amount = 2}},

    energy_required = 15,

    category = "lemon-farming",
}

local crushed_iron_ore = {
    name = "crushed-iron-ore",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/crushed_iron_ore.png",
    icon_size = 64,

    ingredients = {{type = "item", name = "iron-ore", amount = 1}},
    results = {{type = "item", name = "crushed-iron-ore", amount = 2}},

    energy_required = 0.5,

    category = "crushing",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local lemon_juice_filtering = {
    name = "lemon-juice-filtering",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/fluids/citric_acid_solution.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "lemon-juice", amount = 50}},
    results = {{type = "fluid", name = "citric-acid-solution", amount = 50}},

    energy_required = 1,

    category = "lemon-stuff",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local iron_ore_depletion = {
    name = "iron-ore-depletion",
    type = "recipe",
    enabled = false,

    icon = "__processing-went-harder__/graphics/items/depleted_crushed_iron_ore.png",
    icon_size = 64,

    ingredients = {{type = "fluid", name = "citric-acid-solution", amount = 300}, {type = "item", name = "crushed-iron-ore", amount = 20}},
    results = {{type = "item", name = "purified-iron-citrate-1", amount = 8}, {type = "item", name = "depleted-crushed-iron-ore", amount = 20}},

    energy_required = 30,

    category = "chemistry",

    group = "intermediate-products",
    subgroup = "intermediate-product",
}

local function recipe_with_purified_tier_icons(icon, icon_size, tier)
    return {
            {
                icon = icon,
                icon_size = icon_size,
            },
            {
                icon = "__processing-went-harder__/graphics/items/purified_" .. tier .. ".png",
                icon_size = 64,
                shift = {-10, -10},
                scale = 0.3,
            },
        }
end

local purified_molten_iron_1_deoxidation = {
    enabled = false,
    name = "purified-molten-iron-1-deoxidation",
    type = "recipe",

    -- icon = "__processing-went-harder__/graphics/recipies/molten_iron_deoxidation_with_coal.png",
    -- icon_size = 128,

    icons = recipe_with_purified_tier_icons("__processing-went-harder__/graphics/recipies/molten_iron_deoxidation_with_coal.png", 128, 1),

    ingredients = {{type = "fluid", name = "purified-molten-iron-oxide-1", amount = 100}, {type = "item", name = "coal", amount = 3}},
    results = {{type = "fluid", name = "purified-molten-iron-1", amount = 100}},

    category = "liquid-resourse-deoxidation",

    energy_required = 15,
}

local purified_molten_iron_1_casting = {
    name = "purified-molten-iron-1-casting",
    type = "recipe",

    enabled = false,

    icons = recipe_with_purified_tier_icons(BASEICON .. "iron-plate.png", 64, 1),

    ingredients = {{type = "fluid", name = "purified-molten-iron-1", amount = 100}},
    results = {{type = "item", name = "purified-iron-plate-1", amount = 7}, {type = "item", name = "purified-solid-iron-oxide-1", amount = 1, probability = 0.5}},

    main_product = "purified-iron-plate-1",

    energy_required = 10,

    category = "casting"
}

local purified_solid_iron_oxide_1_melting = {
    enabled = false,
    name = "purified-solid-iron-1-oxide-melting",
    type = "recipe",

    icons = recipe_with_purified_tier_icons("__processing-went-harder__/graphics/recipies/solid_iron_oxide_melting.png", 100, 1),

    ingredients = {{type = "item", name = "purified-solid-iron-oxide-1", amount = 2}},
    results = {{type = "fluid", name = "purified-molten-iron-oxide-1", amount = 20}},

    energy_required = 2,

    category = "ore-refining"
}

local purified_iron_citrate_1_heating = {
    enabled = false,
    name = "purified-iron-citrate-1-heating",
    type = "recipe",

    icons = recipe_with_purified_tier_icons("__processing-went-harder__/graphics/recipies/iron_citrate_heating.png", 64, 1),

    ingredients = {{type = "item", name = "purified-iron-citrate-1", amount = 1}},
    results = {{type = "item", name = "purified-solid-iron-oxide-1", amount = 1}},

    energy_required = 4,

    category = "smelting"
}

local purified_iron_stick_1 = {
    enabled = false,
    name = "purified-iron-stick-1",
    type = "recipe",

    icons = recipe_with_purified_tier_icons(BASEICON .. "iron-stick.png", 64, 1),

    ingredients = {{type = "item", name = "purified-iron-plate-1", amount = 1}},
    results = {{type = "item", name = "purified-iron-stick-1", amount = 2}},

    energy_required = 0.5,

    category = "crafting"
}

data:extend{electric_fan, oreRefinery1, deoxidizer1, molten_iron_casting, molten_iron_casting_with_water, solid_iron_oxide_melting, casting_machine, metallurgy_science_pack, mixer_unit, speed_control_unit, rawSulfurCrushing, rawSulfurWashing, crushedSulfur1Oxidisation, crushedSulfur1washing, crushedSulfur2Oxidisation, sulfurGasMixtureCentrefuging, sulfurDioxideCrushedSulfur3, sulfurTrioxideCrushedSulfur3, sulfuric_acid, methane_sulfation, sulfur_based_solid_fuel, hydrogen_sulfide_from_hydrogen_and_sulfur, solid_rocket_fuel_from_sulfur, sulfur_brick, un_sulfur_brick, greek_fire}
data:extend{moltenIronOxideDeoxidation, moltenCopperOxideDeoxidation, IronOreRefining1, CopperOreRefining1, waterEvaporation, hydrochloricAcid, ozone, hydrogen_peroxide, petroleum_gas_enrichment_to_light_oil, light_oil_enrichment_to_heavy_oil, heavy_oil_enrichment_to_heavy_hydrocarbons, heavy_hydrocarbons_refining, petroleum_gas_cracking_to_methane, solid_fuel_from_naptha, bitumen_washing, asphalt_brick}
data:extend{temperature_control_unit, fluid_wagon_2, non_crushing_miner, car_wagon, glass, lightning_rocket, lightning_rocket_launcher, lightning_rocket_launching, advanced_chemical_plant, nitrogen_from_air, ammonia_from_hydrogen_and_nitrogen, iron_ore_dissolusion_with_sulfuric_acid, ferric_sulphate_slurry_filtering, titanium_oxyhydroxide_calcination, CopperOreRefining1, moltenCopperOxideDeoxidation, molten_copper_casting, solid_copper_oxide_melting, iron_citrate_heating, copper_citrate_heating}
data:extend{coal_gasification, crude_oil_condensation, quantum_fluctuationing, quantum_science_pack, blank_fluctuation_data_card, iron_plate_fluctuation, fluctuation_data_card_from_quantum_scrap, quantum_plant, inserter_rail, iron_oxide_from_iron_sulphate, sand, crusher, sifter, sand_sifting, gravel_brick, lemon_battery, electronics_science_pack, electric_mining_drill, electric_engine_unit, valve, lemon_farm, lemon_farming, lemon_science_pack, discharger, discharged_lemon_battery_recycling, lemon_juicing, lemon_battery_from_juice, lemon_machine, electromagnetic_science_pack, electromagnet}
data:extend{assembling_machine_1_1, wood_plate, composter, soil, soil_with_wood_chips, lemon_farming_with_soil, crushed_iron_ore, lemon_juice_filtering, iron_ore_depletion, purified_solid_iron_oxide_1_melting, purified_molten_iron_1_deoxidation, purified_molten_iron_1_casting, purified_iron_citrate_1_heating, purified_iron_stick_1}