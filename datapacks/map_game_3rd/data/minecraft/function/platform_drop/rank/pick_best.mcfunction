##
## 掉落：挑选当前未展示玩家中名次最小者（执行者为候选玩家）
##
scoreboard players operation platform_drop.disp.val board = @s platform_drop.rank
execute if score platform_drop.disp.val board < platform_drop.disp.cur board run tag @a[team=platform_drop,tag=platform_drop.disp.pick] remove platform_drop.disp.pick
execute if score platform_drop.disp.val board < platform_drop.disp.cur board run tag @s add platform_drop.disp.pick
execute if score platform_drop.disp.val board < platform_drop.disp.cur board run scoreboard players operation platform_drop.disp.cur board = platform_drop.disp.val board
