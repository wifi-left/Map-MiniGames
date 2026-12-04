# 公共 API：给一个区域加 forceload，自动分条保证每条命令 ≤256 区块
# 输入 storage utils:reset fr {dim, x1, z1, x2, z2}（方块坐标；x1/z1 为 min，x2/z2 为 max）
# 用法：
#   data modify storage utils:reset fr.dim set value "minecraft:overworld"
#   data modify storage utils:reset fr.x1 set value -492
#   data modify storage utils:reset fr.z1 set value 1521
#   data modify storage utils:reset fr.x2 set value -116
#   data modify storage utils:reset fr.z2 set value 1899
#   function utils:reset/forceload_add
# 原理：按 x 方向区块数 nx 计算每条最多能覆盖的 z 区块数（256 / nx），再按 z 分条执行。
scoreboard players set fr.remove state 0
function utils:reset/fr_split
