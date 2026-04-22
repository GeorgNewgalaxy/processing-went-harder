local resource_autoplace = require("resource-autoplace")

-- 1. Create the Map Gen Sliders (Autoplace Control)
-- This makes "Sulfur Ore" appear in the New Game menu.
data:extend({
  {
    type = "autoplace-control",
    category = "resource",
    name = "sulfur-ore",
    richness = true,
    order = "b-e"
  }
})

-- 2. Create the Ore Entity
data:extend({
  {
    type = "resource",
    category = "sulfur",
    name = "sulfur-ore",
    icon = "__processing-went-harder__/graphics/items/raw_sulfur.png",
    icon_size = 48,
    flags = {"placeable-neutral"},
    order="a-b-a",
    
    -- This defines what you get when you mine it
    minable = {
      mining_time = 1,
      result = "raw-sulfur" -- Gives the standard 'sulfur' item
    },
    
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

    -- === THE IMPORTANT PART: GENERATION LOGIC ===
    -- This helper function automatically sets up the noise layers for Nauvis
    autoplace = resource_autoplace.resource_autoplace_settings({
      name = "sulfur-ore", -- Must match the autoplace-control name above
      order = "c", 
      base_density = 8, -- How much ore is in a patch
      base_spots_per_km2 = 1.25, -- How frequent the patches are (Iron is ~2.5)
      has_starting_area_placement = true, -- Should it spawn near the crash site?
      regular_rq_factor_multiplier = 1,
      candidate_spot_count = 22, -- Helps finding valid spots
    }),

    -- Visuals (Using stone sprite as a placeholder, tinted yellow)
    stage_counts = {1}, 

    -- 2. Define that single stage
    stages = {
      sheet = {
        filename = "__processing-went-harder__/graphics/ores/sulfur_ore.png",
        priority = "extra-high",
        width = 48,  -- Ensure this matches your actual image width
        height = 48, -- Ensure this matches your actual image height
        frame_count = 1,
        variation_count = 1,
        -- Optional: removing tint since you have a custom colored sprite
        tint = {r=1, g=1, b=1, a=1} 
      }
    },
    map_color = {r=1, g=1, b=0} -- Yellow on the minimap
  }
})

data.raw.resource["sulfur-ore"].autoplace = resource_autoplace.resource_autoplace_settings({
    name = "sulfur-ore",         -- Must match the autoplace-control name above
    order = "c",                 -- Sort order in the map generation
    base_density = 8,            -- Amount of ore per tile
    base_spots_per_km2 = 1.25,   -- Frequency of patches (Iron is roughly 2.5)
    has_starting_area_placement = false, -- Spawns in the starting area?
    regular_rq_factor_multiplier = 1,
    candidate_spot_count = 22,   -- Higher = more "clumped" search
})
