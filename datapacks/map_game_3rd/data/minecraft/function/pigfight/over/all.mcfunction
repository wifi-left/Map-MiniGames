
scoreboard players set pigfight.state state 100
schedule function minecraft:pigfight/over/tp 5s replace

tellraw @a ["§a§l[MESSAGE]§r ",{bold:true,color:"aqua",text:"骑兵大作战"},"§c游戏结束。"]
tellraw @a[team=pigfight] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
execute as @a[team=pigfight,gamemode=adventure] run gamemode spectator @s
schedule clear minecraft:pigfight/try_reset
team modify pigfight friendlyFire false
kill @e[tag=pigfight.pig]
