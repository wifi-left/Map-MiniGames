##
## 工坊大师：向在线玩家输出自己所在队伍的 Bingo 名次与成绩（玩家执行）
##
execute unless entity @s[team=workshop] run return 0
scoreboard players set workshop.find.idx board -1
scoreboard players operation workshop.find.idx board = @s workshop.idx
scoreboard players set workshop.find.ok board 0
execute in minecraft:overworld as @e[tag=workshop.archive,tag=!workshop.pending] if score @s workshop.idx = workshop.find.idx board run scoreboard players set workshop.find.ok board 1
execute if score workshop.find.ok board matches 0 run return run tellraw @s ["§7你尚未上场，正在等待下一波。"]
tag @s add workshop.selftag
scoreboard players set @s workshop.rank 0
scoreboard players set workshop.bingo.lasttime board 0
scoreboard players set workshop.bingo.linked board 0
execute in minecraft:overworld as @e[tag=workshop.archive,tag=!workshop.pending] if score @s workshop.idx = workshop.find.idx board run function workshop/rank/bingo_copy
tag @s remove workshop.selftag
execute unless score @s workshop.rank matches 1.. run return run tellraw @s ["§7暂无成绩。"]

# 首次连线用时（@s workshop.time 已由 bingo_copy 同步）
scoreboard players operation workshop.disp.s10 board = @s workshop.time
scoreboard players set workshop.tmp.2 temp 2
scoreboard players operation workshop.disp.s10 board /= workshop.tmp.2 temp
scoreboard players set workshop.tmp.10 temp 10
scoreboard players operation workshop.disp.sec board = workshop.disp.s10 board
scoreboard players operation workshop.disp.sec board /= workshop.tmp.10 temp
scoreboard players operation workshop.disp.tenth board = workshop.disp.s10 board
scoreboard players operation workshop.disp.tenth board %= workshop.tmp.10 temp
execute store result storage workshop:tmp bself.s1 int 1 run scoreboard players get workshop.disp.sec board
execute store result storage workshop:tmp bself.t1 int 1 run scoreboard players get workshop.disp.tenth board

# 最后一格用时（board workshop.bingo.lasttime）
scoreboard players operation workshop.disp.s10 board = workshop.bingo.lasttime board
scoreboard players set workshop.tmp.2 temp 2
scoreboard players operation workshop.disp.s10 board /= workshop.tmp.2 temp
scoreboard players operation workshop.disp.sec board = workshop.disp.s10 board
scoreboard players operation workshop.disp.sec board /= workshop.tmp.10 temp
scoreboard players operation workshop.disp.tenth board = workshop.disp.s10 board
scoreboard players operation workshop.disp.tenth board %= workshop.tmp.10 temp
execute store result storage workshop:tmp bself.s2 int 1 run scoreboard players get workshop.disp.sec board
execute store result storage workshop:tmp bself.t2 int 1 run scoreboard players get workshop.disp.tenth board

execute if score workshop.bingo.linked board matches 1 run function workshop/rank/self_bingo_linked with storage workshop:tmp bself
execute if score workshop.bingo.linked board matches 0 run function workshop/rank/self_bingo_unlinked with storage workshop:tmp bself
