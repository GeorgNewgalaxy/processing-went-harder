for _,p in pairs(data.raw["fluid-turret"]) do
    table.insert(p.attack_parameters.fluids,{type="greek-fire", damage_modifier = 1.7})
end

for _,p in pairs(data.raw["lab"]) do
    if p.name == "lab" then
        table.insert(p.inputs, "metallurgy-science-pack")
        table.insert(p.inputs, "lemon-science-pack")
        table.insert(p.inputs, "electronics-science-pack")
        table.insert(p.inputs, "electromagnetic-science-pack")
    end
end