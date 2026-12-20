##
## 工坊大师：每 tick 逻辑（由 map_main/main 在 workshop.state 1.. 时调用）
##
execute unless score workshop.state state matches 1..100 run return 0
# 交付台交互检测（所有状态下都消费掉点击事件，仅波次进行中才生效）
execute in minecraft:overworld as @e[type=interaction,tag=workshop.deliver] run function workshop/deliver/detect
execute if score workshop.state state matches 1 run return run function workshop/tick/loading
execute if score workshop.state state matches 2..4 unless entity @a[team=workshop] run return run function workshop/over/over
execute if score workshop.state state matches 2 run return run function workshop/tick/prep
execute if score workshop.state state matches 3 run return run function workshop/tick/play
execute if score workshop.state state matches 4 run return run function workshop/tick/transition
