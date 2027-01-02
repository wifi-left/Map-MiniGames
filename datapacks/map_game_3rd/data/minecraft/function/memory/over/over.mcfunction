##
## 记忆配对：整场结算（清理展示与状态、按总分排名展示并发放派对积分，5 秒后回大厅/派对下一局）
##
execute if score memory.state state matches 100 run return 0
scoreboard players set memory.state state 100
schedule clear minecraft:memory/try_reset
schedule clear minecraft:memory/over/tp

function minecraft:memory/cleanup/world

# 清理本场临时状态（保留 number 分数用于排名）
tag @a[team=memory] remove memory.clicker
tag @a[team=memory] remove memory.current
team modify memory friendlyFire false
team modify memory collisionRule never

# 参与者转旁观并移到旁观位置
gamemode spectator @a[team=memory]
execute in minecraft:overworld run tp @a[team=memory] -452 -61 232 0 0
clear @a[team=memory]
effect clear @a[team=memory]

# 按总分排名展示前 5 名并发放小游戏派对积分（并列同名次）
tellraw @a[team=memory] ["\n\n§6§l════ 记忆配对 · 最终排名 ════\n"]
tag @a[team=memory] remove memory.tobecalc
tag @a[team=memory] remove memory.win
tag @a[team=memory] add memory.tobecalc

# 第一名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§6§l第 1 名§r §e总分 ",{"score":{"name":"memory.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
execute as @a[team=memory,tag=memory.win] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=memory,tag=memory.win] run title @s title {"text":"你获得了第一名！","color":"gold"}
tag @a[team=memory] remove memory.win

# 第二名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§6§l第 2 名§r §e总分 ",{"score":{"name":"memory.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
execute as @a[team=memory,tag=memory.win] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=memory,tag=memory.win] run title @s title {"text":"你获得了第二名！","color":"aqua"}
tag @a[team=memory] remove memory.win

# 第三名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§6§l第 3 名§r §e总分 ",{"score":{"name":"memory.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
execute as @a[team=memory,tag=memory.win] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=memory,tag=memory.win] run title @s title {"text":"你获得了第三名！","color":"light_purple"}
tag @a[team=memory] remove memory.win

# 第四名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§6§l第 4 名§r §e总分 ",{"score":{"name":"memory.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
execute as @a[team=memory,tag=memory.win] run function minecraft:small_games/total/win_score {score:2}
tag @a[team=memory] remove memory.win

# 第五名
function minecraft:memory/rank/highest
execute if entity @a[team=memory,tag=memory.win] run tellraw @a[team=memory] ["§6§l第 5 名§r §e总分 ",{"score":{"name":"memory.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=memory,tag=memory.win]","color":"aqua"}]
tag @a[team=memory,tag=memory.win] remove memory.tobecalc
execute as @a[team=memory,tag=memory.win] run function minecraft:small_games/total/win_score {score:1}
tag @a[team=memory] remove memory.win

tag @a[team=memory] remove memory.tobecalc

title @a[team=memory] title {"text":"游戏结束!","color":"gold","bold":true}
title @a[team=memory] subtitle {"color":"aqua","text":"记忆配对"}
tellraw @a[team=memory] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:memory/over/tp 5s replace
