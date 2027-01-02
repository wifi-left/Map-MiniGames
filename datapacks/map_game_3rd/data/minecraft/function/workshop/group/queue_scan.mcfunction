##
## 工坊大师：在队列号 qscan（qhead..qtail）中寻找在线人数 < team.cap 的组队（结果写 workshop.group.qfound）
##
execute if score workshop.group.qfound board matches 0.. run return 0
execute if score workshop.group.qscan board > workshop.qtail board run return 0

scoreboard players set workshop.group.qcnt board 0
execute as @a[team=workshop,scores={workshop.q=1..}] if score @s workshop.q = workshop.group.qscan board run scoreboard players add workshop.group.qcnt board 1
execute if score workshop.group.qcnt board matches 1.. if score workshop.group.qcnt board < workshop.team.cap board run scoreboard players operation workshop.group.qfound board = workshop.group.qscan board
execute if score workshop.group.qfound board matches 0.. run return 0

scoreboard players add workshop.group.qscan board 1
return run function workshop/group/queue_scan
