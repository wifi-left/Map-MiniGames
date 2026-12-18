
##
## 方块扫雷：每 tick 逻辑（由 map_main/main 在 sweeper.state 1.. 时调用）
##
execute unless score sweeper.state state matches 1..4 run return 0

# 状态 2/3 期间若已无在线参与者则提前收尾
execute if score sweeper.state state matches 2..3 unless entity @a[team=sweeper,tag=sweeper.play] run return run function minecraft:sweeper/over/over

execute if score sweeper.state state matches 2 run return run function minecraft:sweeper/tick/prepare
execute if score sweeper.state state matches 3 run return run function minecraft:sweeper/tick/transition
execute if score sweeper.state state matches 4 run return run function minecraft:sweeper/tick/play
