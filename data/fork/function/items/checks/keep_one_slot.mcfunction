# delete $(item) at $(slot) if a stack was already kept, otherwise keep it
$execute if score #keep_found fork_data matches 1 if items entity @s $(slot) $(item)[custom_data~{fork:true}] run item replace entity @s $(slot) with air
$execute if items entity @s $(slot) $(item)[custom_data~{fork:true}] run scoreboard players set #keep_found fork_data 1
