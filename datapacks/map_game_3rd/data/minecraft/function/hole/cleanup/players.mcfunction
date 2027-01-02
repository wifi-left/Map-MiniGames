##
## 洞洞墙：清理本游戏队伍玩家的物品、效果、标签与计分
## 注意：只作用于 team=hole 的玩家，避免影响已移至派对下一局（play.total）的玩家
##
clear @a[team=hole]
effect clear @a[team=hole]
scoreboard players reset @a[team=hole] number
tag @a[team=hole] remove hole.tobecalc
tag @a[team=hole] remove hole.win
tag @a[team=hole] remove hole.life1
tag @a[team=hole] remove hole.life2
tag @a[team=hole] remove hole.life3
tag @a[team=hole] remove hole.out
tag @a[team=hole] remove hole.hit1
tag @a[team=hole] remove hole.hit2
tag @a[team=hole] remove hole.hit3
team modify hole friendlyFire false
