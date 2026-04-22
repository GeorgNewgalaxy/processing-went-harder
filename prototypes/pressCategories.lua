local quantum_fluctuator_switch_mode = {
    type = "custom-input",
    name = "quantum-fluctuator-switch-mode",
    key_sequence = "SHIFT + M",
    consuming = "none"
}

local link_car = {
    type = "custom-input",
    name = "link-car",
    key_sequence = "C",
    consuming = "none"
}

local place_rail_inserter = {
    type = "custom-input",
    name = "place-rail-inserter",
    key_sequence = "K",
    consuming = "none"
}

data:extend{quantum_fluctuator_switch_mode, link_car, place_rail_inserter}