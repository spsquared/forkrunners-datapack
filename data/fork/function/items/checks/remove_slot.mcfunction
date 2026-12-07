# delete $(item) at $(slot)
$execute if items entity @s $(slot) $(item)[custom_data~{fork:true}] run item replace entity @s $(slot) with air
