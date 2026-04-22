local noise = require("noise")
local tne = noise.to_noise_expression
local autoplace_controls = {
    type = "autoplace-control",
    category = "resource",
    name = "sulfur-ore",
    richness = true,
    order = "r-pho"
}

local noise_layers = {
    type = "noise-layer",
    name = "sulfur-ore"
}

local resource = {
    type = "resource",
    name = "sulfur-ore",
    category = "sulfur",
    icon = "__processing-went-harder__/graphics/items/raw_crushed_sulfur.png",
	icon_size = 48,
    flags = {"placeable-neutral"},
    order = "a-b-a",
    map_color = {r = 0.9, g = 0.9, b = 0.1},
    highlight = true,
    map_grid = false,
    minable = {
        mining_time = 1,
        results = {
            {"raw-sulfur", 1}
        },
        -- fluid_amount = 50,
        -- required_fluid = "syngas"
    },
    collision_box = {{-0.4, -0.4}, {0.4, 0.4}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    drawing_box = {{-0.5, -0.5}, {0.5, 0.5}},
    tree_removal_probability = 0.7,
    tree_removal_max_distance = 32 * 32,
    autoplace = {
        name = "sulfur-ore",
        order = "b-sulfur-ore",
        control = "sulfur-ore",
        -- We return the chance of spawning on any given tile here

        probability_expression = noise.define_noise_function( function(x, y, tile, map)
            -- This is the user's map setting for the frequency of this ore
            local frequency_multiplier = noise.var("control-setting:sulfur-ore:frequency:multiplier")
            -- 0% chance of spawning in starting area (tier == 0)
            -- Using this is equivalent to has_starting_area_placement = false
            local tier = noise.clamp(noise.var("tier"), 0, 1)
            -- 1 in 64 chunks (each chunk is 64x64 tiles)
            -- local desired_frequency = 1 / (64 * 64^2)
            local desired_frequency = 1 / (64^2)
            local seed = 0
            
            -- Our final chance, likely a very, very small decimal
            return 0
        end),
        
        -- We return the richness here, which is just the quantity the resource tile yields
        richness_expression = noise.define_noise_function( function(x, y, tile, map)
            -- This is the user's map setting for richness of this ore
            -- We ignore size here because we're always a single tile resource
            local richness_multiplier = noise.var("control-setting:sulfur-ore:richness:multiplier")
            -- This is the distance from the starting position, which is how vanilla scales ore yield
            local distance_value = noise.var("distance")
            -- This is our multiplier for the above, determining the yield gains over distance
            local scalar = 2^16
            local size = noise.var("control-setting:sulfur-ore:size:multiplier")
            -- Add it all together or what is likely a pretty big number
            return 0
        end)
    },
    stage_counts = {0},
    stages = {
        sheet = {
            filename = "__processing-went-harder__/graphics/ores/sulfur_ore.png",
            priority = "extra-high",
            width = 48,
            height = 48,
            frame_count = 1,
            variation_count = 1,
            shift = {0.0, -0.0},
        }
    },

    allow_patch_blobiness = true
}

data:extend{autoplace_controls, noise_layers, resource}
