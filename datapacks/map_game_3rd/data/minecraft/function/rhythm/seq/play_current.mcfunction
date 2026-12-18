##
## 节奏回响：读取序列第 idx 音并播放（宏，参数 idx 来自 storage rhythm:temp seq_read）
##
$execute store result storage rhythm:temp note_req.id int 1 run data get storage rhythm:state seq[$(idx)]
function minecraft:rhythm/note/play_req
