# game start
tellraw @a ["----- ",{"atlas":"items","sprite":"item/trident"},{"bold":true,"color":"aqua","shadow_color":-11184641,"text":" FORK RUNNERS "},{"atlas":"items","sprite":"item/trident"},{"color":"aqua","text":" is starting!"}," -----"]
scoreboard players reset #missing_stands
execute unless entity @e[type=armor_stand,tag=fork_red] run scoreboard players set #missing_stands fork_data 1
execute unless entity @e[type=armor_stand,tag=fork_blue] run scoreboard players set #missing_stands fork_data 1
execute if score #missing_stands fork_data matches 1 run tellraw @a {"color":"red","text":"Failed to start: missing team joining stands. Run function admin to get started"}
execute if score #missing_stands fork_data matches 1 run return fail
tellraw @a [{"color":"green","text":"Walk up to an armor stand to join a team! Once ready, click the "},{"color":"gold","text":"[READY]"},{"color":"green","text":" button to enter the game."}]

# setup players
clear @a[gamemode=!creative,gamemode=!spectator]
gamemode adventure @a[gamemode=!creative,gamemode=!spectator]
team empty fork_red
team empty fork_blue

# reset scoreboards and go to lobby
scoreboard players set #state fork_gamestate 0
scoreboard players reset @a fork_ready
