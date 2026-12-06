##
## 密室杀手：结算 —— 单个阵亡杀手（@s = 阵亡杀手）
##
execute if score @s killer.by matches 1.. store result storage minecraft:killerever_over by int 1 run scoreboard players get @s killer.by
execute if score @s killer.by matches 1.. run function minecraft:killerever/over/summary_line with storage minecraft:killerever_over
execute unless score @s killer.by matches 1.. run tellraw @a ["    §c",{"selector":"@s"}," §7死于意外\n"]
