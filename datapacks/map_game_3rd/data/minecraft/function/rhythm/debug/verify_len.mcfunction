##
## 节奏回响：调试——校验 dbg_force.len 为严格 int 且等于规范化值（宏，参数来自 storage rhythm:temp dbg_norm）
## 字符串/小数/复合等非 int 类型在此置 bad=1，拒绝继续使用旧序列播放
##
$execute unless data storage rhythm:temp {dbg_force:{len:$(note)}} run scoreboard players set rhythm.dbg.bad board 1
