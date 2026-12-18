##
## 节奏回响：按音符编号从配置读取音符方块并播放（非宏）
##
execute store result score rhythm.note.id board run data get storage rhythm:temp note_req.id
scoreboard players remove rhythm.note.id board 1
execute store result storage rhythm:temp note_idx.index int 1 run scoreboard players get rhythm.note.id board
function minecraft:rhythm/note/play_cfg with storage rhythm:temp note_idx
