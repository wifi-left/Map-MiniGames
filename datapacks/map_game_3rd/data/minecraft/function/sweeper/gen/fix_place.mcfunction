
##
## 方块扫雷：把移除的雷数量随机补到候选安全格上
##
execute if score sweeper.fix.need board matches ..0 run return 0
execute as @e[tag=sweeper.cell,tag=sweeper.cand,sort=random,limit=1] run tag @s add sweeper.gen.pick
execute as @e[tag=sweeper.cell,tag=sweeper.gen.pick,limit=1] run tag @s add sweeper.mine
tag @e[tag=sweeper.cell,tag=sweeper.gen.pick] remove sweeper.cand
tag @e[tag=sweeper.cell,tag=sweeper.gen.pick] remove sweeper.gen.pick
scoreboard players remove sweeper.fix.need board 1
return run function minecraft:sweeper/gen/fix_place
