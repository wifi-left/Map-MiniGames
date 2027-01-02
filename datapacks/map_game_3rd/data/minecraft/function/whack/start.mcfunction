##
## 打地鼠：新开一场（加载场地区块，等待区块就绪后初始化）
##
scoreboard players set whack.state state 1
# 本游戏临时计分项（仅在开局创建、结束时删除；玩家名 holder 存炸弹冷却剩余刻）
scoreboard objectives add whack.cd dummy "打地鼠|炸弹冷却刻"
# 先标记队伍成员：非参与者 whack.cd=-1，本场参与者（冒险模式玩家）whack.cd=0，再统一转旁观等待场地加载
scoreboard players set @a[team=whack] whack.cd -1
scoreboard players set @a[team=whack,gamemode=adventure] whack.cd 0
title @a[team=whack] title {"bold":true,"color":"aqua","text":"打地鼠"}
title @a[team=whack] subtitle {"color":"yellow","text":"场地加载中……"}
execute in minecraft:overworld run gamemode spectator @a[team=whack]
execute in minecraft:overworld run tp @a[team=whack] -452 -61 191 0 0
execute as @a[team=whack] run function player:clear_effect_and_item
execute in minecraft:overworld run forceload add -471 185 -433 223
function minecraft:whack/try_reset
