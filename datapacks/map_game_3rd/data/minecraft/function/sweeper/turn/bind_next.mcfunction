
##
## 方块扫雷：选择下一位可上场玩家并绑定为当前玩家
## 结果写入 sweeper.turn.ok（1=成功，0=没有可上场玩家）
##
tag @a remove sweeper.current
tag @e[tag=sweeper.currentmark] remove sweeper.currentmark
tag @e[tag=sweeper.player] remove sweeper.found
scoreboard players set sweeper.turn.ok board 0
scoreboard players set sweeper.turn.tried board 0
return run function minecraft:sweeper/turn/try
