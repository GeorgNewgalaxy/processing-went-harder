local BASEICON = "__base__/graphics/icons/"

local electricFan = {
    name = "electric-fan",
    type = "item",
    icon = "__processing-went-harder__/graphics/items/electric_fan.png",
    icon_size = 630,
    stack_size = 50,
    -- group = "intermideate-products",
    -- subgroup = "resources",
    -- order = "a"
}

-- local temperatureControlUnit = {
--     name = "temperature-control-unit",
--     type = "item",
--     icon = "__new__/graphics/electric_fan.png",
--     icon_size = 630,
--     stack_size = 50,
-- }

local oreRefinery1 = {
    name = "ore-refinery-1",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/ore_refinery_1_item.png",
    icon_size = 96,

    stack_size = 50,
    
    place_result = "ore-refinery-1"
}

local deoxidizer1 = {
    name = "deoxidizer-1",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/deoxidizer_item.png",
    icon_size = 96,

    stack_size = 50,
    
    place_result = "deoxidizer-1"
}

local raw_crushed_sulfur = {
    name = "raw-crushed-sulfur",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/raw_crushed_sulfur.png",
    icon_size = 48,

    stack_size = 50,
}

local raw_sulfur = {
    name = "raw-sulfur",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/raw_sulfur.png",
    icon_size = 48,

    stack_size = 50,
}

local crusher = {
    name = "crusher",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/crusher_item.png",
    icon_size = 96,

    stack_size = 50,
    
    place_result = "crusher"
}

local washer = {
    name = "washer",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/washer_item.png",
    icon_size = 96,

    stack_size = 50,
    
    place_result = "washer"
}

local temperature_control_unit = {
    name = "temperature-control-unit",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/temperature_control_unit.png",
    icon_size = 48,

    stack_size = 50,
}

local crushed_sulfur_1 = {
    name = "crushed-sulfur-1",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_1.png",
    icon_size = 48,

    stack_size = 50,
}

local oxidiser = {
    name = "oxidiser",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/oxidiser_item.png",
    icon_size = 96,

    stack_size = 50,
    place_result = "oxidiser"
}

local salt = {
    name = "salt",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/salt.png",
    icon_size = 48,

    stack_size = 50,
}

local crushed_sulfur_2 = {
    name = "crushed-sulfur-2",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_2.png",
    icon_size = 48,

    stack_size = 50,
}

local centrefuge = {
    name = "centrefuge",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/centrefuge_item.png",
    icon_size = 48,

    stack_size = 50,
    place_result = "centrefuge"
}

local crushedSulfur3 = {
    name = "crushed-sulfur-3",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/crushed_sulfur_3.png",
    icon_size = 48,

    stack_size = 50,
}

local ozonator = {
    name = "ozonator",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/ozonator_item.png",
    icon_size = 48,

    stack_size = 50,
    place_result = "ozonator"
}

local solid_rocket_fuel = {
    name = "solid-rocket-fuel",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/solid_rocket_fuel.png",
    icon_size = 48,
    fuel_value = "30MJ",
    fuel_category = "chemical",

    stack_size = 50,
}

local bitumen = {
    name = "bitumen",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/bitumen.png",
    icon_size = 48,

    stack_size = 50,
}

local resin = {
    name = "resin",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/resin.png",
    icon_size = 48,

    stack_size = 50,
}

local fluid_wagon_2 = {
    name = "fluid-wagon-2",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
    icon_size = 48,

    stack_size = 50,
}

local asphalt_brick = {
    name = "asphalt-brick",
    type = "item",

    icon = BASEICON .. "stone-brick.png",
    icon_size = 64,

    stack_size = 50,
}

local non_crushing_miner = {
    name = "non-crushing-miner",
    type = "item",

    icon = BASEICON .. "stone-brick.png",
    icon_size = 64,

    stack_size = 50,

    place_result = "non-crushing-miner"
}

local sulfur_brick = {
    name = "sulfur-brick",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/sulfur_brick.png",
    icon_size = 48,

    stack_size = 10,
}

local quantum_scrap = {
    name = "quantum-scrap",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/quantum_scrap.png",
    icon_size = 48,

    stack_size = 30,
}

local quantum_science_pack = {
    name = "quantum-science-pack",
    type = "tool",
    durability = 1,

    icon = "__processing-went-harder__/graphics/items/quantum_science_pack.png",
    icon_size = 64,

    subgroup = "science-pack",
    order = "a1",

    stack_size = 100,
}

local blank_fluctuation_data_card = {
    name = "blank-fluctuation-data-card",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/blank_fluctuation_data_card.png",
    icon_size = 64,

    stack_size = 50,
}

local fluctuation_data_card = {
    name = "fluctuation-data-card",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/fluctuation_data_card.png",
    icon_size = 64,

    stack_size = 50,
}

local quantum_plant = {
    name = "quantum-plant",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/quantum_plant_item.png",
    icon_size = 300,

    stack_size = 50,

    place_result = "quantum-plant"
}

local quantum_plant_lab_mode = { -- Shh. This is a secret.
    name = "quantum-plant-lab-mode",
    type = "item",

    localised_description = "Are you in freeplay? How is this in your inventory? This is not supposed to be here...",

    icon = "__processing-went-harder__/graphics/items/quantum_plant_item.png",
    icon_size = 300,

    stack_size = 50,

    place_result = "quantum-plant-lab-mode"
}

local casting_machine = {
    name = "casting-machine",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/casting_machine_item.png",
    icon_size = 100,

    stack_size = 50,

    place_result = "casting-machine"
}

local car_wagon = {
    name = "car-wagon",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/car_wagon_item.png",
    icon_size = 48,

    stack_size = 50,

    place_result = "car-wagon"
}

local metallurgy_science_pack = {
    name = "metallurgy-science-pack",
    type = "tool",
    durability = 1,

    icon = "__processing-went-harder__/graphics/items/metallurgy_science.png",
    icon_size = 64,

    subgroup = "science-pack",
    order = "a1",

    stack_size = 100,
}

local mixer_unit = {
    name = "mixer-unit",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/mixer_unit.png",
    icon_size = 80,

    stack_size = 50,
}

local speed_control_unit = {
    name = "speed-control-unit",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/speed_control_unit.png",
    icon_size = 70,

    stack_size = 50,
}

local solid_iron_oxide = {
    name = "solid-iron-oxide",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/solid_iron_oxide.png",
    icon_size = 100,

    stack_size = 50,
}

local inserter_rail = {
    name = "inserter-rail",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/inserter_rail_item.png",
    icon_size = 32,

    stack_size = 50,

    place_result = "inserter-rail"
}

local glass = {
    name = "glass",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/glass.png",
    icon_size = 100,

    stack_size = 50,
}

local lightning_rocket = {
    name = "lightning-rocket",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/lightning_rocket.png",
    icon_size = 64,

    stack_size = 10,
}

local lightning_rocket_launcher = {
    name = "lightning-rocket-launcher",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/lightning_rocket_launcher_item.png",
    icon_size = 96,

    stack_size = 10,

    place_result = "lightning-rocket-launcher"
}

local energy = {
    name = "energy",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/empty.png",
    icon_size = 32,

    stack_size = 1000,
}

local advanced_chemical_plant = {
    name = "advanced-chemical-plant",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/advanced_chemical_plant_item.png",
    icon_size = 128,

    stack_size = 10,

    place_result = "advanced-chemical-plant"
}

local titanium_oxyhydroxide = {
    name = "titanium-oxyhydroxide",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/titanium_oxyhydroxide.png",
    icon_size = 64,

    stack_size = 50,
}

local iron_sulphate = {
    name = "iron-sulphate",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/iron_sulphate.png",
    icon_size = 64,

    stack_size = 50,
}

local sand = {
    name = "sand",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/sand.png",
    icon_size = 48,

    stack_size = 50,
}

local titanium_dioxide = {
    name = "titanium-dioxide",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/titanium_dioxide.png",
    icon_size = 64,

    stack_size = 50,
}

local titanium_plate = {
    name = "titanium-plate",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/titanium_plate.png",
    icon_size = 64,

    stack_size = 50,
}

local titaniumArmor = table.deepcopy(data.raw.armor["power-armor-mk2"])
titaniumArmor.name = "titanium-armor"
titaniumArmor.icons = {
    {
        icon = titaniumArmor.icon,--"__processing-went-harder__/graphics/items/titanium-armor.png",
        tint = {r = 1.0, g = 1.0, b = 1.0, a = 0.5}
    }
}
titaniumArmor.resistances = {
    {
        type = "physical",
        decrease = "20",
        percent = "25"
    },
    {
        type = "acid",
        decrease = "5",
        percent = "40"
    },
    {
        type = "fire",
        decrease = "10",
        percent = "5"
    },
    {
        type = "laser",
        decrease = "20",
        percent = "70"
    },
}

local sifter = {
    name = "sifter",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/sifter_item.png",
    icon_size = 96,

    stack_size = 50,

    place_result = "sifter"
}

local refined_sand = {
    name = "refined-sand",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/refined_sand.png",
    icon_size = 100,

    stack_size = 50,
}

local gravel = {
    name = "gravel",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/gravel.png",
    icon_size = 100,

    stack_size = 50,
}

local whipflower = {
    name = "whipflower",
    type = "item",

    icon = "__processing-went-harder__/graphics/wildlife/whipflower.png",
    icon_size = 32,

    stack_size = 5,
}

local lemon = {
    name = "lemon",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/lemon.png",
    icon_size = 100,

    stack_size = 50,
}

local squeezed_lemon = {
    name = "squeezed-lemon",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/squeezed_lemon.png",
    icon_size = 100,

    stack_size = 50,
}

local electronics_science_pack = {
    name = "electronics-science-pack",
    type = "tool",
    durability = 1,

    icon = "__processing-went-harder__/graphics/items/electronics_science_pack.png",
    icon_size = 64,

    subgroup = "science-pack",
    order = "b1",
    stack_size = 100,
}

local valve = {
    name = "valve",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/valve.png",
    icon_size = 100,

    group = "intermediate-products",
    subgroup = "intermediate-product",
    order = "b1",
    stack_size = 100,
}

local lemon_farm = {
    name = "lemon-farm",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/lemon_farm_item.png",
    icon_size = 96,

    place_result = "lemon-farm",
    stack_size = 50,
}


local lemon_battery = {
    name = "lemon-battery",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/lemon_battery.png",
    icon_size = 100,

    stack_size = 50,

    fuel_category = "electrical",
    fuel_value = "500kJ",
    burnt_result = "discharged-lemon-battery",
}

local lemon_science_pack = {
    name = "lemon-science-pack",
    type = "tool",
    durability = 1,

    icon = "__processing-went-harder__/graphics/items/lemon_science_pack.png",
    icon_size = 64,

    subgroup = "science-pack",
    order = "c1",
    stack_size = 100,
}

local discharged_lemon_battery = {
    name = "discharged-lemon-battery",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/discharged_lemon_battery.png",
    icon_size = 100,

    stack_size = 50,
}

local discharger = {
    name = "discharger",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/discharger_item.png",
    icon_size = 96,
    place_result = "discharger",

    stack_size = 50,
}

local iron_citrate = {
    name = "iron-citrate",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/iron_citrate.png",
    icon_size = 100,

    stack_size = 50,
}

local copper_citrate = {
    name = "copper-citrate",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/copper_citrate.png",
    icon_size = 100,

    stack_size = 50,
}

local solid_copper_oxide = {
    name = "solid-copper-oxide",
    type = "item",

    icons = {
        {
            -- Layer 1: The "Base"
            -- This keeps the item solid and opaque.
            icon = "__processing-went-harder__/graphics/items/solid_iron_oxide.png",
            icon_size = 100,
        },
        {
            -- Layer 2: The "Blue Wash"
            -- This sits on top and provides the color.
            icon = "__processing-went-harder__/graphics/items/solid_iron_oxide.png",
            icon_size = 100,
            -- Use a high Blue and a slight amount of others to keep it from being "pure" neon.
            tint = {r = 0.1, g = 0.5, b = 1.0, a = 0.8}, 
        }
    },

    stack_size = 50,
}

local lemon_machine = {
    name = "lemon-machine",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/lemon_machine_item.png",
    icon_size = 96,

    stack_size = 50,

    place_result = "lemon-machine",
}

local electromagnet = {
    name = "electromagnet",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/electromagnet.png",
    icon_size = 100,

    stack_size = 50,
}

local electromagnetic_science_pack = {
    name = "electromagnetic-science-pack",
    type = "tool",
    durability = 1,

    icon = "__processing-went-harder__/graphics/items/electromagnetic_science_pack.png",
    icon_size = 64,

    stack_size = 100,
}

local assembling_machine_1_1 = util.table.deepcopy(data.raw["item"]["assembling-machine-1"])

assembling_machine_1_1.name = "assembling-machine-1_1"
assembling_machine_1_1.place_result = "assembling-machine-1_1"
assembling_machine_1_1.icons = {
    {
        icon = "__base__/graphics/icons/assembling-machine-1.png",
        icon_size = 64,
        tint = {r = 0.3, g = 0.3, b = 0.5, a = 1}
    }
}

local wood_plate = {
    name = "wood-plate",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/wood_plate.png",
    icon_size = 64,

    stack_size = 100,
}

local wood_chips = {
    name = "wood-chips",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/wood_chips.png",
    icon_size = 64,

    stack_size = 200,
}

local compost = {
    name = "compost",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/compost.png",
    icon_size = 100,

    stack_size = 50,
}

local soil = {
    name = "soil",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/soil.png",
    icon_size = 100,

    stack_size = 50,
}

local composter = {
    name = "composter",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/composter_item.png",
    icon_size = 96,

    stack_size = 200,
    place_result = "composter",
}

local citric_acid = {
    name = "citric-acid",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/citric_acid.png",
    icon_size = 100,

    stack_size = 100,
}

local crushed_iron_ore = {
    name = "crushed-iron-ore",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/crushed_iron_ore.png",
    icon_size = 64,

    stack_size = 200,
}

local depleted_crushed_iron_ore = {
    name = "depleted-crushed-iron-ore",
    type = "item",

    icon = "__processing-went-harder__/graphics/items/depleted_crushed_iron_ore.png",
    icon_size = 64,

    stack_size = 200,
}


local purified_iron_citrate_1 = {
    name = "purified-iron-citrate-1",
    type = "item",

    icons = {
        {
            icon = "__processing-went-harder__/graphics/items/iron_citrate.png",
            icon_size = 100,
        },
        {
            icon = "__processing-went-harder__/graphics/items/purified_1.png",
            icon_size = 64,
            shift = {-10, -10},
            scale = 0.3,
        },
    },

    stack_size = 50,
}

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

local purified_solid_iron_oxide_1 = item_with_purified_tier("solid-iron-oxide", "__processing-went-harder__/graphics/items/solid_iron_oxide.png", 100, 1)
local purified_iron_plate_1 = item_with_purified_tier("iron-plate", BASEICON .. "iron-plate.png", 64, 1)
local purified_iron_stick_1 = item_with_purified_tier("iron-stick", BASEICON .. "iron-stick.png", 64, 1)

data:extend{electricFan, oreRefinery1, deoxidizer1, casting_machine, raw_crushed_sulfur, raw_sulfur, crusher, washer, temperature_control_unit, crushed_sulfur_1, oxidiser, salt}
data:extend{crushed_sulfur_2, crushedSulfur3, centrefuge, ozonator, solid_rocket_fuel, bitumen, resin, fluid_wagon_2, asphalt_brick, non_crushing_miner, sulfur_brick, quantum_scrap}
data:extend{quantum_science_pack, blank_fluctuation_data_card, fluctuation_data_card, quantum_plant, car_wagon, metallurgy_science_pack, mixer_unit, speed_control_unit, solid_iron_oxide}
data:extend{inserter_rail, glass, lightning_rocket, lightning_rocket_launcher, energy, advanced_chemical_plant, titanium_oxyhydroxide, iron_sulphate, sand, titanium_dioxide, titanium_plate}
data:extend{titaniumArmor, sifter, refined_sand, gravel, whipflower, lemon, squeezed_lemon, electronics_science_pack, valve, lemon_farm, lemon_battery, lemon_science_pack, discharged_lemon_battery}
data:extend{discharger, iron_citrate, copper_citrate, solid_copper_oxide, lemon_machine, electromagnet, electromagnetic_science_pack, assembling_machine_1_1, wood_plate, wood_chips, compost_icon, soil}
data:extend{compost, soil, composter, citric_acid, crushed_iron_ore, depleted_crushed_iron_ore, purified_iron_citrate_1, purified_solid_iron_oxide_1, purified_iron_plate_1, purified_iron_stick_1}