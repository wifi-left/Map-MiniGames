
##
## 方块扫雷：切换插旗（执行者为格子 marker，位置=格子中心）
##
execute unless entity @s[tag=sweeper.cell] run return 0
execute if entity @s[tag=sweeper.rev] run return run tellraw @a[team=sweeper,tag=sweeper.current] ["\u00a7c该格已经揭开，不能插旗。"]
execute unless entity @s[tag=sweeper.flag] run return run function minecraft:sweeper/op/flag_place

# 已插旗 → 取消旗
setblock ~ ~ ~ pale_oak_log
tag @s remove sweeper.flag
playsound block.wood.place block @a ~ ~ ~ 0.5 1.2
