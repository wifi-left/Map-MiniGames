##
## 抢尾巴：新开一场（加载场地区块，等待区块就绪后初始化）
##
scoreboard players set tail_tag.state state 1
# 先记录本场参与者（冒险模式玩家），再统一转旁观等待场地加载
tag @a[team=tail_tag,gamemode=adventure] add tail_tag.play
title @a[team=tail_tag] title {"bold":true,"color":"aqua","text":"抢尾巴"}
title @a[team=tail_tag] subtitle {"color":"yellow","text":"场地加载中……"}
execute in minecraft:overworld run gamemode spectator @a[team=tail_tag]
execute in minecraft:overworld run tp @a[team=tail_tag] 27 28 -314 0 90
execute as @a[team=tail_tag] run function player:clear_effect_and_item
execute in minecraft:overworld run forceload add 1 -340 53 -288
function minecraft:tail_tag/try_reset
