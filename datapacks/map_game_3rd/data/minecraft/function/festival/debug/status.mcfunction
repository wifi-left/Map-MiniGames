##
## 节日游戏：查看当前状态/配置/运行时数据与自己的分数
##
tellraw @s ["§6[节日游戏调试] §7state=",{"score":{"name":"festival.state","objective":"state"}}," §7mode=",{"score":{"name":"festival.mode","objective":"board"}}," §7time.setting=",{"score":{"name":"festival.time.setting","objective":"board"}}," §7limit=",{"score":{"name":"festival.limit","objective":"board"}},"s"]
tellraw @s ["§6[节日游戏调试] §7time=",{"score":{"name":"festival.time","objective":"board"}},"s §7elapsed=",{"score":{"name":"festival.elapsed","objective":"board"}},"s §7phase=",{"score":{"name":"festival.phase","objective":"board"}},"s §7pcount=",{"score":{"name":"festival.pcount","objective":"board"}}," §7alive=",{"score":{"name":"festival.alive","objective":"board"}}]
tellraw @s ["§6[节日游戏调试] §7场上红包=",{"score":{"name":"festival.drop.count","objective":"board"}},"/32 §7你：分数=",{"score":{"name":"@s","objective":"number"}}]
execute if entity @s run function minecraft:festival/debug/show_hp


