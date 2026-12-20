## 商贾传奇：离场玩家跳回合
scoreboard players set desk.merchant.skip board 0
execute if score desk.state state matches 2..4 run function minecraft:merchant/during/next_player
