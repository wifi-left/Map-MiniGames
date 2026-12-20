##
## 蓝图筑造：每 tick 清理活跃上场玩家周围掉落物（半径 8 格）
##
execute as @a[team=blueprint,gamemode=adventure] at @s run kill @e[type=item,distance=..8]
