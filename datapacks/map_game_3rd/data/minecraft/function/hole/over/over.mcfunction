##
## 洞洞墙：整场结算（清理墙体与状态、按剩余生命排名展示并发放派对积分，5 秒后回大厅/派对下一局）
##
execute if score hole.state state matches 100 run return 0
scoreboard players set hole.state state 100
schedule clear minecraft:hole/try_reset
schedule clear minecraft:hole/over/tp

function minecraft:hole/cleanup/world

team modify hole friendlyFire false
team modify hole collisionRule never

# 参与者转旁观并移到旁观位置
gamemode spectator @a[team=hole]
execute in minecraft:overworld run tp @a[team=hole] -726 -53 279 180 0
clear @a[team=hole]
effect clear @a[team=hole]

# 把剩余生命标签换算为 number 分数（3/2/1/0），用于排名
execute as @a[team=hole] run scoreboard players set @s number 0
execute as @a[team=hole,tag=hole.life1] run scoreboard players set @s number 1
execute as @a[team=hole,tag=hole.life2] run scoreboard players set @s number 2
execute as @a[team=hole,tag=hole.life3] run scoreboard players set @s number 3

# 按剩余生命排名展示前 5 名并发放小游戏派对积分（并列同名次）
tellraw @a[team=hole] ["\n\n§6§l════ 洞洞墙 · 最终排名 ════\n"]
tag @a[team=hole] remove hole.tobecalc
tag @a[team=hole] remove hole.win
tag @a[team=hole] add hole.tobecalc

# 第一名
function minecraft:hole/rank/highest
execute if entity @a[team=hole,tag=hole.win] run tellraw @a[team=hole] ["§6§l第 1 名§r §e剩余生命 ",{"score":{"name":"hole.rank.max","objective":"board"},"color":"yellow"}," 条：",{"selector":"@a[team=hole,tag=hole.win]","color":"aqua"}]
tag @a[team=hole,tag=hole.win] remove hole.tobecalc
execute as @a[team=hole,tag=hole.win] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=hole,tag=hole.win] run title @s title {"text":"你获得了第一名！","color":"gold"}
tag @a[team=hole] remove hole.win

# 第二名
function minecraft:hole/rank/highest
execute if entity @a[team=hole,tag=hole.win] run tellraw @a[team=hole] ["§6§l第 2 名§r §e剩余生命 ",{"score":{"name":"hole.rank.max","objective":"board"},"color":"yellow"}," 条：",{"selector":"@a[team=hole,tag=hole.win]","color":"aqua"}]
tag @a[team=hole,tag=hole.win] remove hole.tobecalc
execute as @a[team=hole,tag=hole.win] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=hole,tag=hole.win] run title @s title {"text":"你获得了第二名！","color":"aqua"}
tag @a[team=hole] remove hole.win

# 第三名
function minecraft:hole/rank/highest
execute if entity @a[team=hole,tag=hole.win] run tellraw @a[team=hole] ["§6§l第 3 名§r §e剩余生命 ",{"score":{"name":"hole.rank.max","objective":"board"},"color":"yellow"}," 条：",{"selector":"@a[team=hole,tag=hole.win]","color":"aqua"}]
tag @a[team=hole,tag=hole.win] remove hole.tobecalc
execute as @a[team=hole,tag=hole.win] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=hole,tag=hole.win] run title @s title {"text":"你获得了第三名！","color":"light_purple"}
tag @a[team=hole] remove hole.win

# 第四名
function minecraft:hole/rank/highest
execute if entity @a[team=hole,tag=hole.win] run tellraw @a[team=hole] ["§6§l第 4 名§r §e剩余生命 ",{"score":{"name":"hole.rank.max","objective":"board"},"color":"yellow"}," 条：",{"selector":"@a[team=hole,tag=hole.win]","color":"aqua"}]
tag @a[team=hole,tag=hole.win] remove hole.tobecalc
execute as @a[team=hole,tag=hole.win] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=hole,tag=hole.win] run title @s title {"text":"你获得了第四名！","color":"gray"}
tag @a[team=hole] remove hole.win

# 第五名
function minecraft:hole/rank/highest
execute if entity @a[team=hole,tag=hole.win] run tellraw @a[team=hole] ["§6§l第 5 名§r §e剩余生命 ",{"score":{"name":"hole.rank.max","objective":"board"},"color":"yellow"}," 条：",{"selector":"@a[team=hole,tag=hole.win]","color":"aqua"}]
tag @a[team=hole,tag=hole.win] remove hole.tobecalc
execute as @a[team=hole,tag=hole.win] run function minecraft:small_games/total/win_score {score:1}
tag @a[team=hole] remove hole.win

tag @a[team=hole] remove hole.tobecalc

title @a[team=hole] title {"text":"游戏结束!","color":"gold","bold":true}
title @a[team=hole] subtitle {"color":"aqua","text":"洞洞墙"}
tellraw @a[team=hole] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:hole/over/tp 5s replace
