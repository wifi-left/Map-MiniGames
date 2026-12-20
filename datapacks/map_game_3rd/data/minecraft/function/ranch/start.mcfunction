##
## 兽圈争霸：开始初始化（先加载场地，再进入重置流程）
##
scoreboard players set ranch.state state 1
# 记录当前等候区的上场玩家，再让所有本游戏队伍成员进入旁观准备
tag @a[team=ranch,gamemode=adventure] add ranch.play
execute in minecraft:overworld run gamemode spectator @a[team=ranch]
execute as @a[team=ranch] run function player:clear_effect_and_item

title @a[team=ranch] title {"text":"游戏准备中...","color":"green"}
title @a[team=ranch] subtitle {"text":"请坐和放宽...","color":"yellow"}
function minecraft:ranch/try_reset
