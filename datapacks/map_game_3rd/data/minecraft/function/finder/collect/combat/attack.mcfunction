##
## 采蜜大作战：tick 中结算玩家互击（执行者为攻击者）
## 命中目标 = 4.5 格内最近的受害者（非攻击者）；固定 2 点 force_damage 在 apply 中结算
##
execute at @s run tag @a[team=finder,tag=finder.hit.vic,tag=!finder.hit.atk,distance=..4.5,sort=nearest,limit=1] add finder.hit.choose
execute if entity @a[team=finder,tag=finder.hit.choose] run function minecraft:finder/collect/combat/apply
tag @a[team=finder,tag=finder.hit.choose] remove finder.hit.choose
