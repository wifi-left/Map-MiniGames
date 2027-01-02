##
## 记忆配对：准备结束，绑定第一位玩家并进入回合间过渡
##
execute unless score memory.state state matches 2 run return 0
execute unless entity @a[team=memory] run return run function minecraft:memory/over/over
return run function minecraft:memory/turn/next_turn
