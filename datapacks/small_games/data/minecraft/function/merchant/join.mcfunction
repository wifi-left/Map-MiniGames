## 商贾传奇：桌游模式加入对局（由小游戏派对桌游模式对 play.total 玩家调用）
# 玩家在合集中已在 play.total 队伍，保持队伍归属
team join play.total @s
tag @s add play.total
# 清理上次残留的商贾标签与计分
tag @s remove merchant.turn.now
tag @s remove merchant.win
tag @s remove merchant.no_mini
tag @s remove merchant.pick
tag @s add merchant.player
scoreboard players reset @s order
scoreboard players reset @s merchant.coin
# 非开局流程中途加入：沿用原商贾中途加入规则
execute if score merchant.state state matches 1..99 run return run function minecraft:merchant/spec

