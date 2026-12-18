##
## 节奏回响：读取序列第 idx 音为执行者 expect（宏，参数 idx 来自 storage rhythm:temp seq_read）
##
$execute store result score @s rhythm.expect run data get storage rhythm:state seq[$(idx)]
