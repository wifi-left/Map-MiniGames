##
## 节日游戏：清理本游戏队伍玩家的物品、效果、标签与计分
## 注意：只作用于 team=festival 的玩家，避免影响已移至派对下一局（play.total）的玩家
##
clear @a[team=festival]
effect clear @a[team=festival]
scoreboard players reset @a[team=festival] number
tag @a[team=festival] remove festival.elim
tag @a[team=festival] remove festival.win
tag @a[team=festival] remove festival.tobecalc
team modify festival friendlyFire false
team modify festival collisionRule never
