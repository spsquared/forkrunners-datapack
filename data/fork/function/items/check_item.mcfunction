execute as @a run tag @s remove has_item
$execute as @a[tag=fork_player] if items entity @s container.* $(item)[custom_data~{fork:true}] run tag @s add has_item
$execute as @a[tag=fork_player] if items entity @s armor.* $(item)[custom_data~{fork:true}] run tag @s add has_item
$execute as @a[tag=fork_player] if items entity @s player.crafting.* $(item)[custom_data~{fork:true}] run tag @s add has_item
$execute as @a[tag=fork_player] if items entity @s weapon.offhand $(item)[custom_data~{fork:true}] run tag @s add has_item
$execute as @a[tag=fork_player] if items entity @s player.cursor $(item)[custom_data~{fork:true}] run tag @s add has_item
$execute as @a[tag=fork_player,tag=!has_item] run $(cb)