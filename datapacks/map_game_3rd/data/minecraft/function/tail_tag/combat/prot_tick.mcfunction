##
## 抢尾巴：保护期每 tick 递减（执行者为处于保护期的玩家）
##
scoreboard players remove @s board 1
execute if score @s board matches ..0 run function minecraft:tail_tag/combat/prot_end
