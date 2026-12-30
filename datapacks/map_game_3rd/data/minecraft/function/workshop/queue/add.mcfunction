##
## 工坊大师：加入下一波等待队列并旁观（执行者为玩家）
##
execute if score workshop.team.cap board matches 2.. run return run function workshop/group/queue_join
tag @s add workshop.session
tag @s add workshop.queued
tag @s remove workshop.wave
scoreboard players add workshop.qtail board 1
scoreboard players operation @s workshop.q = workshop.qtail board
clear @s
function workshop/spec
tellraw @s ["§e工坊大师正在波次中，你已进入下一波等待队列，将旁观当前波次后再上场。"]
