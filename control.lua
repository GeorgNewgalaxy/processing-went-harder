local helper = require("prototypes.helper")
-- table.insert(game.data.raw["mining-drill"]["area-mining-drill"].resource_categories, "sulfur")

local chunk_size = 64

local highest_spawned_distance = 0 -- in chunks
local sulfur_ore_locations = {}

function convert_absolute_to_chunk_coordinates(spawn_position)
    local chunk_x = nil
    if spawn_position.x < 0 then
        chunk_x = math.floor(spawn_position.x/chunk_size)
    else
        chunk_x = math.ceil(spawn_position.x/chunk_size)
    end
    local chunk_y = nil
    if spawn_position.y < 0 then
        chunk_y = math.floor(spawn_position.y/chunk_size)
    else
        chunk_y = math.ceil(spawn_position.y/chunk_size)
    end
    return {x = chunk_x, y = chunk_y}
end

function update_sulfur_ore_locations_if_necessary(chunk_pos)
    if (chunk_pos.x)*(chunk_pos.x) + (chunk_pos.y)*(chunk_pos.y) < highest_spawned_distance then
        return
    end
    highest_spawned_distance = highest_spawned_distance + 6
    local number_of_patches = highest_spawned_distance * (1.0/1.5 + math.random()/2.0)
    for i=1,number_of_patches do
        local theta = math.random()*2*(math.pi)
        table.insert(sulfur_ore_locations, {x = chunk_size*highest_spawned_distance*math.cos(theta), y = chunk_size*highest_spawned_distance*math.sin(theta)})
    end
end

function sulfur_ore_richness(spawn_position)
    local max_distance = 10
    for _, p in pairs(sulfur_ore_locations) do
        local distance = (spawn_position.x - p.x)*(spawn_position.x - p.x) + (spawn_position.y - p.y)*(spawn_position.y - p.y)
        if distance < max_distance*max_distance then
            return (max_distance - math.sqrt(distance))*1000
        end
    end
    return 0
end


function EXECUTE_ALL_FUNCTIONS(chunk_position)
    update_sulfur_ore_locations_if_necessary(chunk_position)
end


local surface_ores = {
    -- (2*(math.sin(spawn_position.x/10)/2 + math.sin(spawn_position.y/10)/2)^11 - 0.9)*5000
    {surface = "nauvis", variants = {"sulfur-ore"}, richness_function = function(spawn_position) return sulfur_ore_richness(spawn_position) end, force = "player"},
}

function get_map_gen_settings()
    -- Define your variable here (or at the top of the file)
    local cave_tile_name = "concrete" 

    local settings = game.surfaces["nauvis"].map_gen_settings
    
    settings.cliff_settings.richness = 0
    settings.autoplace_controls = {} 
    settings.default_enable_all_autoplace_controls = false 
    
    settings.autoplace_settings["entity"] = { settings = {} }
    settings.autoplace_settings["decorative"] = { settings = {} }

    -- === THE CHANGE ===
    -- Use brackets [ ] to use the value inside the variable
    settings.autoplace_settings["tile"] = {
        settings = {
            [cave_tile_name] = { frequency = 1, richness = 1, size = 1 }
        }
    }

    -- === WARNING ===
    -- This switch only works if the tile in 'cave_tile_name' has been 
    -- modified in data.lua to listen for "concrete_enabled_switch".
    settings.property_expression_names = settings.property_expression_names or {}
    settings.property_expression_names["concrete_enabled_switch"] = "force_concrete_on"
    
    return settings
end

-- function len(t)
--     local count = 0
--     for _, _ in pairs(t) do
--         count = count + 1
--     end
--     return count
-- end

function mod(n, m)
    if n < m then
        return n
    end
    return mod(n - m, m)
end

function pos(x_, y_)
    return {x = x_, y = y_}
end

function add_default_surface_spawn(surface_) -- buggy stuff, dont use until tested
    for i=0,80,1 do
        local x_ = mod(i, 9) - 4
        local y_ = math.floor(i/9) - 4
        table.insert(spawned_chunks, {surface = surface_, position = {x = x_, y = y_}})
    end
end

function generate_caves(tableIn)
    local player = game.get_player(tableIn.player_index)
    -- game.print("My mod works!!!")
    game.create_surface("caves", get_map_gen_settings())
    local caves = game.get_surface(2)
    -- caves.create_entity{name = "big-biter", position= {1, 0}, force = game.forces.player}
    -- player.teleport({0, 0}, caves)
end

function to_caves(tableIn)
    local player = game.get_player(tableIn.player_index)
    local caves = game.get_surface(2)
    player.teleport({0, 0}, caves)
end

function to_nauvis(tableIn)
    local player = game.get_player(tableIn.player_index)
    local nauvis = game.get_surface(1)
    player.teleport({0, 0}, nauvis)
end

function check_for_cave_entrances(tableIn)
    local player = game.get_player(tableIn.player_index)
    local surface_name = player.surface.name
    if not game.get_surface(2) then
        generate_caves(tableIn)
    end

    local player_pos = player.position
    local surface = game.surfaces[surface_name]
    local nauvis = game.get_surface(1)
    local caves = game.get_surface(2)
    local entities = surface.find_entities({{-10 + player_pos.x, -10 + player_pos.y}, {10 + player_pos.x, 10 + player_pos.y}})
    if next(entities) then
        for _, p in pairs(entities) do
            -- surface.create_entity{name = 'small-biter', position = p.position}
            local dist = ((p.position.x - player_pos.x)^2 + (p.position.y - player_pos.y)^2)^0.5
            if (dist < 2) and (p.name == "wooden-chest") then
                if surface_name == "nauvis" then
                    player.teleport({player_pos.x, player_pos.y}, caves)
                elseif surface_name == "caves" then
                    player.teleport({player_pos.x, player_pos.y}, nauvis)
                else
                    game.print("What?!")
                end

            end
        end
    end
end

function ore_spawn_enclosed(tableIn)
    -- Factorio freeplay default explored map is 9x9 chunks
    local player = game.get_player(tableIn.player_index)
    local surface_name = player.surface.name
    local spawned_chunks = {}

    for i=0,80,1 do
        local x_ = mod(i, 9) - 4
        local y_ = math.floor(i/9) - 4
        table.insert(spawned_chunks, {surface = "nauvis", position = {x = x_, y = y_}})
        table.insert(spawned_chunks, {surface = "caves", position = {x = x_, y = y_}})
    end

    function print_spawned_chunks(tableIn)
        for i=1,helper.len(spawned_chunks) - 5,1 do
            game.print(spawned_chunks[i])
        end
    end

    commands.add_command("print_spawned_chunks", "no help here", print_spawned_chunks)

    return function(tableIn)
        local player = game.get_player(tableIn.player_index)
        local player_pos = player.position
        local surface_name = player.surface.name
        local surface = player.surface
        local chunk_position = {x = math.floor(player_pos.x/chunk_size), y = math.floor(player_pos.y/chunk_size)}

        local surface_ore_settings = {}
        for i=1,helper.len(surface_ores),1 do
            local settings = surface_ores[i]
            if settings.surface == surface_name then
                table.insert(surface_ore_settings, settings)
            end
        end

        local match_found = 0
        for i=1,helper.len(spawned_chunks),1 do
            local chunk_iterator = spawned_chunks[i]
            local chunk_iterator_pos = chunk_iterator.position
            if chunk_iterator.surface == surface_name then
                if (chunk_iterator_pos.x == chunk_position.x) and (chunk_iterator_pos.y == chunk_position.y) then
                    match_found = 1
                end
            end
        end

        if match_found == 0 then
            table.insert(spawned_chunks, {surface = surface_name, position = chunk_position})
            for x_add=0,chunk_size,1 do
                for y_add=0,chunk_size,1 do
                    local spawn_position = {x = chunk_position.x*chunk_size + x_add, y = chunk_position.y*chunk_size + y_add}
                    if surface.is_chunk_generated({chunk_position.x, chunk_position.y}) then
                        if surface.get_tile(player_pos.x + x_add, player_pos.y + y_add).collides_with("ground-tile") then
                            for i=1,helper.len(surface_ore_settings),1 do
                                local settings = surface_ore_settings[i]
                                local func = settings.richness_function
                                local spawn_richness = func(spawn_position)
                                local chunk_position = convert_absolute_to_chunk_coordinates(spawn_position)
                                EXECUTE_ALL_FUNCTIONS({x = chunk_position.x, y = chunk_position.y})
                                if spawn_richness > 1 then
                                    surface.create_entity({name = settings.variants[math.random(#settings.variants)], amount = spawn_richness, position = {spawn_position.x, spawn_position.y}, force=game.forces[settings.force]})
                                end
                            end
                        end
                    end
                end
            end
            -- game.print("New chunk spawned!")
        end
    end
end

local ore_spawn = 0

function on_player_moved(tableIn)
    check_for_cave_entrances(tableIn)
    -- if ore_spawn == 0 then
    --     ore_spawn = ore_spawn_enclosed(tableIn)
    -- end
    -- ore_spawn(tableIn)
end

function distance_between(pos1, pos2)
    local difference = {x = pos1.x - pos2.x, y = pos1.y - pos2.y}
    local length = (difference.x^2 + difference.y^2)^0.5
    return length
end

script.on_event(defines.events.on_player_changed_position, on_player_moved)

script.on_event("quantum-fluctuator-switch-mode", function(event) 
    local player = game.players[event.player_index]
    local surface = player.surface
    local selected = player.selected
    if selected then
        if selected.name == "quantum-plant" then
            surface.create_entity({name = "quantum-plant-lab-mode", position = selected.position, force = player.force})
            selected.destroy()
            return
        end

        if selected.name == "quantum-plant-lab-mode" then
            surface.create_entity({name = "quantum-plant", position = selected.position, force = player.force})
            selected.destroy()
        end
    end
end)

local car_linking = 0
local links = {}

function car_linking_enclosed(event)
    local player = game.players[event.player_index]
    local link_stage = 2
    local link = {}
    return function(tableIn)
        local surface = player.surface
        local selected = player.selected

        if selected then
            if (selected.name == "car") and (link_stage == 2) then
                link_stage = 1
                link.car = selected
                link.is_completed = false
            end

            if (selected.name == "car-wagon") and (link_stage == 1) then
                link_stage = 2
                link.wagon = selected
                link.is_completed = true
                local distance = distance_between(link.car.position, link.wagon.position)
                link.distance = distance
                if distance < 3 then
                    game.print("Linking successful!")
                    table.insert(links, link)
                else
                    game.print("Linking too far! Linking unsuccessful!")
                end
                link = {}
            end
        end
    end
end

function on_car_linking(tableIn)
    if car_linking == 0 then
        car_linking = car_linking_enclosed(tableIn)
    end
    car_linking(tableIn)
end

function check_for_entity_presence(entity)
    return pcall(function()
        local cloned = entity.clone({position = {x = 0, y = 0}, create_build_effect_smoke = false})
        cloned.destroy()
    end)
end

script.on_event("link-car", on_car_linking)

function place_rail_inserter_call(event)
    local player = game.players[event.player_index]
    local surface = player.surface
    local cursor_stack = player.cursor_stack
    local cursor_position = event.cursor_position
    if cursor_stack.valid_for_read and (cursor_stack.name == "inserter") then
        if cursor_stack.count > 1 then
            cursor_stack.set_stack({name = cursor_stack.name, count = cursor_stack.count - 1})
        else
            cursor_stack.clear()
        end
    end
    surface.create_entity({name = "inserter", position = cursor_position, force = player.force})
end

script.on_event("place-rail-inserter", place_rail_inserter_call)

local launchers_and_sources = {}
local relative_tick = 0

script.on_event(defines.events.on_tick, function(event)
    relative_tick = relative_tick + 1
    local surface = game.get_surface("nauvis")

    -- Why?
    if relative_tick == 1 then
        local lightning_powers = surface.find_entities_filtered({name = "lightning-power"})
        for _, power in pairs(lightning_powers) do
            power.destroy()
        end
    end
    
    for i, link_iterator in pairs(links) do
        local car = link_iterator.car
        local wagon = link_iterator.wagon
        local is_completed = link_iterator.is_completed
        if is_completed then
            if check_for_entity_presence(car) then
                if check_for_entity_presence(wagon) then
                    if not (link_iterator.car.speed == 0) then
                        local difference = {x = car.position.x - wagon.position.x, y = car.position.y - wagon.position.y}
                        local length = (difference.x^2 + difference.y^2)^0.5
                        local new_wagon = wagon.clone({position = {x = (difference.x/length)*(length - link_iterator.distance) + wagon.position.x, y = (difference.y/length)*(length - link_iterator.distance) + wagon.position.y}, create_build_effect_smoke = false})
                        links[i].wagon = new_wagon
                        wagon.destroy()
                    end
                else
                    table.remove(links, i)
                    break
                end
            else
                table.remove(links, i)
                break
            end
        end
    end

    local lightning_rocket_launchers = surface.find_entities_filtered({name = "lightning-rocket-launcher"})
    local dismatch_idx = nil
    if len(lightning_rocket_launchers) > 0 then
        for i, launcher in pairs(lightning_rocket_launchers) do
            local did_find_one = false
            if len(launchers_and_sources) > 0 then
                for j, launcher_source in pairs(launchers_and_sources) do
                    if (launcher.position.x == launcher_source.launcher_.position.x) and (launcher.position.y == launcher_source.launcher_.position.y) then
                        did_find_one = true
                        break
                    end
                end
            end
            if not(did_find_one) then
                dismatch_idx = i
                table.insert(launchers_and_sources, {launcher_ = lightning_rocket_launchers[i], source = 0, tick = -1})
            end

            local output = launcher.get_output_inventory()
            local output_stack = output.find_item_stack("energy")
            if output_stack then
                output.clear()
                for j, launcher_source in pairs(launchers_and_sources) do
                    if launcher_source.tick == -1 then
                        launchers_and_sources[j].tick = relative_tick
                    end
                    if (launcher.position.x == launcher_source.launcher_.position.x) and (launcher.position.y == launcher_source.launcher_.position.y) then
                        if launcher_source.source == 0 then
                            local energy_source = surface.create_entity({name = "lightning-power", position = launcher.position, force = launcher.force})
                            -- energy_source.power_production = 16666667/10
                            launchers_and_sources[j].source = energy_source
                        end
                        break
                    end
                end
            end
            for j, launcher_source in pairs(launchers_and_sources) do
                if not(launcher_source.source == 0) then
                    if (launcher.position.x == launcher_source.launcher_.position.x) and (launcher.position.y == launcher_source.launcher_.position.y) then
                        if relative_tick > launcher_source.tick + 600 then
                            launchers_and_sources[j].source.destroy()
                            table.remove(launchers_and_sources, j)
                        end
                        break
                    end
                end
            end
        end
    end
end)

script.on_event(defines.events.on_player_mined_entity, function(event)
    local player = event.player
    local entity = event.entity
    local name = entity.name
    if name == "lightning-rocket-launcher" then
        for j, launcher_source in pairs(launchers_and_sources) do
            if (entity.position.x == launcher_source.launcher_.position.x) and (entity.position.y == launcher_source.launcher_.position.y) then
                table.remove(launchers_and_sources, j)
                break
            end
        end
    end
end)

local function give_starter_items(player)
  if player and player.valid then
    if player.character then
      player.character.insert{name="metallurgy-science-pack", count=20}
      player.character.insert{name="solar-panel", count=10}
      player.character.insert{name="medium-electric-pole", count=10}
      player.character.insert{name="lemon", count=100}
      player.character.insert{name="lab", count=1}
      player.character.insert{name="iron-plate", count=50}
      player.character.insert{name="copper-plate", count=50}
    end
  end
end

script.on_event(defines.events.on_player_created, function(event)
  local player = game.get_player(event.player_index)
  give_starter_items(player)
end)

script.on_event(defines.events.on_cutscene_cancelled, function(event)
  local player = game.get_player(event.player_index)
  give_starter_items(player)
end)

local forbidden_recipes = {
    "boiler",
    "steam-engine",
    "burner-mining-drill",
    "electric-mining-drill",
    "steel-plate",
    "iron-plate",
    "copper-plate"
}

local function apply_restrictions(force)
    for _, name in pairs(forbidden_recipes) do
        if force.recipes[name] then
            force.recipes[name].enabled = false
        end
    end
end

script.on_event(defines.events.on_player_created, function(event)
    local player = game.get_player(event.player_index)
    
    if player.force then
        apply_restrictions(player.force)
    end
end)

-- 3. Safety: Re-lock if a technology finishes that might unlock them
script.on_event(defines.events.on_research_finished, function(event)
    apply_restrictions(event.research.force)
end)

commands.add_command("generate_caves", "no help here", generate_caves)
commands.add_command("to_caves", "no help here", to_caves)
commands.add_command("to_nauvis", "no help here", to_nauvis)
