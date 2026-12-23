## 商贾传奇：没有可用随机小游戏时的报错并直接返回商贾
tellraw @a[tag=play.total] ["\n§c§l   很抱歉！\n§e   可能由于小游戏派对的错误设置，导致您无法游玩小游戏。   请管理员进入小游戏派对中设置可以选择的小游戏列表！\n\n"]
# 标记全员不参与本次结算，直接恢复原回合
tag @a[tag=merchant.player] add merchant.no_mini
function minecraft:merchant/during/small_game_over
