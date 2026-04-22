local fluid_wagon_2 = {
  type = "fluid-wagon",
  name = "fluid-wagon-2",
  icon = "__processing-went-harder__/graphics/items/fluid_wagon_2.png", -- not this
  icon_size = 48,
  flags = {"placeable-neutral", "player-creation", "placeable-off-grid"},
  minable = {mining_time = 0.5, result = "fluid-wagon-2"},
  mined_sound = {filename = "__core__/sound/deconstruct-large.ogg",volume = 0.8},
  max_health = 600,
  corpse = "fluid-wagon-remnants",
  dying_explosion = "fluid-wagon-explosion",
  collision_box = {{-0.6, -2.4}, {0.6, 2.4}},
  selection_box = {{-1, -2.703125}, {1, 3.296875}},
  --damaged_trigger_effect = hit_effects.entity(),
  vertical_selection_shift = -0.5,
  weight = 400,
  max_speed = 1.7,
  braking_force = 25,
  friction_force = 0.40,
  air_resistance = 0.0050,
  connection_distance = 3,
  joint_distance = 4,
  energy_per_hit_point = 5,
  capacity = 75000,
  resistances =
  {
    {
      type = "fire",
      decrease = 15,
      percent = 90
    },
    {
      type = "physical",
      decrease = 15,
      percent = 20
    },
    {
      type = "impact",
      decrease = 50,
      percent = 40
    },
    {
      type = "explosion",
      decrease = 15,
      percent = 30
    },
    {
      type = "acid",
      decrease = 3,
      percent = 90
    }
  },
  --back_light = rolling_stock_back_light(),
  stand_by_light = rolling_stock_stand_by_light(),
  color = {r = 0.333, g = 0.768, b = 0.913},
  pictures =
  {
    layers =
    {
      {
        dice = 4,
        priority = "very-low",
        size = 48,
        direction_count = 256,
        allow_low_quality_rotation = true,
        filenames = -- not this
        {
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png",
          "__processing-went-harder__/graphics/items/fluid_wagon_2.png"
        },
        line_length = 4,
        lines_per_file = 4,
        shift = util.by_pixel(0, 0),
        -- hr_version =
        -- {
        --   priority = "very-low",
        --   dice = 4,
        --   width = 480,
        --   height = 448,
        --   direction_count = 256,
        --   allow_low_quality_rotation = true,
        --   filenames =
        --   {
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-1.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-2.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-3.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-4.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-5.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-6.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-7.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-8.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-9.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-10.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-11.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-12.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-13.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-14.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-15.png",
        --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/hr-generic-fluid-wagon-16.png",
        --   },
        --   line_length = 4,
        --   lines_per_file = 4,
        --   shift = util.by_pixel(0, 0),
        --   scale = 0.6,
        -- }
      },
      -- {
      --   dice = 4,
      --   priority = "very-low",
      --   size = 48,
      --   direction_count = 256,
      --   draw_as_glow = true,
      --   blend_mode = "additive",
      --   tint = {r = 0.878, g = 1.0, b = 1.0, a = 1.0},
      --   allow_low_quality_rotation = true,
      --   filenames = -- this
      --   {
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --     "__processing-went-harder__/graphics/items/resin.png",
      --   },
      --   line_length = 4,
      --   lines_per_file = 4,
      --   shift = util.by_pixel(0, 0),
      --   -- hr_version =
      --   -- {
      --   --   priority = "very-low",
      --   --   dice = 4,
      --   --   width = 480,
      --   --   height = 448,
      --   --   direction_count = 256,
      --   --   draw_as_glow = true,
      --   --   blend_mode = "additive",
      --   --   tint = {r = 0.878, g = 1.0, b = 1.0, a = 1.0},
      --   --   allow_low_quality_rotation = true,
      --   --   filenames =
      --   --   {
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-1.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-2.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-3.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-4.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-5.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-6.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-7.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-8.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-9.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-10.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-11.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-12.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-13.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-14.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-15.png",
      --   --       "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/light/hr-generic-fluid-wagon-16.png",
      --   --   },
      --   --   line_length = 4,
      --   --   lines_per_file = 4,
      --   --   shift = util.by_pixel(0, 0),
      --   --   scale = 0.6,
      --   -- }
      -- },

      -- {
      --   priority = "very-low",
      --   dice = 4,
      --   flags = { "shadow" },
      --   width = 480,
      --   height = 448,
      --   direction_count = 256,
      --   draw_as_shadow = true,
      --   allow_low_quality_rotation = true,
      --   filenames =
      --   {
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-1.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-2.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-3.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-4.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-5.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-6.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-7.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-8.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-9.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-10.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-11.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-12.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-13.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-14.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-15.png",
      --     "__pyhightechgraphics__/graphics/entity/ht-generic-fluid-wagon/sh-16.png",
      --   },
      --   line_length = 4,
      --   lines_per_file = 4,
      --   scale = 0.55,
      --   shift = util.by_pixel(0, 0),
      -- }
    }
  },
  minimap_representation =
  {
    filename = "__processing-went-harder__/graphics/items/fluid_wagon_2.png", -- not this
    flags = {"icon"},
    size = 48,
    scale = 1
  },
  selected_minimap_representation =
  {
    filename = "__processing-went-harder__/graphics/items/fluid_wagon_2.png", -- not this
    flags = {"icon"},
    size = 48,
    scale = 1
  },
  --wheels = standard_train_wheels,
  drive_over_tie_trigger = drive_over_tie(),
  tie_distance = 50,
  crash_trigger = crash_trigger(),
  -- open_sound = sounds.cargo_wagon_open,
  -- close_sound = sounds.cargo_wagon_close,
  -- sound_minimum_speed = 1,
  -- vehicle_impact_sound = sounds.generic_impact,
  water_reflection = locomotive_reflection(),
}

-- data:extend{fluid_wagon_2}
local fluid_wagon_2_2 = table.deepcopy(data.raw["fluid-wagon"]["fluid-wagon"])
fluid_wagon_2_2.name = "fluid-wagon-2"
fluid_wagon_2_2.capacity = 50000

data:extend{fluid_wagon_2_2}