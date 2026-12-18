##
## 节奏回响：调试——按 0.75 秒/音逐个播放预览旋律（由 preview_melody 调度）
##
execute if score rhythm.dbg.preview.i board matches 8.. run return 0
execute store result storage rhythm:temp preview_pos.pos int 1 run scoreboard players get rhythm.dbg.preview.i board
function minecraft:rhythm/debug/preview_note with storage rhythm:temp preview_pos
scoreboard players add rhythm.dbg.preview.i board 1
execute if score rhythm.dbg.preview.i board matches ..7 run schedule function minecraft:rhythm/debug/preview_step 15t replace
