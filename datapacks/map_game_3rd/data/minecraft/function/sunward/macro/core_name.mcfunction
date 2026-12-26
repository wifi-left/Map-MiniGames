##
## 阳光守卫战：刷新核心文字展示（宏：$(hp)/$(maxhp) 由 core/refresh_text 写入）
##
$data modify entity @s text set value {text:"核心 ",color:"aqua",bold:true,extra:[{text:"$(hp)",color:"red"},{text:" / ",color:"gray"},{text:"$(maxhp)",color:"gray"}]}
