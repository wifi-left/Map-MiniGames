##
## 采蜜大作战：每秒逻辑（由 finder/second 在模式 1 时调用）
##
execute unless score finder.state state matches 1..100 run return 0

# 状态 1：场地加载中
execute if score finder.state state matches 1 run title @a[team=finder] actionbar {"color":"gray","text":"场地加载中……"}

# 状态 2：准备倒计时
execute if score finder.state state matches 2 run scoreboard players remove finder.time tick 1
execute if score finder.state state matches 2 if score finder.time tick matches 1.. run title @a[team=finder] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"finder.time","objective":"tick"},"color":"red"},{"text":" 秒后开始","color":"gray"}]
execute if score finder.state state matches 2 if score finder.time tick matches ..0 run return run function minecraft:finder/collect/resetover

# 状态 3..99：对局计时与采蜜刷新
execute if score finder.state state matches 3..99 run scoreboard players remove finder.time tick 1
execute if score finder.state state matches 3..99 if score finder.time tick matches ..0 run return run function minecraft:finder/collect/over
execute if score finder.state state matches 3..99 run function minecraft:finder/collect/second_play

# 状态 100：结算展示
execute if score finder.state state matches 100 run title @a[team=finder] actionbar {"color":"gray","text":"最终排名展示中……"}
