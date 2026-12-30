##
## 工坊大师：把玩家以保留的队伍组 q 加入等待队列并转旁观（执行者为玩家）
##
tag @s add workshop.queued
tag @s remove workshop.wave
scoreboard players operation @s workshop.q = workshop.group.qnum board
clear @s
function workshop/spec
