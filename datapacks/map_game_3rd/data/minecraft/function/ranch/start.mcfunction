##
## 兽圈争霸：开始初始化（先加载场地，再进入重置流程）
##
scoreboard players set ranch.state state 1
# 记录当前等候区的上场玩家：保持其冒险模式，重置流程按 team=ranch,gamemode=adventure 识别并分队
execute as @a[team=ranch,gamemode=adventure] run function player:clear_effect_and_item
execute as @a[team=ranch,gamemode=adventure] run gamemode spectator @s

title @a[team=ranch] title {"text":"游戏准备中...","color":"green"}
title @a[team=ranch] subtitle {"text":"请坐和放宽...","color":"yellow"}
function minecraft:ranch/try_reset
