
##
## 方块扫雷：尝试绑定当前找到的档案；若对应玩家不在线则跳过该轮转位置并继续查找下一位
##
execute as @e[tag=sweeper.found,limit=1] run scoreboard players operation sweeper.find.idx board = @s sweeper.idx
execute as @a[team=sweeper,scores={sweeper.idx=0..}] if score @s sweeper.idx = sweeper.find.idx board run tag @s add sweeper.current
execute unless entity @a[team=sweeper,tag=sweeper.current] run tag @e[tag=sweeper.found] remove sweeper.found
execute unless entity @a[team=sweeper,tag=sweeper.current] run return run function minecraft:sweeper/turn/retry_after_drop

# 成功绑定
tag @e[tag=sweeper.found] add sweeper.currentmark
tag @e[tag=sweeper.found] remove sweeper.found
scoreboard players remove @e[tag=sweeper.currentmark,limit=1] sweeper.left 1
scoreboard players operation sweeper.cur.total board = @e[tag=sweeper.currentmark,limit=1] sweeper.total
scoreboard players operation sweeper.cur.time board = @e[tag=sweeper.currentmark,limit=1] sweeper.time
scoreboard players operation sweeper.cur.idx board = @e[tag=sweeper.currentmark,limit=1] sweeper.idx
scoreboard players operation sweeper.slot board = @e[tag=sweeper.currentmark,limit=1] sweeper.order
scoreboard players add sweeper.slot board 1
execute if score sweeper.slot board >= sweeper.pcount board run scoreboard players set sweeper.slot board 0
scoreboard players set sweeper.turn.ok board 1

# 当前玩家冒险模式，其余玩家旁观模式，统一传送到观战位置
execute in minecraft:overworld run tp @a[team=sweeper] -452 -61 275 0 0
gamemode adventure @a[team=sweeper,tag=sweeper.current]
gamemode spectator @a[team=sweeper,tag=!sweeper.current]
execute as @a[team=sweeper,tag=sweeper.current] run function player:full_health
