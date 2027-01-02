
##
## 方块扫雷：正式进入当前玩家的回合（state -> 4）
##
execute unless score sweeper.state state matches 2 unless score sweeper.state state matches 3 run return 0
# 重置整盘并生成本回合雷区（过渡阶段保留上一回合棋盘画面）
function minecraft:sweeper/gen/round
scoreboard players set sweeper.state state 4
scoreboard players set sweeper.revealed board 0
scoreboard players set sweeper.first board 1
scoreboard players set sweeper.cur.round board 0
scoreboard players set sweeper.cur.elapsed board 0
scoreboard players operation sweeper.time board = sweeper.limit board
scoreboard players set sweeper.tmp.20 temp 20
scoreboard players operation sweeper.time board *= sweeper.tmp.20 temp

gamemode adventure @a[team=sweeper,tag=sweeper.current]
execute as @a[team=sweeper,tag=sweeper.current] run function minecraft:sweeper/item/give_self

title @a[team=sweeper] title [{"text":"\u00a76\u00a7l轮到 ","color":"gold"},{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]","color":"yellow"}]
title @a[team=sweeper] subtitle ["\u00a7a揭开全部安全格，小心地雷！"]
tellraw @a[team=sweeper] ["\u00a7a轮到 ",{"selector":"@a[team=sweeper,tag=sweeper.current,limit=1]"}," \u00a7a！本回合限时 ",{"score":{"name":"sweeper.limit","objective":"board"},"color":"yellow"}," 秒。"]
execute as @a[team=sweeper,tag=sweeper.current] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
