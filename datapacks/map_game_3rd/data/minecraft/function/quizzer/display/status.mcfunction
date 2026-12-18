##
## 方块问答王：刷新唯一文本展示实体的内容（顶部状态栏 + 当前题题干/选项）
##
data modify storage quizzer:cur disp set value [{text:"第 ",color:"gold"},{score:{name:"quizzer.qno",objective:"board"},color:"yellow"},{text:" / ",color:"gray"},{score:{name:"quizzer.total_q",objective:"board"},color:"yellow"},{text:" 题  ⏱ ",color:"gold"},{score:{name:"quizzer.time_sec",objective:"board"},color:"red"},{text:"s  ★最高 ",color:"gray"},{score:{name:"quizzer.top",objective:"board"},color:"aqua"},{text:"  ✔已答 ",color:"gray"},{score:{name:"quizzer.resp.done",objective:"board"},color:"green"},{text:"/",color:"gray"},{score:{name:"quizzer.resp.active",objective:"board"},color:"green"},{text:"\n",color:"white"}]
data modify storage quizzer:cur disp append from storage quizzer:cur body_q
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.main,limit=1] text set from storage quizzer:cur disp
