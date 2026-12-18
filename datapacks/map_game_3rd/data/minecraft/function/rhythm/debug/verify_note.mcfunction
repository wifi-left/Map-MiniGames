##
## 节奏回响：调试——校验 dbg_elem.value 为严格 int 且等于规范化音符值（宏，参数来自 storage rhythm:temp dbg_norm）
## 非数字元素（字符串/复合/列表等）在此置 bad=1
##
$execute unless data storage rhythm:temp {dbg_elem:{value:$(note)}} run scoreboard players set rhythm.dbg.bad board 1
