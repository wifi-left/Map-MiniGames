##
## 工坊大师：把组号等于 workshop.group.s 的玩家放入该组对应的第一波槽位
##
scoreboard players operation workshop.assign.slot board = workshop.group.s board
execute as @a[tag=workshop.session] if score @s workshop.q = workshop.group.s board run function workshop/group/add_wave_slot
