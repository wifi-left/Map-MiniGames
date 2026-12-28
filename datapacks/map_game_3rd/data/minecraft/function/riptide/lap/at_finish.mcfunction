##
## 激流回旋：在起点/终点区域内结算一圈（需本圈已到达检查点）
## 每圈移除检查点标签；达到设置圈数即完赛并立即播报，用时读共享 elapsed 不存个人分数
##
execute if entity @s[tag=riptide.finish] run return 0
execute unless entity @s[tag=riptide.checkpoint] run return 0
tag @s remove riptide.checkpoint
scoreboard players add @s number 1
execute if score @s number < riptide.laps board run return run function minecraft:riptide/lap/lap_done

# 完成全部圈数：类似 elytra 的完成先后给分（5/4/3/2/1，仅 play.total 生效）
scoreboard players set riptide.finish.tmp board 0
execute as @a[team=riptide,tag=riptide.finish] run scoreboard players add riptide.finish.tmp board 1
execute if score riptide.finish.tmp board matches 0 run function minecraft:small_games/total/win_score {score:5}
execute if score riptide.finish.tmp board matches 1 run function minecraft:small_games/total/win_score {score:4}
execute if score riptide.finish.tmp board matches 2 run function minecraft:small_games/total/win_score {score:3}
execute if score riptide.finish.tmp board matches 3 run function minecraft:small_games/total/win_score {score:2}
execute if score riptide.finish.tmp board matches 4.. run function minecraft:small_games/total/win_score {score:1}
# 超过 3 人完赛（至少 4 人）时若剩余时间超过 30 秒则缩短为 30 秒收尾
execute if score riptide.finish.tmp board matches 3.. if score riptide.time board matches 31.. run function minecraft:riptide/step/shrink_time

# 标记完赛并立即播报（用时取共享 elapsed 当前秒数）
tag @s add riptide.finish
tag @s remove riptide.in_finish
tag @s remove riptide.in_cp
gamemode spectator @s
execute in parkourworld run tp @s 641 -46 4 -90 0
clear @s
item replace entity @s armor.feet with air
title @s title {"text":"完赛！","color":"gold","bold":true}
title @s subtitle [{"text":"用时 ","color":"yellow"},{"score":{"name":"riptide.elapsed","objective":"board"},"color":"aqua"},{"text":" 秒","color":"yellow"}]
tellraw @a[team=riptide] [{"selector":"@s","color":"aqua"},{"text":" 完成了比赛！用时 ","color":"green"},{"score":{"name":"riptide.elapsed","objective":"board"},"color":"yellow"},{"text":" 秒","color":"green"}]
execute as @a[team=riptide] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.5 1
