##
## 幽匿潜行：物资箱冷却检测（每秒）
## 玩家打开箱子后 LootTable 被原版清空，标记开始 15 秒冷却；冷却结束后清空箱子并重设 LootTable。
##
execute as @e[tag=sculk.chest.point,tag=sculk.chest.cooling] run scoreboard players remove @s board 1
execute as @e[tag=sculk.chest.point,tag=sculk.chest.cooling,scores={board=..0}] at @s run function minecraft:sculk/chest/refresh_here

execute as @e[tag=sculk.chest.point] at @s unless data block ~ ~ ~ LootTable unless entity @s[tag=sculk.chest.cooling] run scoreboard players operation @s board = sculk.cfg.chest_cd board
execute as @e[tag=sculk.chest.point] at @s unless data block ~ ~ ~ LootTable unless entity @s[tag=sculk.chest.cooling] run tag @s add sculk.chest.cooling
