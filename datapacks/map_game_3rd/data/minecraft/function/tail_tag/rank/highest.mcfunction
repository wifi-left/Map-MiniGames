##
## 抢尾巴：在尚未结算的候选者（tail_tag.tobecalc）中找出当前最高持有时间并打上 tail_tag.win
## 参考 fishing/calc/highest：同分并列者都会获得 tail_tag.win
##
scoreboard players set tail_tag.max board 0
execute as @a[team=tail_tag,tag=tail_tag.tobecalc] run function minecraft:tail_tag/rank/calc_max
tag @a[team=tail_tag] remove tail_tag.win
execute as @a[team=tail_tag,tag=tail_tag.tobecalc] run function minecraft:tail_tag/rank/is_me
