##
## 宝石大劫案：每 tick 检查赃物追踪 marker；持有者离场/掉线则归还赃物
##
execute in minecraft:overworld as @e[type=marker,tag=gemheist.stolen.track] at @s run function minecraft:gemheist/gem/track_check
