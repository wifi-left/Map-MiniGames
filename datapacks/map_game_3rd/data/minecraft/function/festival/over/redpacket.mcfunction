##
## 节日游戏：春节·红包雨 结算排名（按 number 个人总分，前 5 名依次 +5/+4/+3/+2/+1，并列同名次）
##
tellraw @a[team=festival] ["\n\n§6§l════ 节日游戏 · 春节·红包雨 最终排名 ════\n"]
tag @a[team=festival] remove festival.tobecalc
tag @a[team=festival] remove festival.win
tag @a[team=festival] add festival.tobecalc

# 第一名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 1 名§r §e总分 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=festival,tag=festival.win] run title @s title {"text":"你获得了第一名！","color":"gold"}
tag @a[team=festival] remove festival.win

# 第二名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 2 名§r §e总分 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=festival,tag=festival.win] run title @s title {"text":"你获得了第二名！","color":"aqua"}
tag @a[team=festival] remove festival.win

# 第三名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 3 名§r §e总分 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=festival,tag=festival.win] run title @s title {"text":"你获得了第三名！","color":"light_purple"}
tag @a[team=festival] remove festival.win

# 第四名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 4 名§r §e总分 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:2}
tag @a[team=festival] remove festival.win

# 第五名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 5 名§r §e总分 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 分：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:1}
tag @a[team=festival] remove festival.win

tag @a[team=festival] remove festival.tobecalc
execute unless entity @a[team=festival] run tellraw @a[team=festival] ["§7本场无人参赛。"]
