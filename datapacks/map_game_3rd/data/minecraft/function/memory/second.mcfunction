##
## 记忆配对：每秒逻辑（由 map_main/seconds/4 在 memory.state 1.. 时调用）
##
execute unless score memory.state state matches 1..100 run return 0

# 全场抗性提升 25：保护玩家不意外死亡
execute if score memory.state state matches 2..99 run effect give @a[team=memory] minecraft:resistance 2 25 true

# 状态 1：场地加载中
execute if score memory.state state matches 1 run title @a[team=memory] actionbar {"color":"gray","text":"场地加载中……"}

# 状态 2：准备倒计时（默认 5 秒）
execute if score memory.state state matches 2 run scoreboard players remove memory.phase board 1
execute if score memory.state state matches 2 if score memory.phase board matches ..0 run return run function minecraft:memory/resetover
execute if score memory.state state matches 2 if score memory.phase board matches 1.. run title @a[team=memory] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"memory.phase","objective":"board"},"color":"red"},{"text":"s  |  每人 ","color":"gray"},{"score":{"name":"memory.rounds","objective":"board"},"color":"aqua"},{"text":" 轮  |  翻牌限时 ","color":"gray"},{"score":{"name":"memory.limit","objective":"board"},"color":"red"},{"text":" 秒","color":"gray"}]

# 状态 3：回合间过渡（默认 3 秒）
execute if score memory.state state matches 3 run scoreboard players remove memory.phase board 1
execute if score memory.state state matches 3 if score memory.phase board matches ..0 run return run function minecraft:memory/round/start
execute if score memory.state state matches 3 if score memory.phase board matches 1.. run title @a[team=memory] actionbar [{"text":"下一位：","color":"yellow"},{"selector":"@a[team=memory,tag=memory.current,limit=1]","color":"yellow"},{"text":"  |  ","color":"gray"},{"score":{"name":"memory.phase","objective":"board"},"color":"red"},{"text":"s 后开始","color":"gray"}]

# 状态 4：亮牌展示（默认 3 秒）
execute if score memory.state state matches 4 run scoreboard players remove memory.phase board 1
execute if score memory.state state matches 4 if score memory.phase board matches ..0 run return run function minecraft:memory/round/play
execute if score memory.state state matches 4 as @a[team=memory] run function minecraft:memory/hud

# 状态 5：限时配对（memory.limit 秒）、HUD 与孤立锁定清理
execute if score memory.state state matches 5 run scoreboard players remove memory.time board 1
execute if score memory.state state matches 5 if score memory.time board matches ..0 run return run function minecraft:memory/round/finish
execute if score memory.state state matches 5 as @a[team=memory] run function minecraft:memory/hud
execute if score memory.state state matches 5 run function minecraft:memory/locks/clean

# 状态 100：结算展示
execute if score memory.state state matches 100 run title @a[team=memory] actionbar {"color":"gray","text":"最终排名展示中……"}
