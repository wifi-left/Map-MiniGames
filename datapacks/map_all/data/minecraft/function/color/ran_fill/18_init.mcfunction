##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 18: 同心方环 square-rings | a=18层纯色方环
# 由 ../tools/color_floor_gen.py 生成，勿手改
# R0: 判定前必须是完整平面 —— 先铺满底色，图案只覆盖不挖空，收尾再 ensure_full 兜底
# 固定单一图案（无形状变体），只有颜色每秒重掷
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

# 固定单一图案（无形状变体）：直接调用唯一图案
function minecraft:color/ran_fill/18_a with storage minecraft:temp

# 兜底：任何残留 air 都补成底色（正常情况下是空操作）
function color/ran_fill/ensure_full with storage minecraft:temp

# 目标色：随机采样一个真实地板格（范围 17 保证落在已铺满区内）
summon marker 13.00 18 95.00 {Tags:["color.tmp"]}
spreadplayers 12.50 94.50 0 17 under 20 false @e[tag=color.tmp]
execute as @e[tag=color.tmp] at @s run clone ~ ~-1 ~ ~ ~-1 ~ -52 35 64 strict
kill @e[tag=color.tmp]
