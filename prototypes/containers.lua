local car_wagon = {
  type = "container",
  name = "car-wagon",

  flags = {"placeable-player", "player-creation", "not-rotatable"},

  minable = {mining_time = 1, result = "car-wagon"},

  icon = "__processing-went-harder__/graphics/containers/car_wagon.png",
  icon_size = 48,

  picture = {
    filename = "__processing-went-harder__/graphics/containers/car_wagon.png",
    width = 48,
    height = 48,
  },

  collision_box = {{-0.5, -0.5}, {0.5, 0.5}},
  selection_box = {{-0.5, -0.5}, {0.5, 0.5}},

  inventory_size = 20
}

data:extend{car_wagon}