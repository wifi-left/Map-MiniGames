##
## 节奏回响：调试——根据 preview_note.id 读取对应音符方块配置并播放预览
##
execute store result score rhythm.dbg.noteid board run data get storage rhythm:temp preview_note.id
scoreboard players remove rhythm.dbg.noteid board 1
execute unless score rhythm.dbg.noteid board matches 0..7 run return 0
execute store result storage rhythm:temp preview_note_idx.index int 1 run scoreboard players get rhythm.dbg.noteid board
function minecraft:rhythm/debug/preview_emit_cfg with storage rhythm:temp preview_note_idx
