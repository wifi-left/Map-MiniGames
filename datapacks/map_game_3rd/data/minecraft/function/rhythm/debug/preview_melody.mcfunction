##
## 节奏回响：调试——预览预制旋律池中指定条目的 8 音模板
## 用法：/function minecraft:rhythm/debug/preview_melody {index:0}
## index 为 storage rhythm:config melodies 的下标（从 0 开始，对应 docs/data/rhythm.md 旋律表顺序）
##
$execute unless data storage rhythm:config melodies[$(index)] run tellraw @s ["§c[节奏回响调试] 旋律下标超出范围，请检查 index（从 0 开始）。"]
$execute unless data storage rhythm:config melodies[$(index)] run return 0

# 复制选中旋律的 8 音模板与曲名，清理旧预览并从头按 0.75 秒/音播放
$data modify storage rhythm:temp melody_sel set value {idx:$(index)}
function minecraft:rhythm/seq/melody_copy with storage rhythm:temp melody_sel
$data modify storage rhythm:temp preview_name set from storage rhythm:config melodies[$(index)].name
schedule clear minecraft:rhythm/debug/preview_step
scoreboard players set rhythm.dbg.preview.i board 0
tellraw @s ["§a[节奏回响调试] 预览旋律 #",{"nbt":"melody_sel.idx","storage":"rhythm:temp"},"《",{"nbt":"preview_name","storage":"rhythm:temp"},"》§7：",{"nbt":"melody_notes","storage":"rhythm:temp"}]
function minecraft:rhythm/debug/preview_step
