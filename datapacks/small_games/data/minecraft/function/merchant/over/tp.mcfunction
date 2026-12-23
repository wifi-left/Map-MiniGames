## 商贾传奇：5 秒后清理商贾状态并进入小游戏派对总颁奖台
execute unless score merchant.state state matches 100 run return 0
scoreboard players set merchant.state state 0
scoreboard players set merchant.minigame state 0
schedule clear minecraft:merchant/over/tp
# 清理动画与显示实体
function minecraft:merchant/animation/dice_clean
execute in lobby run kill @e[type=text_display,tag=merchant.float]
# 清理商贾玩家标签（保留 merchant.coin 供颁奖台按金币排名，由 total/tp 清理）
tag @a remove merchant.turn.now
tag @a remove merchant.win
tag @a remove merchant.alive
tag @a remove merchant.no_mini
tag @a remove merchant.pick
scoreboard players reset @a[tag=merchant.player] order
tag @a remove merchant.player
# 进入小游戏派对结算（商贾模式由 total/over 按模式分支按金币排名）
execute if entity @a[tag=play.total] run function minecraft:small_games/total/over
