##
## 躲猫猫：结算 5 秒后回到等待区 / 触发下一局
## 由 over 里 schedule 调用
##
function hideseek/starting/reset
function hideseek/config/forceload_off

team join hide.wait @a[team=hide.play.ani]
team join hide.wait @a[team=hide.play.hun]
team join hide.wait @a[team=hide.wait]
execute as @a[team=hide.wait] run function hideseek/reset_player
execute as @a[team=hide.wait] run ride @s dismount
tp @a[team=hide.wait] 406 1 -431 -90 0
gamemode adventure @a[team=hide.wait]
gamemode spectator @a[team=hide.wait,tag=GLOBAL.SPEC]

# 玩家物品/药水已在 gameover/over 里按参与者清理；这里不再对 hide.wait 全体 clear，
# 避免误清大厅里其他等待玩家（箱子/指南书等）。

# 收起结算期间的 bossbar（用空选择器清空可见玩家）
bossbar set minecraft:hideseek players @a[tag=hide.bossbar.none]

execute if entity @a[team=hide.wait,tag=play.total] run function minecraft:small_games/total/next_game_trigger
