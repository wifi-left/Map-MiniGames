##
## 抢尾巴：查看当前状态与关键计数
##
tellraw @s ["§6[抢尾巴调试] §7state=",{"score":{"name":"tail_tag.state","objective":"state"}}," §7time=",{"score":{"name":"tail_tag.time","objective":"board"}},"s §7phase=",{"score":{"name":"tail_tag.phase","objective":"board"}},"s §7limit=",{"score":{"name":"tail_tag.limit","objective":"board"}},"s §7players=",{"score":{"name":"tail_tag.pcount","objective":"board"}}]
tellraw @s ["§6[抢尾巴调试] §7持有时间=",{"score":{"name":"@s","objective":"number"}},"s §7颜色=",{"score":{"name":"@s","objective":"state"}}," §7保护剩余刻=",{"score":{"name":"@s","objective":"board"}}]
execute if entity @s[tag=tail_tag.has] run tellraw @s ["§6[抢尾巴调试] §7持有尾巴：§a是"]
execute if entity @s[tag=tail_tag.has] run return 0
tellraw @s ["§6[抢尾巴调试] §7持有尾巴：§c否"]
