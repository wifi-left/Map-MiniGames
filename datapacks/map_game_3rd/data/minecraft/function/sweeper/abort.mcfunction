
##
## 方块扫雷：人数不足，取消开局并回到等候区
##
scoreboard players set sweeper.state state 0
execute as @a[team=sweeper,gamemode=adventure] run tellraw @s ["\u00a7c人数不足 1 人，方块扫雷已取消。"]
function minecraft:sweeper/cleanup/cleanup_all
execute as @a[team=sweeper,gamemode=!creative] run function minecraft:sweeper/join
