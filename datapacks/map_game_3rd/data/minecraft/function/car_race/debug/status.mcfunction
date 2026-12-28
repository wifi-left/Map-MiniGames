##
## 赛车：查看当前状态与个人进度
##
tellraw @s ["§6[赛车调试] §7state=",{"score":{"name":"car.state","objective":"state"}}," §7time=",{"score":{"name":"car.time","objective":"board"}},"s §7elapsed=",{"score":{"name":"car.elapsed","objective":"board"}},"s §7laps=",{"score":{"name":"car.laps.limit","objective":"board"}}," §7limit=",{"score":{"name":"car.time.limit","objective":"board"}},"s §7prep=",{"score":{"name":"car.prep","objective":"board"}},"s §7cd=",{"score":{"name":"car.cd","objective":"board"}},"s §7finished=",{"score":{"name":"car.finish.count","objective":"board"}},"（持久计数）"," §7active=",{"score":{"name":"car.active","objective":"board"}}," §7players=",{"score":{"name":"car.pcount","objective":"board"}}]
tellraw @s ["§6[赛车调试] §7你的进度：圈数=",{"score":{"name":"@s","objective":"number"}}," §7检查点=",{"score":{"name":"@s","objective":"car.cp"}}," §7名次=",{"score":{"name":"@s","objective":"car.rank"}}," §7速度=",{"score":{"name":"@s","objective":"car.speed"}}," §7完赛顺序=",{"score":{"name":"@s","objective":"car.finish"}}]
tellraw @s ["§6[赛车调试] §7实体：道具点=",{"selector":"@e[type=item_display,tag=car.point]"}]
tellraw @s ["§6[赛车调试] §7陷阱=",{"selector":"@e[type=item_display,tag=car.trap]"}," §7追踪弹=",{"selector":"@e[type=item_display,tag=car.bullet]"}," §7赛车=",{"selector":"@e[tag=car.vehicle]"}]
