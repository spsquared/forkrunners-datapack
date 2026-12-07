advancement revoke @s only fork:placed_bed
tellraw @s {"color":"gray","text":"Your bed is now on cooldown for 15s","italic":true}

# set cooldown (actually scuffed lol)
scoreboard players set @s fork_bed_cooldown -300
execute if items entity @s weapon.mainhand #minecraft:beds[custom_data~{fork:true}] run item replace entity @s weapon.mainhand with minecraft:gray_bed[lore=[{color:"gray",text:"Your bed is on cooldown",italic:false}],custom_data={fork:true}]
execute if items entity @s weapon.offhand #minecraft:beds[custom_data~{fork:true}] run item replace entity @s weapon.offhand with minecraft:gray_bed[lore=[{color:"gray",text:"Your bed is on cooldown",italic:false}],custom_data={fork:true}]