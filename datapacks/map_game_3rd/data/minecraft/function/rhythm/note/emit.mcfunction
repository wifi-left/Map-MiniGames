##
## 节奏回响：在音符方块上方生成 force 音符粒子并播放对应音高音效（宏，参数来自 storage rhythm:temp note_cur）
##

# 音符粒子：count=0 时 delta*speed 作为粒子参数；delta.x*1/24 的小数部分对应 note 值（0..24）
$particle minecraft:note $(x) $(y) $(z) $(note) 0 0 0.041666667 0 force
# 音符盒音效：对全队可听，音量 1、最小音量 1 防衰减
$playsound $(sound) master @a[team=rhythm] $(x) $(y) $(z) 1 $(pitch) 1
