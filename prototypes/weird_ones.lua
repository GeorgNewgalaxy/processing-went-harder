local lightning_power = table.deepcopy(data.raw["electric-energy-interface"]["hidden-electric-energy-interface"])
lightning_power.name = "lightning-power"
lightning_power.energy_source = {
    type = "electric",
    usage_priority = "secondary-output",
    buffer_capacity = "8MJ",
    output_flow_limit = "100000kW",
    input_flow_limit = "0kW",
    render_no_power_icon = false
}

local whipflower = {
    type = "container",
    name = "whipflower",
    icon = "__processing-went-harder__/graphics/wildlife/whipflower.png",
    icon_size = 32,
    collision_box = {{-0.5, -1}, {0.5, 0.75}},
    selection_box = {{-0.5, -1}, {0.5, 0.75}},
    inventory_size = 0,
    fast_replaceable_group = "container",
    max_health = 250,
    corpse = "small-remnants",
    picture =
    {
      filename = "__processing-went-harder__/graphics/wildlife/whipflower.png",
      priority = "extra-high",
      width = 32,
      height = 64,
    },
    minable = {mining_time = 2, result = "whipflower"},
}

data:extend{lightning_power, whipflower}