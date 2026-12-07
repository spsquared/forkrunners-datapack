# rename bed using math and dummy players, offset 20 to fix rounding
scoreboard players set #cooldown_bed_name fork_data -20
scoreboard players operation #cooldown_bed_name fork_data += @s fork_bed_cooldown
scoreboard players operation #cooldown_bed_name fork_data /= #-20 fork_data
# countdown set in the bed place event
execute as @a[tag=fork_player] unless score @s fork_bed_cooldown matches 0.. run scoreboard players add @s fork_bed_cooldown 1
# reusing the inventory search spaghetti
data modify storage fork:data keep_checks set value {fn:"fork:items/update_bed_slot"}
execute if score @s fork_bed_cooldown matches 0.. run function fork:items/checks/keep_walk_start
function fork:items/checks/keep_one_and_modify {item:"#minecraft:beds",cb:"function fork:items/give_bed",modifier:"fork:name_cooldown_bed"}
