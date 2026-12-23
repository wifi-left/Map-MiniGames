## 商贾传奇：胜负判定
# 嵌套小游戏期间不判定商贾胜负
execute if score merchant.minigame state matches 1 run return 0
execute unless score merchant.state state matches 1..99 run return 0
# 没有任何在线存活玩家时结束
execute unless entity @a[tag=merchant.alive,tag=!GLOBAL.SPEC] run return run function minecraft:merchant/over/all
# 重置人数统计（只算在线存活玩家；断线者不计入存活）
scoreboard players set merchant.player tick 0
execute as @a[tag=merchant.alive,tag=!GLOBAL.SPEC] run scoreboard players add merchant.player tick 1
execute if score merchant.player tick matches ..1 run function minecraft:merchant/over/one
# 计算最高金币
function minecraft:merchant/over/highest_coin
# 玩过至少一半随机小游戏后，最高金币达到目标即达标获胜（只标记最高金币者，并列全部）
execute if score merchant.state state matches 1..5 if score merchant.cycle.played state >= merchant.cycle.halfneed board run function minecraft:merchant/over/win_by_target
# 尚未玩够一半但已达标：仅提示一次
execute if score merchant.state state matches 1..5 if score merchant.cycle.played state < merchant.cycle.halfneed board if score merchant.win.best board >= merchant.target board if score merchant.win.remind board matches 0 run function minecraft:merchant/over/remind_target
