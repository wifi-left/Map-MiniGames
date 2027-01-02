scoreboard players set colorstorm.state state 100
schedule function minecraft:colorstorm/over/tp 5s replace

tellraw @a[team=colorstorm] ["§a§l[MESSAGE]§r ",{bold:true,color:"aqua",text:"色彩风暴"},"§c游戏结束。"]
tellraw @a[team=colorstorm] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
execute as @a[team=colorstorm,gamemode=adventure] run gamemode spectator @s
scoreboard players reset @a[team=colorstorm] number

execute in minecraft:overworld run kill @e[type=snowball,tag=colorstorm.snow]
execute in minecraft:overworld run kill @e[tag=colorstorm.shadow]
schedule clear minecraft:colorstorm/try_reset
