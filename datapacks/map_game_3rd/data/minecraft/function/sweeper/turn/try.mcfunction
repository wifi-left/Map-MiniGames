
##
## 方块扫雷：按轮转顺序查找下一位还有剩余回合且在线的玩家
##
execute if score sweeper.turn.tried board >= sweeper.pcount board run return 0
execute as @e[tag=sweeper.player] if score @s sweeper.order = sweeper.slot board if score @s sweeper.left matches 1.. run tag @s add sweeper.found
execute if entity @e[tag=sweeper.found] run return run function minecraft:sweeper/turn/take

scoreboard players add sweeper.turn.tried board 1
scoreboard players add sweeper.slot board 1
execute if score sweeper.slot board >= sweeper.pcount board run scoreboard players set sweeper.slot board 0
return run function minecraft:sweeper/turn/try
