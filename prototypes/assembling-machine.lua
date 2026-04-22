local oreRefinery1 = {
    name = "ore-refinery-1",
    type = "assembling-machine",

    crafting_categories = {"ore-refining"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "150kW",

    minable = {
        result = "ore-refinery-1",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/ore_refinery_1_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/ore_refinery_1_building.png",
        size = 96,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},

    fluid_boxes = 
    {
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={1,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={-1,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="input", position={0,-2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local deoxidizer1 = {
    name = "deoxidizer-1",
    type = "assembling-machine",

    crafting_categories = {"liquid-resourse-deoxidation"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "75kW",

    minable = {
        result = "deoxidizer-1",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/deoxidizer_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/deoxidizer_building.png",
        size = 130,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},

    fluid_boxes = 
    {
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 1,
            base_level = -1,
            pipe_connections = {{type="input", position={-1,-2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 1,
            base_level = -1,
            pipe_connections = {{type="input", position={1,-2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 1,
            pipe_connections = {{type="output", position={-1,2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local crusher = {
    name = "crusher",
    type = "assembling-machine",

    crafting_categories = {"crushing"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "175kW",

    minable = {
        result = "crusher",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/crusher_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/crusher_building.png",
        size = 96,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
}

local washer = {
    name = "washer",
    type = "assembling-machine",

    crafting_categories = {"washing"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    allowed_effects = {"speed", "productivity", "consumption", "pollution"},
    module_specification = {module_slots = 2},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "80kW",

    minable = {
        result = "washer",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/washer_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/washer_building.png",
        size = 96,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},

    fluid_boxes = 
    {
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="input", position={1,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={-1,2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local oxidiser = {
    name = "oxidiser",
    type = "assembling-machine",

    crafting_categories = {"oxidisation"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "1500kW",

    minable = {
        result = "oxidiser",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/oxidiser_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/oxidiser_building.png",
        size = 96,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},

    fluid_boxes = 
    {
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 100,
            base_level = -10,
            pipe_connections = {{type="input", position={1,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 100,
            base_level = -10,
            pipe_connections = {{type="input", position={-1,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={0,-2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local centrefuge = {
    name = "centrefuge",
    type = "assembling-machine",

    crafting_categories = {"centrefugal-separation"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "400kW",

    minable = {
        result = "centrefuge",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/centrefuge_item.png",
    icon_size = 48,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/centrefuge_building.png",
        size = 48,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},

    fluid_boxes = 
    {
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 100,
            base_level = -10,
            pipe_connections = {{type="input", position={1,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 100,
            base_level = -10,
            pipe_connections = {{type="input", position={-1,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={-1,-2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={0,-2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={1,-2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local ozonator = {
    name = "ozonator",
    type = "assembling-machine",

    crafting_categories = {"ozonation"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "600kW",

    minable = {
        result = "ozonator",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/ozonator_item.png",
    icon_size = 48,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/ozonator_building.png",
        size = 100,
        frame_count = 10,
        line_length = 5
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},

    fluid_boxes = 
    {
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={0,-2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local quantum_plant = {
    name = "quantum-plant",
    type = "assembling-machine",
    
    localised_description = "Performes quantum stuff. Press Shift + M to switch to lab mode",

    crafting_categories = {"quantum-fluctuationing"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    allowed_effects = {"speed", "productivity", "consumption", "pollution"},
    module_specification = {module_slots = 2},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "1MW",

    minable = {
        result = "quantum-plant",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/quantum_plant_item.png",
    icon_size = 300,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/quantum_plant_building.png",
        size = 300,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{4.5, -4.5}, {4.5, 4.5}},
    selection_box = {{-4.5, -4.5}, {4.5, 4.5}},
    collision_box = {{-4.4, -4.4}, {4.4, 4.4}},

    fluid_boxes = 
    {
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={4,5}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={-4,5}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="input", position={0,-5}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local casting_machine = {
    name = "casting-machine",
    type = "assembling-machine",

    crafting_categories = {"casting"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "25kW",

    minable = {
        result = "casting-machine",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/casting_machine_item.png",
    icon_size = 48,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/casting_machine_building.png",
        size = 300,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},

    fluid_boxes = 
    {
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 100,
            base_level = -10,
            pipe_connections = {{type="input", position={-1,-2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 100,
            base_level = -10,
            pipe_connections = {{type="input", position={1,-2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="output", position={0,2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local lightning_rocket_launcher = { -- trust me, its actually an assembler
    name = "lightning-rocket-launcher",
    type = "assembling-machine",

    crafting_categories = {"lightning-rocket-launching"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "void"
    },
    energy_usage = "1W",

    minable = {
        result = "lightning-rocket-launcher",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/lightning_rocket_launcher_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/lightning_rocket_launcher_building.png",
        size = 400,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
}

local advanced_chemical_plant = {
    name = "advanced-chemical-plant",
    type = "assembling-machine",

    crafting_categories = {"advanced-chemistry"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "200kW",

    minable = {
        result = "advanced-chemical-plant",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/advanced_chemical_plant_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/advanced_chemical_plant_building.png",
        size = 128,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-2, -2}, {2, 2}},
    selection_box = {{-2, -2}, {2, 2}},
    collision_box = {{-1.9, -1.9}, {1.9, 1.9}},

    fluid_boxes = 
    {
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = -1,
            pipe_connections = {{type = "input", position = {0.5,2.5}}},
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = -1,
            pipe_connections = {{type="input", position={-1.5,2.5}}},
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = -1,
            pipe_connections = {{type="input", position={1.5,-2.5}}},
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = -1,
            pipe_connections = {{type="input", position={-0.5,-2.5}}},
        },

        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 1,
            pipe_connections = {{type = "output", position = {2.5,1.5}}},
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 1,
            pipe_connections = {{type="output", position={2.5,-0.5}}},
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 1,
            pipe_connections = {{type="output", position={-2.5,0.5}}},
        },
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 1,
            pipe_connections = {{type="output", position={-2.5,-1.5}}},
        },
        off_when_no_fluid_recipe = false
    }
}


local sifter = {
    name = "sifter",
    type = "assembling-machine",

    crafting_categories = {"sifting"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = 0.06,
    },
    energy_usage = "100kW",

    minable = {
        result = "sifter",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/sifter_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/sifter_building.png",
        size = 96,
        scale = 1.33,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-2, -2}, {2, 2}},
    selection_box = {{-2, -2}, {2, 2}},
    collision_box = {{-1.9, -1.9}, {1.9, 1.9}},
}

local lemon_farm = {
    name = "lemon-farm",
    type = "assembling-machine",

    crafting_categories = {"lemon-farming"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = -0.06,
    },
    energy_usage = "10kW",

    minable = {
        result = "lemon-farm",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/lemon_farm_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/lemon_farm_building.png",
        size = 96,
        scale = 1,
        frame_count = 1,
        line_length = 1
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
    fluid_boxes = 
    {
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 0,
            pipe_connections = {{type="input", position={0,2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local discharger = {
    type = "burner-generator",
    name = "discharger",
    icon = "__processing-went-harder__/graphics/items/discharger_item.png",
    icon_size = 96,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    minable = {mining_time = 0.5, result = "discharger"},
    max_health = 300,
    corpse = "big-remnants",
    collision_box = {{-0.9, -0.9}, {0.9, 0.9}},
    selection_box = {{-1, -1}, {1, 1}},

    max_power_output = "250kW", 

    energy_source = {
        type = "electric",
        usage_priority = "secondary-output"
    },

    burner = {
        type = "burner",
        fuel_inventory_size = 1,
        burnt_inventory_size = 1,
        fuel_categories = {"electrical"},
        emissions_per_minute = 1,
    },

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/discharger_building.png",
        width = 64,
        height = 96,
        frame_count = 50,
        line_length = 50,
        shift = {0, -0.5}
    },
}

local lemon_machine = {
    name = "lemon-machine",
    type = "assembling-machine",

    crafting_categories = {"lemon-stuff"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},

    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = -0.06,
    },
    energy_usage = "100kW",

    minable = {
        result = "lemon-machine",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/lemon_machine_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/lemon_machine_building.png",
        width = 96,
        height = 96,
        frame_count = 75,
        line_length = 75,
        -- shift = {0, -0.5},
        premul_alpha = true
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
    fluid_boxes = 
    {
        {
            production_type = "output",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = 1,
            pipe_connections = {{type="output", position={0,2}}},
            secondary_draw_orders = {north = -1}
        },
        {
            production_type = "input",
            pipe_picture = assembler2pipepictures(),
            pipe_covers = pipecoverspictures(),
            base_area = 10,
            base_level = -1,
            pipe_connections = {{type="input", position={0,-2}}},
            secondary_draw_orders = {north = -1}
        },
        off_when_no_fluid_recipe = true
    }
}

local assembling_machine_1_1 = util.table.deepcopy(data.raw["assembling-machine"]["assembling-machine-1"])

assembling_machine_1_1_tint = {r = 0.3, g = 0.3, b = 0.5, a = 1}
assembling_machine_1_1.name = "assembling-machine-1_1"
assembling_machine_1_1.minable.result = "assembling-machine-1_1"
assembling_machine_1_1.crafting_speed = 0.75
assembling_machine_1_1.energy_usage = "100kW"

for _, layer in pairs(assembling_machine_1_1.animation.layers) do
    if not layer.draw_as_shadow then
        layer.tint = assembling_machine_1_1_tint
        if layer.hr_version then layer.hr_version.tint = assembling_machine_1_1_tint end
    end
end


if assembling_machine_1_1.working_visualisations then
    for _, vis in pairs(assembling_machine_1_1.working_visualisations) do
        if vis.animation and vis.animation.layers then
            for _, layer in pairs(vis.animation.layers) do
                if not layer.draw_as_shadow then
                    layer.tint = {r = 0.3, g = 0.3, b = 0.5, a = 1}
                    if layer.hr_version then layer.hr_version.tint = assembling_machine_1_1_tint end
                end
            end
        end
    end
end

local composter = {
    name = "composter",
    type = "assembling-machine",

    crafting_categories = {"composting"},
    crafting_speed = 1,
    flags = {"placeable-neutral", "placeable-player", "player-creation"},
    
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = -0.06,
    },
    energy_usage = "20kW",

    minable = {
        result = "composter",
        mining_time = 0.5
    },

    icon = "__processing-went-harder__/graphics/items/composter_item.png",
    icon_size = 96,
    stack_size = 50,

    animation = {
        filename = "__processing-went-harder__/graphics/assembling_machines/composter_building.png",
        size = 96,
        frame_count = 50,
        line_length = 50,
    },

    drawing_box = {{-1.5, -1.5}, {1.5, 1.5}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    collision_box = {{-1.4, -1.4}, {1.4, 1.4}},
}

data:extend{oreRefinery1, deoxidizer1, crusher, washer, oxidiser, centrefuge, ozonator, quantum_plant, casting_machine, lightning_rocket_launcher, advanced_chemical_plant, sifter, lemon_farm, discharger, lemon_machine, assembling_machine_1_1, composter}