##
## 工坊大师：逐组装箱循环（workshop.group.g 当前组号 0..K-1）
##
execute if score workshop.group.g board >= workshop.group.k board run return 0

scoreboard players operation workshop.group.curcap board = workshop.group.base board
execute if score workshop.group.g board < workshop.group.rem board run scoreboard players add workshop.group.curcap board 1

tag @a remove workshop.gcur
function workshop/group/fill_group
tag @a remove workshop.gcur

scoreboard players add workshop.group.g board 1
return run function workshop/group/form_loop
