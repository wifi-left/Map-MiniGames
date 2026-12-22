##
## 掉落：整场结算（清理场地、计算个人得分排名并展示，5 秒后回大厅/派对下一局）
##
execute if score platform_drop.state state matches 100 run return 0
scoreboard players set platform_drop.state state 100
schedule clear minecraft:platform_drop/try_reset
schedule clear minecraft:platform_drop/over/tp

# 清理掉落物并把水池 fill 回水
function minecraft:platform_drop/cleanup/world

# 参与者转旁观并移到旁观位置（保留得分与 play 标签用于排名）
tag @a[tag=platform_drop.play] remove platform_drop.rank.cur
tag @a[tag=platform_drop.play] remove platform_drop.disp.done
tag @a[tag=platform_drop.play] remove platform_drop.disp.pick
gamemode spectator @a[tag=platform_drop.play]
execute in minecraft:overworld run tp @a[tag=platform_drop.play] -367 10 365 0 90

# 计算并展示排名（同分并列）
function minecraft:platform_drop/rank/calc
function minecraft:platform_drop/rank/show_all

title @a[team=platform_drop] title {"text":"游戏结束!","color":"gold","bold":true}
title @a[team=platform_drop] subtitle {"color":"aqua","text":"掉落"}
tellraw @a[team=platform_drop] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:platform_drop/over/tp 5s replace
