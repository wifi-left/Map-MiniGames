##
## 节奏回响：读取音符方块配置并触发粒子与音效（宏，参数 index 来自 storage rhythm:temp note_idx）
##
$data modify storage rhythm:temp note_cur set from storage rhythm:config notes[$(index)]
function minecraft:rhythm/note/emit with storage rhythm:temp note_cur
