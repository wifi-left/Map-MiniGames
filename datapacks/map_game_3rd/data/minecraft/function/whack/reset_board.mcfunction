##
## 打地鼠：重置共享板运行时值（保留 cfg.* 配置、limit 与 state）
##
scoreboard players set whack.phase board 0
scoreboard players set whack.time board 0
scoreboard players set whack.elapsed board 0
scoreboard players set whack.active board 0
scoreboard players set whack.spawn.timer board 0
scoreboard players set whack.spawn.attempts board 0
scoreboard players operation whack.spawn.hi board = whack.cfg.spawn_hi0 board
scoreboard players operation whack.spawn.lo board = whack.cfg.spawn_lo0 board
scoreboard players operation whack.spawn.span board = whack.spawn.hi board
scoreboard players operation whack.spawn.span board -= whack.spawn.lo board
scoreboard players set whack.pcount board 0
scoreboard players set whack.setting.tmp board 0
scoreboard players set whack.setting.valid board 0
scoreboard players set whack.rank.max board 0
scoreboard players set whack.rank.timer board 0
scoreboard players set whack.rank.tmp board 0
scoreboard players set whack.tmp.slot board 0
scoreboard players set whack.tmp.type board 0
scoreboard players set whack.tmp.occ board 0
scoreboard players set whack.tmp.roll board 0
scoreboard players set whack.tmp.cap board 0
scoreboard players set whack.tmp.pcount board 0
scoreboard players set whack.tmp.rnd board 0
scoreboard players set whack.tmp.i board 0
function minecraft:whack/slot/clear_all
