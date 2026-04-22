local BASEICON = "__base__/graphics/icons/"

local function item_with_purified_tier(base_item_name, icon, icon_size, tier)
    return {
        name = "purified-" .. base_item_name .. "-" .. tier,
        type = "item",

        icons = {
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
        },

        stack_size = 50,
    }
end

local sulfur_processing_1 = {
    name = "modded-sulfur-processing1",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_1.png",
    icon_size = 48,
    unit = {
        count_formula = 50,
        ingredients = {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"chemical-science-pack", 1}
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "raw-sulfur-crushing"},
        {type = "unlock-recipe", recipe = "raw-sulfur-washing"},
        {type = "unlock-recipe", recipe = "crushed-sulfur-1-oxidisation"},
        {type = "unlock-recipe", recipe = "sulfur-based-solid-fuel"}
    },
    prerequisites = {"chemical-science-pack"},
    localised_description = "Purifying sulfur for use in industry"
}

local coal_processing_1 = {
    name = "modded-coal-processing1",
    type = "technology",
    icon = BASEICON .. "coal.png",
    icon_size = 64,
    unit = {
        count_formula = 30,
        ingredients = {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"chemical-science-pack", 1}
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "coal-gasification"},
    },
    prerequisites = {"chemical-science-pack"},
    localised_description = "Coal is not just fuel"
}

local methane_processing = {
    name = "modded-methane-processing",
    type = "technology",
    icon = "__processing-went-harder__/graphics/fluids/methane.png",
    icon_size = 48,
    unit = {
        count_formula = 50,
        ingredients = {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"chemical-science-pack", 1},
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "petroleum-gas-cracking-to-methane"},
        {type = "unlock-recipe", recipe = "methane-sulfation"}
    },
    prerequisites = {"oil-processing", "modded-sulfur-processing1"},
    localised_description = "Creating and processing methane yield useful compounds"
}

local sulfur_processing_2 = {
    name = "modded-sulfur-processing2",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_2.png",
    icon_size = 48,
    unit = {
        count_formula = 100,
        ingredients = {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"chemical-science-pack", 1}
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "crushed-sulfur-1-washing"},
        {type = "unlock-recipe", recipe = "crushed-sulfur-2-oxidisation"},
        {type = "unlock-recipe", recipe = "solid-rocket-fuel-from-sulfur"}
    },
    prerequisites = {"modded-sulfur-processing1"},
    localised_description = "Purifying sulfur for use in industry"
}

local metallurgy_1 = {
    name = "modded-metallurgy1",
    type = "technology",
    icon = "__processing-went-harder__/graphics/fluids/molten_iron.png",
    icon_size = 48,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 5
    },
    effects = {
        {type = "unlock-recipe", recipe = "casting-machine"},
        {type = "unlock-recipe", recipe = "molten-iron-casting"},
        {type = "unlock-recipe", recipe = "molten-iron-casting-with-water"},
        {type = "unlock-recipe", recipe = "molten-copper-casting"},
    },
    prerequisites = {},
    localised_description = "Casting molten metal is the key to technological progress"
}

local quantonology_1 = {
    name = "modded-quantonology1",
    type = "technology",
    icon = "__processing-went-harder__/graphics/assembling_machines/quantum_plant_building.png",
    icon_size = 300,
    unit = {
        count_formula = 100,
        ingredients = {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"chemical-science-pack", 1},
            {"production-science-pack", 1},
            {"utility-science-pack", 1},
            {"space-science-pack", 1},
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "quantum-plant"},
        {type = "unlock-recipe", recipe = "iron-plate-fluctuation"},
        {type = "unlock-recipe", recipe = "quantum-science-pack"}
    },
    prerequisites = {"space-science-pack"},
    localised_description = "Basic quantum stuff"
}

local quantonology_2 = {
    name = "modded-quantonology2",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/quantum_science_pack.png",
    icon_size = 64,
    unit = {
        count_formula = 100,
        ingredients = {
            {"automation-science-pack", 1},
            {"logistic-science-pack", 1},
            {"chemical-science-pack", 1},
            {"production-science-pack", 1},
            {"utility-science-pack", 1},
            {"space-science-pack", 1},
            {"quantum-science-pack", 1}
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "fluctuation-data-card-from-quantum-scrap"},
        {type = "unlock-recipe", recipe = "quantum-fluctuationing-to-resources"}
    },
    prerequisites = {"modded-quantonology1"},
    localised_description = "More advanced quantum stuff"
}

local ore_processing_1 = {
    name = "modded-ore-processing1",
    type = "technology",
    icon = "__processing-went-harder__/graphics/technology/ore_processing_1.png",
    icon_size = 64,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "ore-refinery-1"},
        {type = "unlock-recipe", recipe = "deoxidizer-1"},
        {type = "unlock-recipe", recipe = "iron-ore-refining-1"},
        {type = "unlock-recipe", recipe = "molten-iron-oxide-deoxidation"},
        {type = "unlock-recipe", recipe = "solid-iron-oxide-melting"},
        {type = "unlock-recipe", recipe = "mixer-unit"},
        {type = "unlock-recipe", recipe = "speed-control-unit"},
        {type = "unlock-recipe", recipe = "copper-ore-refining-1"},
        {type = "unlock-recipe", recipe = "molten-copper-oxide-deoxidation"},
        {type = "unlock-recipe", recipe = "solid-copper-oxide-melting"},
    },
    prerequisites = {},
}

local electronics_science_pack = {
    name = "modded-electronics-science-pack",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/electronics_science_pack.png",
    icon_size = 64,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "electronics-science-pack"},
    },
    prerequisites = {"modded-ore-processing1", "modded-metallurgy1"},
}

local lemon_battery = {
    name = "modded-lemon-battery",
    type = "technology",
    icon = "__processing-went-harder__/graphics/technology/lemon_battery.png",
    icon_size = 100,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"lemon-science-pack", 1},
            {"electronics-science-pack", 1},
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "lemon-battery"},
    },
    prerequisites = {"modded-electronics-science-pack"},
}

local electric_engine = {
    name = "modded-electric-engine-unit",
    type = "technology",
    icon = BASEICON .. "electric-engine-unit.png",
    icon_size = 64,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"electronics-science-pack", 1},
        },
        time = 10
    },
    effects = {
        {type = "unlock-recipe", recipe = "modded-electric-engine-unit"},
    },
    prerequisites = {"modded-electronics-science-pack"},
}

local automatic_extraction = {
    name = "modded-automatic-extraction",
    type = "technology",
    icon = BASEICON .. "electric-mining-drill.png",
    icon_size = 64,
    unit = {
        count_formula = 20,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"electronics-science-pack", 1},
        },
        time = 20
    },
    effects = {
        {type = "unlock-recipe", recipe = "modded-electric-mining-drill"},
    },
    prerequisites = {"modded-electric-engine-unit", "modded-lemon-battery"},
}

local valve = {
    name = "modded-valve",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/valve.png",
    icon_size = 100,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 60
    },
    effects = {
        {type = "unlock-recipe", recipe = "valve"},
    },
    prerequisites = {"modded-metallurgy1"},
}

local crushing = {
    name = "modded-crushing",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/crusher_item.png",
    icon_size = 96,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 10
    },
    effects = {
        {type = "unlock-recipe", recipe = "crusher"},
        {type = "unlock-recipe", recipe = "sand"},
        {type = "unlock-recipe", recipe = "crushed-iron-ore"},
    },
    prerequisites = {"modded-electric-engine-unit", "modded-lemon-battery"},
}

local chemical_plant = {
    name = "modded-chemical-plant",
    type = "technology",
    icon = BASEICON .. "chemical-plant.png",
    icon_size = 64,
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"electronics-science-pack", 1},
        },
        time = 30
    },
    effects = {
        {type = "unlock-recipe", recipe = "chemical-plant"},
    },
    prerequisites = {"modded-electric-engine-unit"},
}

local salt = {
    name = "modded-salt",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/salt.png",
    icon_size = 48,
    unit = {
        count_formula = 3,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 30
    },
    effects = {
        {type = "unlock-recipe", recipe = "water-evaporation"},
    },
    prerequisites = {"modded-chemical-plant"},
}

local lemon_farming = {
    name = "modded-lemon-farming",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/lemon_farm_item.png",
    icon_size = 96,
    unit = {
        count_formula = 3,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"lemon-science-pack", 1},
        },
        time = 30,
    },
    effects = {
        {type = "unlock-recipe", recipe = "lemon-farm"},
        {type = "unlock-recipe", recipe = "lemon-farming"},
    },
    prerequisites = {"modded-metallurgy1"},
}

local lemon_battery_recycling = {
    name = "modded-lemon-battery-recycling",
    type = "technology",
    icon = "__processing-went-harder__/graphics/recipies/discharged_lemon_battery_recycling.png",
    icon_size = 100,
    unit = {
        count_formula = 20,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"lemon-science-pack", 1},
        },
        time = 15,
    },
    effects = {
        {type = "unlock-recipe", recipe = "discharged-lemon-battery-recycling"},
    },
    prerequisites = {"modded-discharger"},
}

local citrate_processing = {
    name = "modded-citrate-processing",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/crystal.png",
    icon_size = 100,
    unit = {
        count_formula = 20,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"lemon-science-pack", 1},
        },
        time = 15,
    },
    effects = {
        {type = "unlock-recipe", recipe = "iron-citrate-heating"},
        {type = "unlock-recipe", recipe = "copper-citrate-heating"},
        {type = "unlock-recipe", recipe = "lemon-juice-filtering"},
    },
    prerequisites = {"modded-lemon-battery-recycling"},
}

local discharger = {
    name = "modded-discharger",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/discharger_item.png",
    icon_size = 64,
    unit = {
        count_formula = 20,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"lemon-science-pack", 1},
        },
        time = 15,
    },
    effects = {
        {type = "unlock-recipe", recipe = "discharger"},
    },
    prerequisites = {"modded-lemon-battery"},
}

local lemon_machine = {
    name = "modded-lemon-machine",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/lemon_machine_item.png",
    icon_size = 96,
    unit = {
        count_formula = 20,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"lemon-science-pack", 1},
            {"electronics-science-pack", 1},
        },
        time = 15,
    },
    effects = {
        {type = "unlock-recipe", recipe = "lemon-machine"},
        {type = "unlock-recipe", recipe = "lemon-juicing"},
        {type = "unlock-recipe", recipe = "lemon-battery-from-juice"},
    },
    prerequisites = {"modded-lemon-battery-recycling", "modded-automation"},
}

local electromagnetic_science_pack = {
    name = "modded-electromagnetic-science-pack",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/electromagnetic_science_pack.png",
    icon_size = 64,
    unit = {
        count_formula = 50,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"electronics-science-pack", 1},
        },
        time = 20,
    },
    effects = {
        {type = "unlock-recipe", recipe = "electromagnetic-science-pack"},
    },
    prerequisites = {"modded-lemon-battery"},
}

local electromagnet = {
    name = "modded-electromagnet",
    type = "technology",
    icon = "__processing-went-harder__/graphics/items/electromagnet.png",
    icon_size = 100,
    unit = {
        count_formula = 25,
        ingredients = {
            {"electromagnetic-science-pack", 1},
        },
        time = 10,
    },
    effects = {
        {type = "unlock-recipe", recipe = "electromagnet"},
        {type = "unlock-recipe", recipe = "assembling-machine-1_1"},
    },
    prerequisites = {"modded-electromagnetic-science-pack", "modded-wood-processing-1", "modded-purified-iron-production-1"},
}

local wood_processing_1 = {
    name = "modded-wood-processing-1",
    type = "technology",
    icons = {
        {
            icon = "__processing-went-harder__/graphics/items/wood_plate.png",
            icon_size = 64,
            scale = 1,
        },
        {
            icon = "__processing-went-harder__/graphics/items/wood_chips.png",
            icon_size = 64,
            scale = 0.75,
            shift = {10, 0},
        }
    },
    unit = {
        count_formula = 10,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 10,
    },
    effects = {
        {type = "unlock-recipe", recipe = "wood-plate"},
    },
    prerequisites = {},
    localised_description = "If correctly processed, wood can be both an insulator and a structural material"
}

local soilmaking_1 = {
    name = "modded-soilmaking-1",
    type = "technology",
    icons = {
        {
            icon = "__processing-went-harder__/graphics/items/composter_item.png",
            icon_size = 96,
            scale = 1,
        },
        {
            icon = "__processing-went-harder__/graphics/items/soil.png",
            icon_size = 100,
            scale = 0.5,
            shift = {20, 0},
        },
        {
            icon = "__processing-went-harder__/graphics/items/compost.png",
            icon_size = 100,
            scale = 0.5,
            shift = {-20, 0},
        }
    },
    unit = {
        count_formula = 15,
        ingredients = {
            {"metallurgy-science-pack", 1},
            {"lemon-science-pack", 1},
        },
        time = 10,
    },
    effects = composting_unlocks,
    prerequisites = {"modded-lemon-farming"},
    localised_description = "Make soil for better lemon growth"
}

local purified_iron_production_1 = {
    name = "modded-purified-iron-production-1",
    type = "technology",
    icons = item_with_purified_tier("iron-plate", BASEICON .. "iron-plate.png", 64, 1).icons,
    unit = {
        count_formula = 25,
        ingredients = {
            {"metallurgy-science-pack", 1},
        },
        time = 30
    },
    effects = {
        {type = "unlock-recipe", recipe = "purified-iron-citrate-1-heating"},
        {type = "unlock-recipe", recipe = "purified-solid-iron-1-oxide-melting"},
        {type = "unlock-recipe", recipe = "purified-molten-iron-1-deoxidation"},
        {type = "unlock-recipe", recipe = "purified-molten-iron-1-casting"},
        {type = "unlock-recipe", recipe = "purified-iron-stick-1"},
    },
    prerequisites = {"modded-citrate-processing"},
}

data:extend{methane_processing, sulfur_processing_1, coal_processing_1, sulfur_processing_2, quantonology_1, quantonology_2, metallurgy_1, ore_processing_1, electronics_science_pack, lemon_battery, electric_engine, automatic_extraction, valve, crushing, chemical_plant, salt, lemon_farming, lemon_battery_recycling, citrate_processing, discharger, lemon_machine, electromagnetic_science_pack, electromagnet, wood_processing_1, soilmaking_1, purified_iron_production_1}
data:extend{{
    type = "technology",
    name = "modded-automation",
    icon_size = 256, icon_mipmaps = 4,
    icon = "__base__/graphics/technology/automation-1.png",
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "assembling-machine-1"
      },
      {
        type = "unlock-recipe",
        recipe = "long-handed-inserter"
      }
    },
    unit =
    {
      count = 10,
      ingredients = {{"metallurgy-science-pack", 1}},
      time = 10
    },
    ignore_tech_cost_multiplier = true,
    order = "a-b-a"
},}