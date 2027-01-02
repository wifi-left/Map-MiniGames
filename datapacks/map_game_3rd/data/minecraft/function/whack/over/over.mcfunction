##
## 打地鼠：整场结算（清理目标与状态、按总分排名展示并发放派对积分，5 秒后回大厅/派对下一局）
##
execute if score whack.state state matches 100 run return 0
scoreboard players set whack.state state 100
schedule clear minecraft:whack/try_reset
schedule clear minecraft:whack/over/tp

function minecraft:whack/cleanup/world

# 清理本场临时状态（保留 number 分数与 whack.cd 参与者标记用于排名）
tag @a[team=whack,scores={whack.cd=0..}] remove whack.clicker
team modify whack friendlyFire false
team modify whack collisionRule never

# 参与者转旁观并移到旁观位置
gamemode spectator @a[team=whack,scores={whack.cd=0..}]
execute in minecraft:overworld run tp @a[team=whack,scores={whack.cd=0..}] -452 -61 191 0 0
clear @a[team=whack,scores={whack.cd=0..}]
effect clear @a[team=whack,scores={whack.cd=0..}]

# 按总分排名展示前 5 名并发放小游戏派对积分（并列同名次）
tellraw @a[team=whack] ["\n\n§6§l════ 打地鼠 · 最终排名 ════\n"]
tag @a[team=whack,scores={whack.cd=0..}] remove whack.tobecalc
tag @a[team=whack,scores={whack.cd=0..}] remove whack.win
tag @a[team=whack,scores={whack.cd=0..}] add whack.tobecalc

# 第一名
function minecraft:whack/rank/highest
execute if entity @a[team=whack,tag=whack.win] run tellraw @a[team=whack] ["§6§l第 1 名§r §e总分 ",{"score":{"name":"whack.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=whack,tag=whack.win]","color":"aqua"}]
tag @a[team=whack,tag=whack.win] remove whack.tobecalc
execute as @a[team=whack,tag=whack.win] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=whack,tag=whack.win] run title @s title {"text":"你获得了第一名！","color":"gold"}
tag @a[team=whack] remove whack.win

# 第二名
function minecraft:whack/rank/highest
execute if entity @a[team=whack,tag=whack.win] run tellraw @a[team=whack] ["§6§l第 2 名§r §e总分 ",{"score":{"name":"whack.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=whack,tag=whack.win]","color":"aqua"}]
tag @a[team=whack,tag=whack.win] remove whack.tobecalc
execute as @a[team=whack,tag=whack.win] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=whack,tag=whack.win] run title @s title {"text":"你获得了第二名！","color":"aqua"}
tag @a[team=whack] remove whack.win

# 第三名
function minecraft:whack/rank/highest
execute if entity @a[team=whack,tag=whack.win] run tellraw @a[team=whack] ["§6§l第 3 名§r §e总分 ",{"score":{"name":"whack.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=whack,tag=whack.win]","color":"aqua"}]
tag @a[team=whack,tag=whack.win] remove whack.tobecalc
execute as @a[team=whack,tag=whack.win] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=whack,tag=whack.win] run title @s title {"text":"你获得了第三名！","color":"light_purple"}
tag @a[team=whack] remove whack.win

# 第四名
function minecraft:whack/rank/highest
execute if entity @a[team=whack,tag=whack.win] run tellraw @a[team=whack] ["§6§l第 4 名§r §e总分 ",{"score":{"name":"whack.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=whack,tag=whack.win]","color":"aqua"}]
tag @a[team=whack,tag=whack.win] remove whack.tobecalc
execute as @a[team=whack,tag=whack.win] run function minecraft:small_games/total/win_score {score:2}
tag @a[team=whack] remove whack.win

# 第五名
function minecraft:whack/rank/highest
execute if entity @a[team=whack,tag=whack.win] run tellraw @a[team=whack] ["§6§l第 5 名§r §e总分 ",{"score":{"name":"whack.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=whack,tag=whack.win]","color":"aqua"}]
tag @a[team=whack,tag=whack.win] remove whack.tobecalc
execute as @a[team=whack,tag=whack.win] run function minecraft:small_games/total/win_score {score:1}
tag @a[team=whack] remove whack.win

tag @a[team=whack] remove whack.tobecalc

title @a[team=whack] title {"text":"游戏结束!","color":"gold","bold":true}
title @a[team=whack] subtitle {"color":"aqua","text":"打地鼠"}
tellraw @a[team=whack] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:whack/over/tp 5s replace
