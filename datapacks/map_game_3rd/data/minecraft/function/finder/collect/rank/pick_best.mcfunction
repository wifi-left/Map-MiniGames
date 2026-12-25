##
## 采蜜大作战：挑选当前未展示玩家中名次最小者（执行者为候选玩家）
##
scoreboard players operation finder.disp.val board = @s finder.rank
execute if score finder.disp.val board < finder.disp.cur board run tag @a[tag=finder.disp.pick] remove finder.disp.pick
execute if score finder.disp.val board < finder.disp.cur board run tag @s add finder.disp.pick
execute if score finder.disp.val board < finder.disp.cur board run scoreboard players operation finder.disp.cur board = finder.disp.val board
