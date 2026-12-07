##
## 躲猫猫：魔法箭弹道步进（执行者为弹道标记，执行位置为当前弹道点）
## 每步 0.5 格，16 步 = 8 格；命中立刻结算，不做墙体阻挡（魔法箭穿墙）
##
# 命中判定：当前位置 1.5 格内的动物（沿用原有判定，含同一位置的多人）
execute at @s run function minecraft:gun/testfortarget_hideseek
execute if entity @a[team=hide.play.ani,tag=hitted] run return run function minecraft:gun/hideseek_mace/hit

# 轨迹粒子（沿用原来的绿色粉尘 + 钻石方块）
particle minecraft:dust{color:[0.5d,1d,0.835d],scale:1} ~ ~ ~ 0 0 0 1 1
particle minecraft:block{block_state:{id:"diamond_block"}} ~ ~ ~ 0 0 0 1 1

# 前进 0.5 格继续；走满 8 格后回收
scoreboard players remove @s PSTJ 1
execute if score @s PSTJ matches ..0 run return run function minecraft:gun/die
tp @s ^ ^ ^0.5
execute at @s run function minecraft:gun/hideseek_mace/step
