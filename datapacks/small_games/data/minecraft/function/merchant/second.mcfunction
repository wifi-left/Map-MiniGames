# 中文：商贾传奇 英文：Merchant Legend
# 嵌套小游戏期间暂停商贾计时与结算
execute if score merchant.minigame state matches 1 run return 0
execute if score merchant.time board matches 1.. if score merchant.state state matches 1 run function minecraft:merchant/steps/before_start
execute if score merchant.state state matches 2 if score merchant.time board matches 1.. run function minecraft:merchant/steps/general
execute if score merchant.state state matches 4 if score merchant.time board matches 1.. run function minecraft:merchant/steps/general
execute if score merchant.state state matches 7 if score merchant.time board matches 1.. run function minecraft:merchant/steps/during_wait
# 胜负判定
function minecraft:merchant/during/testfor_over
