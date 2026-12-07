# kill dropped items that shouldn't be dropped
execute as @e[type=item] if items entity @s contents *[custom_data~{fork:true}] run kill @s

# slightly fragile
execute as @a[tag=fork_player] run function fork:items/checks/keep_one_and_modify {item:"#minecraft:wool",cb:"function fork:items/give_wool",modifier:"fork:refill_wool"}
execute as @a[tag=fork_player] run function fork:items/checks/keep_one {item:"minecraft:shears",cb:"function fork:items/give_shears"}
execute as @a[tag=fork_player] run function fork:items/checks/keep_one {item:"minecraft:iron_axe",cb:"function fork:items/give_axe"}
# thrown tridents suppress give but not removal
execute as @e[type=minecraft:trident] if items entity @s contents minecraft:trident[custom_data~{fork:true}] on origin run tag @s add has_trident
execute as @a[tag=fork_player] run function fork:items/checks/keep_one {item:"minecraft:trident",cb:"function fork:items/give_trident"}
tag @a remove has_trident

# bed thing
execute as @a[tag=fork_player] run function fork:items/update_bed

# armor that isn't armor (team uniforms)
execute as @a[tag=fork_player] run function fork:items/checks/remove_all {item:"minecraft:iron_chestplate"}
execute if score #countdown fork_gamestate matches 240.. as @a[team=fork_red] run item replace entity @s armor.chest with iron_chestplate[trim={material:"minecraft:redstone",pattern:"minecraft:bolt"},attribute_modifiers=[],unbreakable={},custom_data={fork:true}]
execute if score #countdown fork_gamestate matches 240.. as @a[team=fork_blue] run item replace entity @s armor.chest with iron_chestplate[trim={material:"minecraft:lapis",pattern:"minecraft:flow"},attribute_modifiers=[],unbreakable={},custom_data={fork:true}]