##
## 采蜜大作战：计算所有参与者的竞争名次（1,2,2,4），得分高者靠前，同分并列
##
tag @a[tag=finder.play] remove finder.rank.cur
execute as @a[tag=finder.play] run function minecraft:finder/collect/rank/one
