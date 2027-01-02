##
## 抢尾巴：整场结算（清理尾巴与状态、按持有时间排名展示并发放派对积分，5 秒后回大厅/派对下一局）
##
execute if score tail_tag.state state matches 100 run return 0
scoreboard players set tail_tag.state state 100
schedule clear minecraft:tail_tag/try_reset
schedule clear minecraft:tail_tag/over/tp

function minecraft:tail_tag/cleanup/world

# 清理本场尾巴/保护/命中临时状态（保留 number 分数与 play 标签用于排名）
tag @a[team=tail_tag] remove tail_tag.has
tag @a[team=tail_tag] remove tail_tag.prot
tag @a[team=tail_tag] remove tail_tag.hit.atk
tag @a[team=tail_tag] remove tail_tag.hit.vic
tag @a[team=tail_tag] remove tail_tag.hit.choose
tag @a[team=tail_tag] remove tail_tag.tmp.atk
scoreboard players reset @a[team=tail_tag] board
team modify tail_tag friendlyFire false
team modify tail_tag collisionRule never

# 参与者转旁观并移到旁观位置
gamemode spectator @a[team=tail_tag]
execute in minecraft:overworld run tp @a[team=tail_tag] 27 28 -314 0 90
clear @a[team=tail_tag]
effect clear @a[team=tail_tag]

# 按持有时间排名展示前 5 名并发放小游戏派对积分
# 参考 fishing/over/timeout：每轮取最高分（同分并列）→ 输出排名行 → win_score 5/4/3/2/1
tellraw @a[team=tail_tag] ["\n\n§6§l════ 抢尾巴 · 最终排名 ════\n"]
tag @a[team=tail_tag] remove tail_tag.tobecalc
tag @a[team=tail_tag] remove tail_tag.win
tag @a[team=tail_tag] add tail_tag.tobecalc

# 第一名
function minecraft:tail_tag/rank/highest
execute if entity @a[team=tail_tag,tag=tail_tag.win] run tellraw @a[team=tail_tag] ["§6§l第 1 名§r §e持有时间 ",{"score":{"name":"tail_tag.max","objective":"board"},"color":"yellow"}," 秒：",{"selector":"@a[team=tail_tag,tag=tail_tag.win]","color":"aqua"}]
tag @a[team=tail_tag,tag=tail_tag.win] remove tail_tag.tobecalc
execute as @a[team=tail_tag,tag=tail_tag.win] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=tail_tag,tag=tail_tag.win] run title @s title {"text":"你获得了第一名！","color":"gold"}
tag @a[team=tail_tag] remove tail_tag.win

# 第二名
function minecraft:tail_tag/rank/highest
execute if entity @a[team=tail_tag,tag=tail_tag.win] run tellraw @a[team=tail_tag] ["§6§l第 2 名§r §e持有时间 ",{"score":{"name":"tail_tag.max","objective":"board"},"color":"yellow"}," 秒：",{"selector":"@a[team=tail_tag,tag=tail_tag.win]","color":"aqua"}]
tag @a[team=tail_tag,tag=tail_tag.win] remove tail_tag.tobecalc
execute as @a[team=tail_tag,tag=tail_tag.win] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=tail_tag,tag=tail_tag.win] run title @s title {"text":"你获得了第二名！","color":"aqua"}
tag @a[team=tail_tag] remove tail_tag.win

# 第三名
function minecraft:tail_tag/rank/highest
execute if entity @a[team=tail_tag,tag=tail_tag.win] run tellraw @a[team=tail_tag] ["§6§l第 3 名§r §e持有时间 ",{"score":{"name":"tail_tag.max","objective":"board"},"color":"yellow"}," 秒：",{"selector":"@a[team=tail_tag,tag=tail_tag.win]","color":"aqua"}]
tag @a[team=tail_tag,tag=tail_tag.win] remove tail_tag.tobecalc
execute as @a[team=tail_tag,tag=tail_tag.win] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=tail_tag,tag=tail_tag.win] run title @s title {"text":"你获得了第三名！","color":"light_purple"}
tag @a[team=tail_tag] remove tail_tag.win

# 第四名
function minecraft:tail_tag/rank/highest
execute if entity @a[team=tail_tag,tag=tail_tag.win] run tellraw @a[team=tail_tag] ["§6§l第 4 名§r §e持有时间 ",{"score":{"name":"tail_tag.max","objective":"board"},"color":"yellow"}," 秒：",{"selector":"@a[team=tail_tag,tag=tail_tag.win]","color":"aqua"}]
tag @a[team=tail_tag,tag=tail_tag.win] remove tail_tag.tobecalc
execute as @a[team=tail_tag,tag=tail_tag.win] run function minecraft:small_games/total/win_score {score:2}
tag @a[team=tail_tag] remove tail_tag.win

# 第五名
function minecraft:tail_tag/rank/highest
execute if entity @a[team=tail_tag,tag=tail_tag.win] run tellraw @a[team=tail_tag] ["§6§l第 5 名§r §e持有时间 ",{"score":{"name":"tail_tag.max","objective":"board"},"color":"yellow"}," 秒：",{"selector":"@a[team=tail_tag,tag=tail_tag.win]","color":"aqua"}]
tag @a[team=tail_tag,tag=tail_tag.win] remove tail_tag.tobecalc
execute as @a[team=tail_tag,tag=tail_tag.win] run function minecraft:small_games/total/win_score {score:1}
tag @a[team=tail_tag] remove tail_tag.win

tag @a[team=tail_tag] remove tail_tag.tobecalc

title @a[team=tail_tag] title {"text":"游戏结束!","color":"gold","bold":true}
title @a[team=tail_tag] subtitle {"color":"aqua","text":"抢尾巴"}
tellraw @a[team=tail_tag] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:tail_tag/over/tp 5s replace
