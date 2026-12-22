# 通用卡墙检测：球体碰撞盒（水平半径 0.24，高度 0.5）是否与固体方块相交
execute at @s positioned ~-0.24 ~0.01 ~-0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~-0.24 ~0.01 ~0.00 unless block ~ ~ ~ air run return 1
execute at @s positioned ~-0.24 ~0.01 ~0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.00 ~0.01 ~-0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.00 ~0.01 ~0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.24 ~0.01 ~-0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.24 ~0.01 ~0.00 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.24 ~0.01 ~0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~-0.24 ~0.49 ~-0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~-0.24 ~0.49 ~0.00 unless block ~ ~ ~ air run return 1
execute at @s positioned ~-0.24 ~0.49 ~0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.00 ~0.49 ~-0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.00 ~0.49 ~0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.24 ~0.49 ~-0.24 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.24 ~0.49 ~0.00 unless block ~ ~ ~ air run return 1
execute at @s positioned ~0.24 ~0.49 ~0.24 unless block ~ ~ ~ air run return 1
return 0