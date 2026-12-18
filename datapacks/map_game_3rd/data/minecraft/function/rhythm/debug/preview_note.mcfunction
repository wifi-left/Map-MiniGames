##
## 节奏回响：调试——读取 melody_notes 第 pos 音并触发预览播放（宏，参数 pos 来自 storage rhythm:temp preview_pos）
##
$execute unless data storage rhythm:temp melody_notes[$(pos)] run return 0
$execute store result storage rhythm:temp preview_note.id int 1 run data get storage rhythm:temp melody_notes[$(pos)]
function minecraft:rhythm/debug/preview_emit_req
