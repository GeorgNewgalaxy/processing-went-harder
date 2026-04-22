local quantum_lab = {
    name = "quantum-plant-lab-mode",
    type = "lab",

    localised_description = "Performes quantum stuff. Press Shift + M to switch to assembling mode",

    drawing_box = {{4.5, -4.5}, {4.5, 4.5}},
    selection_box = {{-4.5, -4.5}, {4.5, 4.5}},
    collision_box = {{-4.4, -4.4}, {4.4, 4.4}},

    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    allowed_effects = {"speed", "productivity", "consumption", "pollution"},
    module_specification = {module_slots = 5},

    energy_source = {
        type = "void"
    },
    energy_usage = "1W",

    minable = {
        result = "quantum-plant",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/quantum_plant_item.png",
    icon_size = 96,
    stack_size = 50,

    on_animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/quantum_plant_building.png",
        size = 300,
        frame_count = 1,
        line_length = 1
    },

    off_animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/quantum_plant_building.png",
        size = 300,
        frame_count = 1,
        line_length = 1
    },

    inputs = {"metallurgy-science-pack", "automation-science-pack", "logistic-science-pack", "chemical-science-pack", "production-science-pack", "utility-science-pack", "space-science-pack", "quantum-science-pack"},
    researching_speed = 1
}

data:extend{quantum_lab}