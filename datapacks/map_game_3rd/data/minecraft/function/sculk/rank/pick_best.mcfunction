##
## 幽匿潜行：挑选当前未展示玩家中名次最小者（执行者为候选玩家）
##
scoreboard players operation sculk.disp.val board = @s sculk.rank
execute if score sculk.disp.val board < sculk.disp.cur board run tag @a[team=sculk,tag=sculk.disp.pick] remove sculk.disp.pick
execute if score sculk.disp.val board < sculk.disp.cur board run tag @s add sculk.disp.pick
execute if score sculk.disp.val board < sculk.disp.cur board run scoreboard players operation sculk.disp.cur board = sculk.disp.val board
