##
## 工坊大师：构建 Bingo 面板第 workshop.bingo.i（0..24）个按钮并追加到 actions
## 按钮 label 直接用完整物品名称（长名由 MC 按钮自动滚动显示），颜色按难度档区分（绿/黄/红）
## 按钮宽度 = floor(ESC 菜单最长按钮宽 204 × 1.8 / 5) = 73 像素
##
execute if score workshop.bingo.i board matches 25.. run return 0

execute store result storage workshop:tmp bidx.i int 1 run scoreboard players get workshop.bingo.i board
function workshop/bingo/load_cell with storage workshop:tmp bidx

scoreboard players set workshop.bingo.cellstate board 0
execute if score workshop.bingo.gidx board matches 0.. in minecraft:overworld as @e[tag=workshop.archive] if score @s workshop.idx = workshop.bingo.gidx board run function workshop/bingo/read_cell with storage workshop:tmp bidx

data modify storage workshop:tmp btip.tier_name set from storage workshop:tmp bcell.tier_name
data modify storage workshop:tmp btip.name set from storage workshop:tmp bcell.name
data modify storage workshop:tmp btip.guide set from storage workshop:tmp bcell.guide

# 计算行 r、列 c（1..5）供 tooltip 使用
scoreboard players set workshop.tmp.5 temp 5
scoreboard players operation workshop.bingo.r board = workshop.bingo.i board
scoreboard players operation workshop.bingo.r board /= workshop.tmp.5 temp
scoreboard players add workshop.bingo.r board 1
scoreboard players operation workshop.bingo.c board = workshop.bingo.i board
scoreboard players operation workshop.bingo.c board %= workshop.tmp.5 temp
scoreboard players add workshop.bingo.c board 1
execute store result storage workshop:tmp btip.r int 1 run scoreboard players get workshop.bingo.r board
execute store result storage workshop:tmp btip.c int 1 run scoreboard players get workshop.bingo.c board

# 名称颜色按难度档区分（简单绿、中等黄、困难红）；是否点亮状态保留在悬停 tooltip 中
data modify storage workshop:tmp btip.ncolor set value "green"
execute if data storage workshop:tmp {bcell:{tier:2}} run data modify storage workshop:tmp btip.ncolor set value "yellow"
execute if data storage workshop:tmp {bcell:{tier:3}} run data modify storage workshop:tmp btip.ncolor set value "red"
data modify storage workshop:tmp btip.state set value "未点亮"
data modify storage workshop:tmp btip.state_color set value "gray"
execute if score workshop.bingo.cellstate board matches 1 run data modify storage workshop:tmp btip.state set value "本队已点亮 ✔"
execute if score workshop.bingo.cellstate board matches 1 run data modify storage workshop:tmp btip.state_color set value "green"

# 组装按钮 label：未点亮为难度颜色；已点亮名称变灰+删除线+下划线，再在标题前插入保持原样式的绿色 ✔
data modify storage workshop:tmp btip.label set value [{text:"",color:"white"}]
data modify storage workshop:tmp btip.label[0].text set from storage workshop:tmp btip.name
data modify storage workshop:tmp btip.label[0].color set from storage workshop:tmp btip.ncolor
execute if score workshop.bingo.cellstate board matches 1 run data modify storage workshop:tmp btip.label[0].color set value "gray"
execute if score workshop.bingo.cellstate board matches 1 run data modify storage workshop:tmp btip.label[0].strikethrough set value true
execute if score workshop.bingo.cellstate board matches 1 run data modify storage workshop:tmp btip.label[0].underlined set value true
execute if score workshop.bingo.cellstate board matches 1 run data modify storage workshop:tmp btip.label insert 0 value {text:"✔ ",color:"green",strikethrough:false,underlined:false}

function workshop/bingo/mk_btn with storage workshop:tmp btip
data modify storage workshop:tmp dialog_tmp.actions append from storage workshop:tmp bbtn

scoreboard players add workshop.bingo.i board 1
return run function workshop/bingo/panel_loop
