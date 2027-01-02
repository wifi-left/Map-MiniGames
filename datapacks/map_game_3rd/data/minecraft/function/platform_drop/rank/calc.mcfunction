##
## 掉落：计算所有参与者的竞争名次（1,2,2,4），得分高者靠前，同分并列
##
tag @a[team=platform_drop,scores={platform_drop.color=1..16}] remove platform_drop.rank.cur
execute as @a[team=platform_drop,scores={platform_drop.color=1..16}] run function minecraft:platform_drop/rank/one
