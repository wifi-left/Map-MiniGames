##
## 节奏回响：把预制旋律模板第 pos 音追加到本轮序列（宏，参数 pos 来自 storage rhythm:temp melody_pos）
##
$data modify storage rhythm:state seq append from storage rhythm:temp melody_notes[$(pos)]
