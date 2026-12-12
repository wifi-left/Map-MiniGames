
scoreboard players set jumpice.state state 100
schedule function minecraft:jumpice/over/tp 5s replace

tellraw @a ["§a§l[MESSAGE]§r ",{bold:true,color:"aqua",text:"踩踩冰大作战"},"§c游戏结束。"]
tellraw @a[team=jumpice] ["\u00a7e你将在 \u00a7c5s \u00a7e后传送。"]
execute as @a[team=jumpice,gamemode=adventure] run gamemode spectator @s
schedule clear minecraft:jumpice/try_reset
team modify jumpice friendlyFire false