##
## 蓝图筑造：完成当前样板（执行者为波次玩家；由 tick/check 或调试入口调用）
##
execute unless score blueprint.state state matches 3 run return 0
execute unless entity @s[team=blueprint,scores={blueprint.slot=0..15}] run return 0
execute unless score @s blueprint.slot matches 0..15 run return 0
execute unless score @s blueprint.sample matches 1.. run return 0
execute unless score @s blueprint.idx matches 1.. run return 0

# 确认档案仍处于在场状态（避免掉线重连后空参考区误判）
scoreboard players set blueprint.complete.ok board 0
execute if score @s blueprint.idx matches 1.. run function blueprint/tick/active_check
execute if score blueprint.complete.ok board matches 0 run return 0

scoreboard players add @s blueprint.done 1
scoreboard players operation @s blueprint.time = blueprint.elapsed board
function blueprint/archive/sync_self

# 成功反馈
playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
title @s title {"text":"完成！","color":"green","bold":true}
title @s subtitle [{"text":"已完成 ","color":"gray"},{"score":{"name":"@s","objective":"blueprint.done"},"color":"yellow"},{"text":" 张 · 自动换下一张","color":"gray"}]

# 先同时清空建筑区与参考区，再随机加载下一张样板
function blueprint/station/load_sample
