##
## 抢尾巴：调试清除玩家尾巴与保护状态（执行者为玩家）
##
tag @s remove tail_tag.has
tag @s remove tail_tag.prot
scoreboard players set @s board 0
tellraw @s ["§a[抢尾巴调试] 已清除尾巴与保护状态。"]
