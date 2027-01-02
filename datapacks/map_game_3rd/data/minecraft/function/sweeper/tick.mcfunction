
##
## 方块扫雷：每 tick 逻辑（由 map_main/main 在 sweeper.state 1.. 时调用）
##
execute unless score sweeper.state state matches 1..4 run return 0

# 状态 1：等待强制加载区域区块就绪后再建立档案与开局（避免传送当 tick 区块未加载导致名字/计分写入失败）
execute if score sweeper.state state matches 1 unless loaded -459 -62 281 run return 0
execute if score sweeper.state state matches 1 unless loaded -445 -62 295 run return 0
execute if score sweeper.state state matches 1 unless loaded -452 -44 288 run return 0
execute if score sweeper.state state matches 1 run return run function minecraft:sweeper/resetover

# 状态 2..4 期间若已无在线参与者则提前收尾
execute if score sweeper.state state matches 2..4 unless entity @a[team=sweeper,scores={sweeper.idx=0..}] run return run function minecraft:sweeper/over/over

execute if score sweeper.state state matches 2 run return run function minecraft:sweeper/tick/prepare
execute if score sweeper.state state matches 3 run return run function minecraft:sweeper/tick/transition
execute if score sweeper.state state matches 4 run return run function minecraft:sweeper/tick/play
