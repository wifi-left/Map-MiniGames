##
## 洞洞墙：把当前 hole.gen.base.* 矩形复制到 carve_rect 参数并执行挖洞
##
scoreboard players operation hole.gen.r1 board = hole.gen.base.r1 board
scoreboard players operation hole.gen.r2 board = hole.gen.base.r2 board
scoreboard players operation hole.gen.c1 board = hole.gen.base.c1 board
scoreboard players operation hole.gen.c2 board = hole.gen.base.c2 board
function minecraft:hole/gen/carve_rect
