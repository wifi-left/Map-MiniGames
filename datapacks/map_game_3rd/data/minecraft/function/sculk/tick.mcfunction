##
## 幽匿潜行：每 tick 逻辑（由 map_main/main 在 sculk.state 1.. 时调用）
##
execute unless score sculk.state state matches 1..100 run return 0

# 准备/对局阶段无参与者（全员离场）：直接结算
execute if score sculk.state state matches 2..99 unless entity @a[team=sculk,scores={sculk.gems=0..}] run return run function minecraft:sculk/over/over

# 准备/结算阶段不执行对局 tick 逻辑
execute unless score sculk.state state matches 3..99 run return 0

# 宝石触碰自动拾取
execute as @e[type=item,tag=sculk.gem] at @s if entity @p[team=sculk,tag=!sculk.escaped,tag=!sculk.dead,gamemode=adventure,scores={sculk.gems=..2},distance=..1.8] run function minecraft:sculk/gem/pick

# 集齐宝石后进入逃离区域自动逃离
execute as @a[team=sculk,scores={sculk.gems=0..},tag=!sculk.escaped,tag=!sculk.dead,gamemode=adventure] at @s if score @s sculk.gems >= sculk.cfg.gem_need board if entity @s[x=-406,y=-48,z=187,dx=12,dy=5,dz=12] run function minecraft:sculk/escape/do

# 死亡复活倒计时（3 秒 = 60 tick）
execute as @a[team=sculk,scores={sculk.gems=0..},tag=sculk.dead] run scoreboard players remove @s sculk.respawn 1
execute as @a[team=sculk,tag=sculk.dead,scores={sculk.gems=0..,sculk.respawn=..0}] run function minecraft:sculk/death/respawn


# 尖啸体检测与监守者计时
function minecraft:sculk/warden/tick
function minecraft:sculk/shrieker/tick
