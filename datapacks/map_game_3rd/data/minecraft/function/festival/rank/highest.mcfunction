##
## 节日游戏：在尚未结算的候选者（festival.tobecalc）中找出当前最高分并打上 festival.win
## 同分并列者都会获得 festival.win
##
scoreboard players set festival.rank.max board 0
execute as @a[team=festival,tag=festival.tobecalc] run function minecraft:festival/rank/calc_max
tag @a[team=festival] remove festival.win
execute as @a[team=festival,tag=festival.tobecalc] run function minecraft:festival/rank/is_me
