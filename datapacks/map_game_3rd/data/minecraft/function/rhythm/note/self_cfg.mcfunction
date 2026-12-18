##
## 节奏回响：读取对应音符方块配置并触发复弹反馈（宏，参数 index 来自 storage rhythm:temp note_idx_self）
##
$data modify storage rhythm:temp note_cur_self set from storage rhythm:config notes[$(index)]
function minecraft:rhythm/note/emit_self with storage rhythm:temp note_cur_self
