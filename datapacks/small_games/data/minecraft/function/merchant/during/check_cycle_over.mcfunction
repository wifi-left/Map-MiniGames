## 商贾传奇：黄色羊毛启动 / 新一轮前检查是否直接结算
# 已经完成 2 轮：强制结算，最高金币者获胜
execute if score merchant.cycle state matches 2.. run function minecraft:merchant/over/force_over
execute if score merchant.cycle state matches 2.. run return 1
# 尚未玩够一半随机小游戏：不结算
execute if score merchant.cycle.played state < merchant.cycle.halfneed board run return 0
# 已满足半轮条件：最高金币达到目标则达标获胜
function minecraft:merchant/over/highest_coin
execute if score merchant.win.best board < merchant.target board run return 0
function minecraft:merchant/over/win_by_target
return 1
