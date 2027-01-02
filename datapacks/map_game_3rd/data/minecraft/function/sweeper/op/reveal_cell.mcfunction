
##
## 方块扫雷：揭开格子（执行者为格子 marker，位置=格子中心）
##
execute unless entity @s[tag=sweeper.cell] run return 0
execute if entity @s[tag=sweeper.rev] run return run tellraw @a[team=sweeper,tag=sweeper.current] ["\u00a7c该格已经揭开了。"]
execute if entity @s[tag=sweeper.flag] run return run tellraw @a[team=sweeper,tag=sweeper.current] ["\u00a7c该格已插旗，请先用标记工具取消旗。"]
execute unless block ~ ~ ~ pale_oak_log run return 0

# 首次揭开保护：点击格及周围 3×3 无雷，首格必为 0 并自动扩散
execute if score sweeper.first board matches 1 run scoreboard players set sweeper.first_used board 1
execute if score sweeper.first board matches 1 run function minecraft:sweeper/gen/first_fix
execute if score sweeper.first board matches 1 run function minecraft:sweeper/gen/count_all
execute if score sweeper.first board matches 1 run scoreboard players set sweeper.first board 0

# 踩雷立即结束本回合
execute if entity @s[tag=sweeper.mine] run return run function minecraft:sweeper/round/hit_mine

function minecraft:sweeper/reveal/apply
execute if entity @s[tag=sweeper.zero] run function minecraft:sweeper/flood/run

# 首次揭开若直接清空全盘：保留首格未揭开，避免开局第一下就结束
execute if score sweeper.first_used board matches 1 if score sweeper.revealed board >= sweeper.safe_total board run function minecraft:sweeper/reveal/hide_first
scoreboard players set sweeper.first_used board 0

# 全部安全格揭开：完成本回合
execute if score sweeper.revealed board >= sweeper.safe_total board run function minecraft:sweeper/round/complete
