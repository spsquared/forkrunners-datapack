# delete wool if a previous run found a stack, otherwise refill the stack
$execute if score #wool_found fork_data matches 1 if items entity @s $(t).$(i) #minecraft:wool[custom_data~{fork:true}] run item replace entity @s $(t).$(i) with air
$execute if items entity @s $(t).$(i) #minecraft:wool[custom_data~{fork:true}] run scoreboard players set #wool_found fork_data 1
$item modify entity @s $(t).$(i) fork:refill_wool
tellraw @a [{storage:"fork:data",nbt:"wool_slot"},"buh"]
# recursion go brrr
scoreboard players add #wool_slot fork_data 1
execute store result storage fork:data wool_slot.i int 1 run scoreboard players get #wool_slot fork_data
execute if score #wool_slot fork_data <= #wool_max_slot fork_data run function fork:items/wool_slot with storage fork:data wool_slot
