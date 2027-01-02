##
## 洞洞墙：在尚未结算的候选者（hole.tobecalc）中找出当前最高剩余生命并打上 hole.win
## 同分并列者都会获得 hole.win
##
scoreboard players set hole.rank.max board 0
execute as @a[team=hole,tag=hole.tobecalc] run function minecraft:hole/rank/calc_max
tag @a[team=hole] remove hole.win
execute as @a[team=hole,tag=hole.tobecalc] run function minecraft:hole/rank/is_me
