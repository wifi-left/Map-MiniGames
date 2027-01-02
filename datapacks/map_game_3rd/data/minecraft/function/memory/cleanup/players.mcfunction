##
## 记忆配对：清理本游戏队伍玩家的物品、效果、标签与计分
## 注意：只作用于 team=memory 的玩家，避免影响已移至派对下一局（play.total）的玩家
##
clear @a[team=memory]
effect clear @a[team=memory]
scoreboard players reset @a[team=memory] number
tag @a[team=memory] remove memory.clicker
tag @a[team=memory] remove memory.tobecalc
tag @a[team=memory] remove memory.win
tag @a[team=memory] remove memory.current
tag @a[team=memory] remove memory.cycle
tag @a[team=memory] remove memory.hasleft
tag @a[team=memory] remove memory.left.1
tag @a[team=memory] remove memory.left.2
tag @a[team=memory] remove memory.left.3
