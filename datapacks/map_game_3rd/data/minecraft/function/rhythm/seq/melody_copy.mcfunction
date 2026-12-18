##
## 节奏回响：复制选中旋律的 8 音模板到临时存储（宏，参数 idx 来自 storage rhythm:temp melody_sel）
##
$data modify storage rhythm:temp melody_notes set from storage rhythm:config melodies[$(idx)].notes
