##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 3: 星射线 star rays | a=掩码相位0 b=掩码相位1
# 由 ../tools/color_floor_gen.py 生成，勿手改
# R0: 判定前必须是完整平面 —— 先铺满底色，图案只覆盖不挖空，收尾再 ensure_full 兜底
# 形状（变体）由 reroll 每回合掷一次，同一回合内不变；只有颜色每秒重掷
# 难度阶段：轮数 color.round >= 10 允许同族换尺寸；>= 15 允许形状变化
fill -7 17 75 32 17 114 air

function color/ran_fill/pick
data modify storage minecraft:temp c1 set from storage minecraft:temp block
# 此刻刚清空，replace air 等价于把底色铺满整个 36x36
function color/ran_fill/ensure_full with storage minecraft:temp

function color/ran_fill/pick
data modify storage minecraft:temp c2 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c3 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c4 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c5 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c6 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c7 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c8 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c9 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c10 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c11 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c12 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c13 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c14 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c15 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c16 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c17 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c18 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c19 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c20 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c21 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c22 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c23 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c24 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c25 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c26 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c27 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c28 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c29 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c30 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c31 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c32 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c33 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c34 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c35 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c36 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c37 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c38 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c39 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c40 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c41 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c42 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c43 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c44 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c45 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c46 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c47 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c48 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c49 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c50 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c51 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c52 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c53 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c54 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c55 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c56 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c57 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c58 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c59 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c60 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c61 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c62 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c63 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c64 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c65 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c66 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c67 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c68 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c69 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c70 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c71 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c72 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c73 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c74 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c75 set from storage minecraft:temp block

function color/ran_fill/pick
data modify storage minecraft:temp c76 set from storage minecraft:temp block

# 变体只做范围兜底（正常由 reroll 掷出），保证任何入口下都有图案
execute unless score color.ran.variant board matches 1..2 run scoreboard players set color.ran.variant board 1
# 难度阶段①轮数 >= 10：形状锁定，只允许在同族变体内换尺寸
execute if score color.round tick matches 10..14 if score color.ran.variant board matches 1..2 store result score color.ran.variant board run random value 1..2
execute if score color.ran.variant board matches 1 run function minecraft:color/ran_fill/3_a with storage minecraft:temp
execute if score color.ran.variant board matches 2 run function minecraft:color/ran_fill/3_b with storage minecraft:temp

# 兜底：任何残留 air 都补成底色（正常情况下是空操作）
function color/ran_fill/ensure_full with storage minecraft:temp

# 目标色：随机采样一个真实地板格（范围 17 保证落在已铺满区内）
summon marker 13.00 18 95.00 {Tags:["color.tmp"]}
spreadplayers 12.50 94.50 0 17 under 20 false @e[tag=color.tmp]
execute as @e[tag=color.tmp] at @s run clone ~ ~-1 ~ ~ ~-1 ~ -52 35 64 strict
kill @e[tag=color.tmp]
