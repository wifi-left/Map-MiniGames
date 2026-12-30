##
## 阳光守卫战：地雷爆破（僵尸接近到 6 格内触发，对触发者 4.5 格内全部僵尸造成 45 伤害后自身消失；单次爆炸阳光收益不超过地雷最新价格的 80%）
## 执行者 = 装置 marker @s；每 tick 检测
##
execute at @s as @e[tag=sunward.zombie,distance=..6,sort=nearest,limit=1] run tag @s add sunward.z.hit
execute unless entity @e[tag=sunward.zombie,tag=sunward.z.hit] run return 0
scoreboard players operation #sunward.base temp = sunward.dcfg.dmg.5 board
function minecraft:sunward/tower/calc_dmg
# 单次地雷爆炸阳光上限 = 地雷最新造价 × 80%（伤害转化与击杀奖励合计）
scoreboard players operation #sunward.minebudget temp = sunward.dcfg.cost.5 board
scoreboard players operation #sunward.minebudget temp *= sunward.c.4 board
scoreboard players operation #sunward.minebudget temp /= sunward.c.5 board
scoreboard players set #sunward.mineactive temp 1
execute at @e[tag=sunward.z.hit,limit=1] as @e[tag=sunward.zombie,distance=..4.5] at @s run function minecraft:sunward/zombie/take_damage
scoreboard players set #sunward.mineactive temp 0
execute at @s run particle minecraft:explosion ~ ~0.9 ~ 0.3 0.3 0.3 0.05 10 normal
execute at @s run particle minecraft:large_smoke ~ ~0.9 ~ 0.25 0.25 0.25 0.03 8 normal
execute at @s run particle minecraft:flame ~ ~0.9 ~ 0.25 0.25 0.25 0.03 10 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1 1 0
tag @e[tag=sunward.z.hit] remove sunward.z.hit
function minecraft:sunward/tower/vanish_impl
