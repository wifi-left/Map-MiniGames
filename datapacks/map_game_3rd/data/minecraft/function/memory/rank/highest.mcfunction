##
## 记忆配对：在尚未结算的候选者（memory.tobecalc）中找出当前最高分并打上 memory.win
## 参考 fishing/calc/highest：同分并列者都会获得 memory.win
##
scoreboard players set memory.rank.max board 0
execute as @a[tag=memory.tobecalc] run function minecraft:memory/rank/calc_max
tag @a remove memory.win
execute as @a[tag=memory.tobecalc] run function minecraft:memory/rank/is_me
