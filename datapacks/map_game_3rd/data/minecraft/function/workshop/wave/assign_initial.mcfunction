##
## 工坊大师：分配第一波上场名单（最多 16 人）
##
execute if score workshop.assign.slot board matches 16.. run return 0
execute unless entity @a[tag=workshop.session,tag=!workshop.wave,tag=!workshop.queued] run return 0
execute as @a[tag=workshop.session,tag=!workshop.wave,tag=!workshop.queued,sort=arbitrary,limit=1] run function workshop/wave/add_initial
scoreboard players add workshop.assign.slot board 1
return run function workshop/wave/assign_initial
