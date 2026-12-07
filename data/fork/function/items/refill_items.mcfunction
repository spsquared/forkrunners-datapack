# kill dropped items that shouldn't be dropped
execute as @e[type=item] if items entity @s contents *[custom_data~{fork:true}] run kill @s

# slightly fragile
function fork:items/check_item {item:"#minecraft:wool",cb:"function fork:items/give_wool"}
function fork:items/check_item {item:"minecraft:shears",cb:"function fork:items/give_shears"}
function fork:items/check_item {item:"minecraft:iron_axe",cb:"function fork:items/give_axe"}
function fork:items/check_trident

# armor that isn't armor (team uniforms)
clear @a[tag=fork_player] iron_chestplate[custom_data~{fork:true}]
execute as @a[team=fork_red] run item replace entity @s armor.chest with iron_chestplate[trim={material:"minecraft:redstone",pattern:"minecraft:bolt"},attribute_modifiers=[],unbreakable={},custom_data={fork:true}]
execute as @a[team=fork_blue] run item replace entity @s armor.chest with iron_chestplate[trim={material:"minecraft:lapis",pattern:"minecraft:flow"},attribute_modifiers=[],unbreakable={},custom_data={fork:true}]

# refill wool to max slots
execute as @a[tag=fork_player] run function fork:items/wool_start