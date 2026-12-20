## 商贾传奇：玩家断线后重连（lobby/rejoin 调用）
# 只处理仍在进行的本局游戏
execute unless score desk.state state matches 1..99 run return fail

scoreboard players reset @s leave
team join deskgame @s
tag @s add merchant.player
scoreboard players operation @s globle.game = game.merchant globle.game
tag @s remove merchant.turn.now
tag @s remove merchant.no_mini
tag @s remove play.total
tellraw @a[tag=merchant.player] [{selector:"@s"},"\u00a77已重新加入游戏。"]

# 全局旁观者仅旁观
execute if entity @s[tag=GLOBAL.SPEC] run return run function minecraft:merchant/rejoin/spectator
# 非存活玩家恢复旁观
execute unless entity @s[tag=merchant.alive] run return run function minecraft:merchant/rejoin/spectator

# 存活玩家恢复进度：保留金币/order/park/NPC；断线期间回合已被跳过，等待下次轮到
gamemode spectator @s
execute if score desk.state state matches 6 run function minecraft:merchant/rejoin/during_mini
execute in lobby run tp @s 60 50 -65 0 90
tellraw @s ["\u00a77你已重新连接到游戏，金币与位置进度已保留。"]