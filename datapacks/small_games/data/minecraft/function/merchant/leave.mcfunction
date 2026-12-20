## 商贾传奇：玩家中途离场（/trigger hub 等，由 player:cleartags 调用）
##
# 清理棋盘上的 NPC
execute in lobby as @s run function minecraft:merchant/player/action/kill_my_npc

# 若正处于当前回合，标记立即跳过该回合
execute if entity @s[tag=merchant.turn.now] if score desk.state state matches 2..4 run scoreboard players set desk.merchant.skip board 1

tag @s remove merchant.alive
tag @s remove merchant.turn.now
tag @s remove merchant.win
tag @s remove merchant.no_mini
scoreboard players reset @s order
scoreboard players reset @s merchant.coin
