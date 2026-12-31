##
## 节日游戏：重置共享板运行时值（保留 cfg.*、mode、time.setting 与 state）
##
function minecraft:festival/setup
scoreboard players set festival.phase board 0
scoreboard players set festival.time board 0
scoreboard players set festival.elapsed board 0
scoreboard players set festival.pcount board 0
scoreboard players set festival.alive board 0
scoreboard players set festival.drop.count board 0
scoreboard players set festival.rank.max board 0
scoreboard players set festival.rank.tmp board 0
scoreboard players set festival.drop.kind board 0
scoreboard players set festival.setting.tmp board 0
function minecraft:festival/calc_limit



