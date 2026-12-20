##
## 蓝图筑造：玩家中途离场/返回大厅（由 player:cleartags 调用）
## 已上场的成绩已同步到档案 marker；若在当前波次/下一波准备中则同时清空其建造台
##
execute unless score blueprint.state state matches 1..99 run return 0
execute unless entity @s[tag=blueprint.session] run return 0

# 当前在波次/下一波中：归档成绩并清空建造台
execute if entity @s[tag=blueprint.wave] run function blueprint/leave/wave_player

# 从等待队列移除（不占后续波次名额）
tag @s remove blueprint.queued
scoreboard players reset @s blueprint.q

tag @s remove blueprint.session
