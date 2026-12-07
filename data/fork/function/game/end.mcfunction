# game exit

execute as @a[tag=fork_player] run clear @s
execute as @a run attribute @s max_health base reset
execute as @a run attribute @s safe_fall_distance base reset
team empty fork_red
team empty fork_blue
scoreboard players set #state fork_gamestate 0