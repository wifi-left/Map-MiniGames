##
## 幽匿潜行：比较其他参与者是否严格优于当前参与者（执行者为其他参与者）
##
# 当前参与者已逃离：其他逃离者按逃离顺序更小者更优
execute if entity @a[team=sculk,tag=sculk.rank.cur,tag=sculk.escaped] if entity @s[tag=sculk.escaped] if score @s sculk.order < sculk.order.cur board run scoreboard players add sculk.rank.better board 1
# 当前参与者未逃离：任何已逃离者都更优
execute if entity @a[team=sculk,tag=sculk.rank.cur,tag=!sculk.escaped] if entity @s[tag=sculk.escaped] run scoreboard players add sculk.rank.better board 1
# 双方均未逃离：宝石更多者更优
execute if entity @a[team=sculk,tag=sculk.rank.cur,tag=!sculk.escaped] if entity @s[tag=!sculk.escaped] if score @s sculk.gems > sculk.gems.cur board run scoreboard players add sculk.rank.better board 1
