##
## 取出还没排名的玩家中的最高分，同分者全部记为对应的名次（i = 1 ~ 5）
## 本函数是宏函数：i 为名次序号，obj 为参与排名的计分项（score 或 merchant.coin）
##

# -1000000 是"比任何可能分数都低"的初始值（派对分数只会累加，不会出现负分）
scoreboard players set total.rank.max board -1000000
$execute as @a[tag=total.rank.pool] run scoreboard players operation total.rank.max board > @s $(obj)
tag @a remove total.rank.found
$execute as @a[tag=total.rank.pool] run function small_games/total/rank/find {obj:"$(obj)"}
$tag @a[tag=total.rank.found] add total.rank.$(i)
tag @a[tag=total.rank.found] remove total.rank.pool
tag @a[tag=total.rank.found] remove total.rank.found
