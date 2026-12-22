##
## 掉落：查看当前状态与关键计数
##
tellraw @s ["§6[掉落调试] §7state=",{"score":{"name":"platform_drop.state","objective":"state"}}," §7time=",{"score":{"name":"platform_drop.time","objective":"board"}},"s §7phase=",{"score":{"name":"platform_drop.phase","objective":"board"}},"s §7limit=",{"score":{"name":"platform_drop.limit","objective":"board"}},"s §7converted=",{"score":{"name":"platform_drop.converted","objective":"board"}},"/441 §7players=",{"score":{"name":"platform_drop.pcount","objective":"board"}}]
tellraw @s ["§6[掉落调试] §7你的得分=",{"score":{"name":"@s","objective":"platform_drop.score"}}," §7名次=",{"score":{"name":"@s","objective":"platform_drop.rank"}}," §7颜色=",{"score":{"name":"@s","objective":"platform_drop.color"}}," §7出生点=",{"score":{"name":"@s","objective":"platform_drop.spawn"}}]
