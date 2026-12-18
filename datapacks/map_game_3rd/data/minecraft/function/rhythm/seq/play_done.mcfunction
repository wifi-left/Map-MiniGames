##
## 节奏回响：最后一音播放完毕，进入播放后准备阶段（状态 4）
##
scoreboard players set rhythm.state state 4
scoreboard players operation rhythm.phase board = rhythm.cfg.prep board
tellraw @a[team=rhythm] ["§e回响播放结束，请准备复现……"]
