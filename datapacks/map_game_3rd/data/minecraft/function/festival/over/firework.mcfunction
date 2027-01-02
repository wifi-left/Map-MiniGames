##
## 节日游戏：元旦·烟花大战 结算排名
## 仅仍存活的冒险模式参与者按剩余血量从高到低排名（同血量并列同名次），前 5 名依次 +5/+4/+3/+2/+1
## 已淘汰玩家在淘汰时已按剩余存活人数发放过积分（参考 pigfight）
##
execute as @a[team=festival,gamemode=adventure] run scoreboard players set @s number 0
execute as @a[team=festival,gamemode=adventure] run function minecraft:festival/over/convert_hp
tag @a[team=festival] remove festival.tobecalc
tag @a[team=festival] remove festival.win
tag @a[team=festival,gamemode=adventure] add festival.tobecalc
tellraw @a[team=festival] ["\n\n§6§l════ 节日游戏 · 元旦·烟花大战 最终排名 ════\n"]
execute unless entity @a[team=festival,tag=festival.tobecalc] run tellraw @a[team=festival] ["§7本场无人存活，平局。"]
execute unless entity @a[team=festival,tag=festival.tobecalc] run tag @a[team=festival] remove festival.tobecalc

# 第一名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 1 名§r §e剩余生命 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 点：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=festival,tag=festival.win] run title @s title {"text":"你获得了第一名！","color":"gold"}
tag @a[team=festival] remove festival.win

# 第二名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 2 名§r §e剩余生命 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 点：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=festival,tag=festival.win] run title @s title {"text":"你获得了第二名！","color":"aqua"}
tag @a[team=festival] remove festival.win

# 第三名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 3 名§r §e剩余生命 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 点：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=festival,tag=festival.win] run title @s title {"text":"你获得了第三名！","color":"light_purple"}
tag @a[team=festival] remove festival.win

# 第四名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 4 名§r §e剩余生命 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 点：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:2}
tag @a[team=festival] remove festival.win

# 第五名
function minecraft:festival/rank/highest
execute if entity @a[team=festival,tag=festival.win] run tellraw @a[team=festival] ["§6§l第 5 名§r §e剩余生命 ",{"score":{"name":"festival.rank.max","objective":"board"},"color":"yellow"}," 点：",{"selector":"@a[team=festival,tag=festival.win]","color":"aqua"}]
tag @a[team=festival,tag=festival.win] remove festival.tobecalc
execute as @a[team=festival,tag=festival.win] run function minecraft:small_games/total/win_score {score:1}
tag @a[team=festival] remove festival.win

tag @a[team=festival] remove festival.tobecalc
