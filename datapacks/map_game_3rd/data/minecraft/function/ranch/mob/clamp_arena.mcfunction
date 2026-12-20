##
## 兽圈争霸：阶段二越界怪物拉回对应队伍释放点（执行者=怪物，直接硬编码坐标）
##
execute if entity @s[team=ranch.red] in minecraft:overworld run tp @s -516 -62 555
execute if entity @s[team=ranch.blue] in minecraft:overworld run tp @s -546 -62 555
execute unless entity @s[team=ranch.red] unless entity @s[team=ranch.blue] in minecraft:overworld run tp @s -530 -62 555
