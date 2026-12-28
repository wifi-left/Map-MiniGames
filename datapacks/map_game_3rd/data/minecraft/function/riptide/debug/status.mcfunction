##
## 激流回旋：查看当前状态与玩家进度
##
tellraw @s ["§6[激流回旋调试] §7state=",{"score":{"name":"riptide.state","objective":"state"}}," §7time=",{"score":{"name":"riptide.time","objective":"board"}},"s §7elapsed=",{"score":{"name":"riptide.elapsed","objective":"board"}},"s §7laps=",{"score":{"name":"riptide.laps","objective":"board"}}," §7prep=",{"score":{"name":"riptide.prep","objective":"board"}},"s §7adprep=",{"score":{"name":"riptide.adprep","objective":"board"}},"s §7finished=",{"score":{"name":"riptide.finish.count","objective":"board"}}," §7active=",{"score":{"name":"riptide.active","objective":"board"}}," §7players=",{"score":{"name":"riptide.pcount","objective":"board"}}]
execute if entity @s[tag=riptide.checkpoint] run tellraw @s ["§6[激流回旋调试] §7你的进度：完成圈数=",{"score":{"name":"@s","objective":"number"}}," §7检查点=",{"text":"✔ 已到达","color":"aqua"}]
execute unless entity @s[tag=riptide.checkpoint] run tellraw @s ["§6[激流回旋调试] §7你的进度：完成圈数=",{"score":{"name":"@s","objective":"number"}}," §7检查点=",{"text":"✖ 未到达","color":"gray"}]
execute if entity @s[tag=riptide.finish] run tellraw @s ["§6[激流回旋调试] §7完赛状态=",{"text":"✔ 已完赛","color":"green"}]
execute unless entity @s[tag=riptide.finish] run tellraw @s ["§6[激流回旋调试] §7完赛状态=",{"text":"✖ 未完赛","color":"gray"}]
