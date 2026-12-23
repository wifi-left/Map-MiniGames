# pve 僵尸模式魔法棒入口（替代旧版 gun/guns 实现）
# 保留旧版：经验等级能量消耗（hp）、冷却门控（调用方 cooldowntime）、物品外观与商店不变
execute as @s[team=play.zombie] run function zombieever/guntest
execute as @s[team=play.zombie,tag=success] run function zombieever/wand/use
execute unless entity @s[tag=success] run title @s actionbar ["\u00a7c没有足够的能量值"]
execute unless entity @s[tag=success] run playsound block.chest.locked player @s ~ ~ ~ 2 2 1
tag @s remove success
return 1
