##
## 工坊大师：玩家中途离场/返回大厅（由 player:cleartags 调用）
## 已上场的成绩已同步到档案 marker；若在当前波次/下一波准备中则同时清理其工坊
##
execute unless score workshop.state state matches 1..99 run return 0
execute unless entity @s[tag=workshop.session] run return 0

# 当前在波次/下一波中：归档成绩并清空工坊
execute if entity @s[tag=workshop.wave] run function workshop/leave/wave_player

# 从等待队列移除（不占后续波次名额）
tag @s remove workshop.queued
scoreboard players reset @s workshop.q

tag @s remove workshop.session
