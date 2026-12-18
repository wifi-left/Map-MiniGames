##
## 节奏回响：调试——在对应音符方块上方生成音符粒子并播放对应音高音效（对全服可见/可听；宏参数来自 preview_note_cfg）
##
$particle minecraft:note $(x) $(y) $(z) $(note) 0 0 0.041666667 0 force
$playsound $(sound) master @a $(x) $(y) $(z) 1 $(pitch) 1
