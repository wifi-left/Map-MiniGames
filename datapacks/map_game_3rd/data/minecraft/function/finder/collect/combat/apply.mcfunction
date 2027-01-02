##
## 采蜜大作战：对命中目标施加固定 2 点伤害（执行者为攻击者）
##
execute as @a[team=finder,tag=finder.hit.choose,limit=1] at @s run function minecraft:finder/collect/combat/apply_one
