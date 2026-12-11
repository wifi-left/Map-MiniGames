##
## 碑谷：飞行背包耐久归零，自动销毁并提示
##
item replace entity @s armor.chest with air
title @s actionbar ["§c飞行背包耐久耗尽，已损坏！"]
tellraw @s ["§c你的 §b飞行背包 §c耐久耗尽，已损坏。"]
playsound entity.item.break player @s ~ ~ ~ 1 0.8 1
