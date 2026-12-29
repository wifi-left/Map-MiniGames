##
## 记忆配对：新开一场（加载场地区块，等待区块就绪后初始化）
##
scoreboard players set memory.state state 1
# 本游戏临时计分项（仅在开局创建、结束时删除；玩家名 holder 存个人选牌/冷却）
scoreboard objectives add memory.sel dummy "记忆配对|已选第一张牌"
scoreboard objectives add memory.cd dummy "记忆配对|冷却刻"
# 先记录本场参与者（冒险模式玩家），再统一转旁观等待场地加载
tag @a[team=memory,gamemode=adventure] add memory.play
title @a[team=memory] title {"bold":true,"color":"aqua","text":"记忆配对"}
title @a[team=memory] subtitle {"color":"yellow","text":"场地加载中……"}
execute in minecraft:overworld run gamemode spectator @a[team=memory]
execute in minecraft:overworld run tp @a[team=memory] -452 -61 232 0 0
execute as @a[team=memory] run function player:clear_effect_and_item
execute in minecraft:overworld run forceload add -458 232 -446 251
function minecraft:memory/try_reset
