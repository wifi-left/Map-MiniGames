## 商贾传奇：玩家断线后重连（lobby/rejoin 调用）
# 只处理仍在进行的本局游戏
execute unless score merchant.state state matches 1..99 run return fail
execute unless entity @s[tag=merchant.player] run return fail

scoreboard players reset @s leave
team join play.total @s
tag @s add play.total
tag @s add merchant.player
tag @s[tag=!GLOBAL.SPEC] add merchant.alive
scoreboard players operation @s globle.game = game.merchant globle.game
execute if entity @s[tag=merchant.turn.now] run function minecraft:merchant/animation/dice_clean
tag @s remove merchant.turn.now
tag @s remove merchant.no_mini
tellraw @a[tag=merchant.player] [{selector:"@s"},"§7已重新加入游戏。"]

# 全局旁观者仅旁观
execute if entity @s[tag=GLOBAL.SPEC] run return run function minecraft:merchant/rejoin/spectator
# 非存活玩家恢复旁观
execute unless entity @s[tag=merchant.alive] run return run function minecraft:merchant/rejoin/spectator

# 存活玩家恢复进度：保留金币/order/park/NPC；断线期间回合已被跳过，等待下次轮到
gamemode spectator @s
execute if score merchant.state state matches 6 run function minecraft:merchant/rejoin/during_mini
execute in lobby at @s run function minecraft:merchant/player/restore_pos
tellraw @s ["§7你已重新连接到游戏，金币与位置进度已保留。"]
# 返回值：1 = 重连成功；fail（上方）= 不在本局游戏/非商贾玩家
return 1
