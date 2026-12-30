##
## 工坊大师：把组号 workshop.group.s（>=16）的整组玩家按原组编入等待队列（q = 组号+1）
##
scoreboard players operation workshop.group.qnum board = workshop.group.s board
scoreboard players add workshop.group.qnum board 1
execute as @a[tag=workshop.session] if score @s workshop.q = workshop.group.s board run function workshop/group/add_queue_member
