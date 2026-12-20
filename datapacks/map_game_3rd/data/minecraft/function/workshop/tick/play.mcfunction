##
## 工坊大师：波次每 tick 逻辑（计时、掉线清理、冷却递减）
##
# 所有上场玩家都已离场/掉线：提前结束本波进入过渡
execute unless entity @a[tag=workshop.wave] run return run function workshop/wave/end

scoreboard players add workshop.elapsed board 1
scoreboard players remove workshop.time board 1
execute if score workshop.time board matches ..0 run return run function workshop/wave/end

# 检测掉线的上场玩家并清理其工坊（成绩保留）
execute as @e[tag=workshop.archive,scores={workshop.active=1}] run function workshop/tick/marker_online

# 交付冷却递减（防止连点重复换单）
execute as @a[tag=workshop.wave,scores={workshop.cd=1..}] run scoreboard players remove @s workshop.cd 1
