##
## 幽匿潜行：计算所有参与者的完整竞争名次（1,2,2,4）
## 规则：逃离者按逃离顺序排在未逃离者前；未逃离者按携带宝石数降序，同分并列。
##
tag @a[tag=sculk.play] remove sculk.rank.cur
execute as @a[tag=sculk.play] run function minecraft:sculk/rank/one
