##
## 工坊大师：打开本队 5×5 Bingo 详情面板（玩家执行；dialog 5 列，悬停显示要求/提示/状态）
## 玩家必须在 state=2..3 打开；非上场排队成员也可预览本场的 25 格表（点亮状态全为未完成）
##
# 上场玩家读取所在队伍 marker 的点亮进度；非 wave 玩家 gidx=-1（全表按未点亮展示）
scoreboard players set workshop.bingo.gidx board -1
scoreboard players set workshop.bingo.m_done board 0
scoreboard players set workshop.bingo.lines board 0
execute if entity @s[team=workshop,scores={workshop.slot=0..15}] run scoreboard players operation workshop.bingo.gidx board = @s workshop.idx
execute if entity @s[team=workshop,scores={workshop.slot=0..15}] run scoreboard players operation workshop.sync.idx board = @s workshop.idx
execute if entity @s[team=workshop,scores={workshop.slot=0..15}] in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.sync.idx board run function workshop/bingo/panel_sum_marker

execute store result storage workshop:tmp bp.done int 1 run scoreboard players get workshop.bingo.m_done board
execute store result storage workshop:tmp bp.lines int 1 run scoreboard players get workshop.bingo.lines board

data modify storage workshop:tmp dialog_tmp set value {title:{text:"工坊大师 · 5×5 Bingo 表",color:"gold",bold:true},external_title:"Bingo 表",type:"minecraft:multi_action",columns:5,pause:false,after_action:"none",body:{type:"minecraft:plain_message",width:340,contents:[]},actions:[],exit_action:{label:{text:"关闭"}}}
function workshop/bingo/panel_body with storage workshop:tmp bp

scoreboard players set workshop.bingo.i board 0
function workshop/bingo/panel_loop

function workshop/bingo/open_dialog with storage workshop:tmp
