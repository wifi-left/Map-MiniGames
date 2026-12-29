##
## 打地鼠：清理全部玩家的本游戏物品、效果、标签与计分
## 注意：先清理计分（此时 play 标签仍在），再移除标签
##
clear @a[tag=whack.play]
clear @a[team=whack]
effect clear @a[tag=whack.play]
effect clear @a[team=whack]
scoreboard players reset @a[tag=whack.play] number
scoreboard players reset @a[team=whack] number
tag @a remove whack.play
tag @a remove whack.clicker
tag @a remove whack.tobecalc
tag @a remove whack.win
