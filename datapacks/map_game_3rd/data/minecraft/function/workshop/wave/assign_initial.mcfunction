##
## 工坊大师：分配第一波上场名单（最多 16 人）
##
execute if score workshop.assign.slot board matches 16.. run return 0
execute unless entity @a[team=workshop,scores={workshop.slot=-1,workshop.q=0}] run return 0
execute as @a[team=workshop,scores={workshop.slot=-1,workshop.q=0},sort=arbitrary,limit=1] run function workshop/wave/add_initial
scoreboard players add workshop.assign.slot board 1
return run function workshop/wave/assign_initial
