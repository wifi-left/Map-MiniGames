##
## 节奏回响：调试——读取音符方块配置并触发预览（宏，参数 index 来自 storage rhythm:temp preview_note_idx）
##
$data modify storage rhythm:temp preview_note_cfg set from storage rhythm:config notes[$(index)]
function minecraft:rhythm/debug/preview_emit with storage rhythm:temp preview_note_cfg
