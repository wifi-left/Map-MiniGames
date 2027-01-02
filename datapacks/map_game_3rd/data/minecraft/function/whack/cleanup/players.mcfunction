##
## 打地鼠：清理 whack 队伍成员的本游戏物品、效果、标签与计分（已移至派对队伍的玩家不在此处理）
##
clear @a[team=whack]
effect clear @a[team=whack]
scoreboard players reset @a[team=whack] number
tag @a[team=whack] remove whack.clicker
tag @a[team=whack] remove whack.tobecalc
tag @a[team=whack] remove whack.win
