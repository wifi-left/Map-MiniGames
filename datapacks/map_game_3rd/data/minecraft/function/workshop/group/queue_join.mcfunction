##
## 工坊大师：组队模式下中途加入的玩家排队（优先补进人数未满 per_team 的排队队伍，否则自成新队）
## 必须在给加入者打 workshop.queued 之前扫描队列，避免把自己计入人数
##
scoreboard players set workshop.group.qfound board -1
scoreboard players operation workshop.group.qscan board = workshop.qhead board
function workshop/group/queue_scan

tag @s add workshop.session
tag @s add workshop.queued
tag @s remove workshop.wave
scoreboard players reset @s workshop.slot
scoreboard players reset @s workshop.idx

# 找到未满队伍：使用其组 q；未找到：新开一个队列组号（队列为空时先把指针归位，避免新 q 小于 qhead）
scoreboard players set workshop.group.qreset board 0
execute if score workshop.group.qfound board matches ..-1 if score workshop.qhead board > workshop.qtail board run scoreboard players set workshop.group.qreset board 1
execute if score workshop.group.qreset board matches 1 run scoreboard players set workshop.qhead board 1
execute if score workshop.group.qreset board matches 1 run scoreboard players set workshop.qtail board 0
execute if score workshop.group.qfound board matches 0.. run scoreboard players operation @s workshop.q = workshop.group.qfound board
execute if score workshop.group.qfound board matches ..-1 run scoreboard players add workshop.qtail board 1
execute if score workshop.group.qfound board matches ..-1 run scoreboard players operation @s workshop.q = workshop.qtail board

clear @s
function workshop/spec
tellraw @s ["§e工坊大师正在波次中，你已进入组队等待队列，将与同组队友在下一波共同上场。"]
