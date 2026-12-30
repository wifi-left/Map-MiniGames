##
## 工坊大师：点亮后更新队伍档案 marker 的计数/积分/连线数/首次连线用时并镜像给队友（marker 执行）
##
scoreboard players add @s workshop.done 1
scoreboard players operation @s workshop.score += workshop.bingo.addscore board
execute store result entity @s data.lasttime int 1 run scoreboard players get workshop.elapsed board
function workshop/bingo/count_lines
execute store result entity @s data.lines int 1 run scoreboard players get workshop.bingo.lines board

scoreboard players set workshop.bingo.linked board 0
execute store result score workshop.bingo.linked board run data get entity @s data.linked
scoreboard players set workshop.bingo.firstlink board 0
execute if score workshop.bingo.lines board matches 1.. if score workshop.bingo.linked board matches 0 run scoreboard players set workshop.bingo.firstlink board 1
execute if score workshop.bingo.firstlink board matches 1 run data modify entity @s data.linked set value 1b
execute if score workshop.bingo.firstlink board matches 1 run scoreboard players operation @s workshop.time = workshop.elapsed board

function workshop/group/mirror_marker
execute if score workshop.bingo.firstlink board matches 1 run function workshop/bingo/on_first_link
