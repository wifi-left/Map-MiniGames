##
## 抢尾巴：保护期结束（执行者为保护期结束的玩家）
##
tag @s remove tail_tag.prot
scoreboard players set @s board 0
title @s actionbar {"color":"yellow","text":"保护结束，可以再次被抢尾巴了！"}
