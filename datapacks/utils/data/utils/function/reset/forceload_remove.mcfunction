# 公共 API：移除一个区域的 forceload，自动分条（与 forceload_add 完全对称）
# 输入 storage utils:reset fr {dim, x1, z1, x2, z2}（方块坐标；x1/z1 为 min，x2/z2 为 max）
# 用法：设置好 fr 后 function utils:reset/forceload_remove
scoreboard players set fr.remove state 1
function utils:reset/fr_split
