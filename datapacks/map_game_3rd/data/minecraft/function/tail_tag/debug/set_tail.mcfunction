##
## 抢尾巴：调试设置玩家持有尾巴（执行者为玩家）
##
tag @s remove tail_tag.prot
scoreboard players set @s board 0
tag @s add tail_tag.has
tellraw @s ["§a[抢尾巴调试] 已给予尾巴。"]
