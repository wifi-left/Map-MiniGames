##
## 工坊大师：点亮本队指定格并结算连线/用时/镜像/展示/反馈（玩家执行）
## 入参：workshop.bingo.gidx（队伍 marker 的 idx）、workshop.bingo.found.i（0..24）、bfound（订单数据）
##
# 防重复：若该格已点亮则不重复计数
execute store result storage workshop:tmp bidx.i int 1 run scoreboard players get workshop.bingo.found.i board
scoreboard players set workshop.bingo.cellstate board 0
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.bingo.gidx board run function workshop/bingo/read_cell with storage workshop:tmp bidx
execute if score workshop.bingo.cellstate board matches 1 run return run tellraw @s ["§e[工坊大师] 该格已经点亮过了，未重复计入。"]

execute store result score workshop.bingo.addscore board run data get storage workshop:tmp bfound.score
execute store result storage workshop:tmp bidx.i int 1 run scoreboard players get workshop.bingo.found.i board
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.bingo.gidx board run function workshop/bingo/write_cell with storage workshop:tmp bidx
execute in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.bingo.gidx board run function workshop/bingo/after_cell

# 镜像后点击者身上的 done 即为队伍最新完成格数
scoreboard players operation workshop.bingo.disp.done board = @s workshop.done
function workshop/display/refresh_self

# 计算行列号并给全队发送反馈
scoreboard players set workshop.tmp.5 temp 5
scoreboard players operation workshop.bingo.r board = workshop.bingo.found.i board
scoreboard players operation workshop.bingo.r board /= workshop.tmp.5 temp
scoreboard players add workshop.bingo.r board 1
scoreboard players operation workshop.bingo.c board = workshop.bingo.found.i board
scoreboard players operation workshop.bingo.c board %= workshop.tmp.5 temp
scoreboard players add workshop.bingo.c board 1
execute store result storage workshop:tmp bfb.r int 1 run scoreboard players get workshop.bingo.r board
execute store result storage workshop:tmp bfb.c int 1 run scoreboard players get workshop.bingo.c board
data modify storage workshop:tmp bfb.name set from storage workshop:tmp bfound.name
execute store result storage workshop:tmp bfb.done int 1 run scoreboard players get workshop.bingo.disp.done board

execute as @a[tag=workshop.session] if score @s workshop.idx = workshop.bingo.gidx board run function workshop/bingo/fb_player
