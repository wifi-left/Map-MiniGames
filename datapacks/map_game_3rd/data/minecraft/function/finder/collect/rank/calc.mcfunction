##
## 采蜜大作战：计算所有参与者的竞争名次（1,2,2,4），得分高者靠前，同分并列
##
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.rank.cur
execute as @a[team=finder,scores={finder.score=-2147483648..}] run function minecraft:finder/collect/rank/one
