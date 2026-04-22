local BASEICON = "__base__/graphics/icons/"

local non_crushing_miner = {
    type = "mining-drill",
    name = "non-crushing-miner",
    icon = "__processing-went-harder__/graphics/items/non_crushing_miner_item.png",
	icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "non-crushing-miner"},
    max_health = 600,
    resource_categories = {"sulfur"},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},

    mining_speed = 1,

    energy_source = {
        type = "void"
    },
    energy_usage = "1W",

    mining_power = 2,
    resource_searching_radius = 2,
    vector_to_place_result = {0, -2},

    radius_visualisation_picture = {
        filename = "__base__/graphics/entity/electric-mining-drill/electric-mining-drill-radius-visualization.png",
        width = 12,
        height = 12
    },
    animations = {
        layers = {
            {
                filename = "__processing-went-harder__/graphics/mining_machines/non_crushing_miner_building.png",
                size = 96,
                frame_count = 20,
                line_length = 5,
                animation_speed = 0.3,
            },
        }
    },
}

data:extend{non_crushing_miner}