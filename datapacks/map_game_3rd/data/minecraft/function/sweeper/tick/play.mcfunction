
##
## 方块扫雷：当前回合每 tick 逻辑
##
# 当前玩家离场/掉线（cleartags 已清标签或玩家离线）时，立即结束其并轮转下一位
execute unless entity @a[team=sweeper,tag=sweeper.current] run return run function minecraft:sweeper/round/current_left

# 倒计时
scoreboard players remove sweeper.time board 1
scoreboard players add sweeper.cur.elapsed board 1
execute if score sweeper.time board matches ..0 run return run function minecraft:sweeper/round/timeout

# 处理刷怪蛋右键棋盘格生成的交互 marker
execute if score sweeper.state state matches 4 as @e[tag=sweeper.op.reveal] at @s run function minecraft:sweeper/op/reveal_click
execute if score sweeper.state state matches 4 as @e[tag=sweeper.op.flag] at @s run function minecraft:sweeper/op/flag_click
execute in minecraft:overworld run kill @e[tag=sweeper.op.reveal]
execute in minecraft:overworld run kill @e[tag=sweeper.op.flag]
# 刷怪蛋用后自动补发（仍在回合进行中才补）
execute if score sweeper.state state matches 4 as @a[team=sweeper,tag=sweeper.current] run function minecraft:sweeper/item/ensure
