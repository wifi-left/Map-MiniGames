##
## 采蜜大作战：查看当前状态与关键计数
##
tellraw @s ["§6[收集类游戏调试] §7mode=",{"score":{"name":"finder.mode","objective":"board"}}," §7state=",{"score":{"name":"finder.state","objective":"state"}}," §7time=",{"score":{"name":"finder.time","objective":"tick"}},"s §7limit=",{"score":{"name":"finder.limit","objective":"board"}},"s §7players=",{"score":{"name":"finder.pcount","objective":"board"}}]
tellraw @s ["§6[收集类游戏调试] §7你的得分=",{"score":{"name":"@s","objective":"finder.score"}}," §7名次=",{"score":{"name":"@s","objective":"finder.rank"}}," §7复活=",{"score":{"name":"@s","objective":"finder.respawn"}}]
tellraw @s ["§6[收集类游戏调试] §7节点列表：/data get storage finder:collect nodes"]
