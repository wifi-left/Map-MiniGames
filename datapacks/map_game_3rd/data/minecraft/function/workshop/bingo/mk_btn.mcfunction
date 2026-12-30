##
## 工坊大师：生成一个 Bingo 格子按钮到 storage workshop:tmp bbtn
## 宏参数（由 workshop:tmp btip 提供）：label（已组装好的标签组件列表）、r, c, tier_name, name, guide, state, state_color
##
$data modify storage workshop:tmp bbtn set value {label:$(label),width:73,tooltip:[{text:"第 $(r) 行第 $(c) 列",color:"gray"},{text:" ｜ ",color:"dark_gray"},{text:"$(tier_name)",color:"aqua"},{text:"\n目标：",color:"gold",bold:true},{text:"$(name)",color:"yellow",bold:true},{text:"\n指引：\n",color:"aqua"},{text:"$(guide)",color:"white"},{text:"\n状态：",color:"gray"},{text:"$(state)",color:"$(state_color)"}]}
