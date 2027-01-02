##
## 阳光守卫战：腐化能量不足提示
##
tellraw @a[team=sunward,tag=sunward.clicker] ["§c腐化能量不足，无法召唤该僵尸！"]
execute as @a[team=sunward,tag=sunward.clicker] at @s run playsound block.anvil.land player @s ~ ~ ~ 1 1 1
