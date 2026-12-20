##
## 蓝图筑造：结算展示阶段加入（自动旁观到本场结束）
##
gamemode spectator @s
execute in minecraft:overworld run tp @s -627.5 -30 344.5 0 45
title @s title {"text":"蓝图筑造","color":"gold","bold":true}
title @s subtitle {"text":"本场结算中 · 自动旁观","color":"yellow"}
tellraw @s ["§e蓝图筑造本场正在结算，你将以旁观者身份等待结束，随后可参加下一场。"]
