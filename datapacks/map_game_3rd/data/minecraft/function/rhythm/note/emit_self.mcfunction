##
## 节奏回响：复弹反馈——在对应音符方块上方生成仅执行者可见的音符粒子，并播放仅执行者可听的音效
## 宏参数来自 storage rhythm:temp note_cur_self（字段同 rhythm:config notes）
##
$particle minecraft:note $(x) $(y) $(z) $(note) 0 0 0.041666667 0 force @s
$playsound $(sound) player @s $(x) $(y) $(z) 1 $(pitch) 1
