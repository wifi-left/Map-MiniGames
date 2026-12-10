scoreboard players set gameleft.player temp 0
execute as @a[team=jumpice,gamemode=adventure] run scoreboard players add gameleft.player temp 1
execute if score gameleft.player temp matches ..1 run function minecraft:jumpice/over/over