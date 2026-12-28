##
## 盲盒拍卖会：5 秒后回到等候大厅 / 触发小游戏派对下一局
##
execute unless score auction.state state matches 100 run return 0
scoreboard players set auction.state state 0

# 清理本模块展示与临时状态
function minecraft:auction/display/clean
# 清理档案 marker 与档案区块强制加载
execute in minecraft:overworld run kill @e[tag=auction.marker]
execute in minecraft:overworld run forceload remove -452 376 -452 376
schedule clear minecraft:auction/host/open_late
schedule clear minecraft:auction/host/reveal_late
schedule clear minecraft:auction/host/settle_late

# 小游戏派对：触发下一局（会把 play.total 成员移回 play.total 队伍）
execute if entity @a[tag=auction.play,tag=play.total] run function minecraft:small_games/total/next_game_trigger

# 非派对玩家与旁观者回到本游戏等候区
execute as @a[team=auction,gamemode=!creative] run function minecraft:auction/join

# 清理所有玩家本模块标签与计分项（含已移至派对队伍的玩家）
scoreboard players reset @a[tag=auction.play] auction.gold
scoreboard players reset @a[tag=auction.play] auction.rank
scoreboard players reset @a[tag=auction.play] auction.idx
scoreboard players reset @a[tag=auction.play] auction.rnd
scoreboard players reset @a[tag=auction.play] auction.wins
tag @a remove auction.play
tag @a remove auction.in
tag @a remove auction.high
tag @a remove auction.turn
tag @a remove auction.ordered
tag @a remove auction.rank.new
tag @a remove auction.ranked
function minecraft:auction/item/clear_all
scoreboard players reset @a[team=auction] auction.gold
scoreboard players reset @a[team=auction] auction.rank
scoreboard players reset @a[team=auction] auction.idx
scoreboard players reset @a[team=auction] auction.rnd
scoreboard players reset @a[team=auction] auction.wins
team modify auction friendlyFire false
team modify auction collisionRule never
