##
## 打地鼠：在尚未结算的候选者（whack.tobecalc）中找出当前最高分并打上 whack.win
## 同分并列者都会获得 whack.win
##
scoreboard players set whack.rank.max board 0
execute as @a[tag=whack.tobecalc] run function minecraft:whack/rank/calc_max
tag @a remove whack.win
execute as @a[tag=whack.tobecalc] run function minecraft:whack/rank/is_me
