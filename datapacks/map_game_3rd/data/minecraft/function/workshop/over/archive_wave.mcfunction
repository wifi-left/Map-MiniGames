##
## 工坊大师：强制结算时归档仍在波次中的玩家（执行者为玩家）
##
execute if score @s workshop.idx matches 1.. run function workshop/archive/sync_self
execute if score @s workshop.idx matches 1.. run function workshop/archive/deactivate
clear @s
effect clear @s
recipe take @s *
