##
## 激流回旋：使用“返回检查点”物品（consume_item 进度触发）
## 本圈已到达检查点则回检查点并保留进度；否则回起点；已计圈数不变；立即补发消耗物品
##
advancement revoke @s only minecraft:riptide/use_reset
execute unless entity @s[team=riptide] run return 0
execute unless score riptide.state state matches 4 run return 0
tag @s remove riptide.in_cp
tag @s remove riptide.in_finish
execute if entity @s[tag=riptide.checkpoint] in parkourworld run tp @s 642 -46 -221 90 0
execute unless entity @s[tag=riptide.checkpoint] in parkourworld run tp @s 641 -46 4 -90 0
execute unless entity @s[tag=riptide.checkpoint] run tag @s add riptide.in_finish
execute if entity @s[tag=riptide.checkpoint] run title @s actionbar {"text":"已返回检查点","color":"aqua","bold":true}
execute unless entity @s[tag=riptide.checkpoint] run title @s actionbar {"text":"已返回起点","color":"yellow","bold":true}
function minecraft:riptide/kit/ensure
