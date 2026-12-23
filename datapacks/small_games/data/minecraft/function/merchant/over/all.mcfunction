## 商贾传奇：整场结束（清理并进入结算）
scoreboard players set merchant.state state 100
scoreboard players set merchant.minigame state 0
scoreboard players set merchant.skip board 0
# 颁奖台展示期间保留 merchant.coin 侧边栏，由 small_games/total/tp 返回大厅时再恢复为 score
# 转为旁观
gamemode spectator @a[tag=merchant.alive,gamemode=adventure]
# 清理商贾动画与棋盘实体
function minecraft:merchant/animation/dice_clean
execute in lobby run kill @e[type=text_display,tag=merchant.float]
execute in lobby as @e[tag=merchant.npc,type=armor_stand] run function minecraft:merchant/player/action/npc/die
# 5 秒后清理并进入小游戏派对总颁奖台（商贾模式按 merchant.coin 排名）
schedule clear minecraft:merchant/over/tp
schedule function minecraft:merchant/over/tp 5s replace
tellraw @a[tag=play.total] ["§e游戏结束。你将在§c5s§e后进入最终结算。"]
