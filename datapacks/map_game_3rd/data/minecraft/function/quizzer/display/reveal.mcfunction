##
## 方块问答王：结算时在同一文本展示实体公布正确答案并高亮正确选项
##
data modify storage quizzer:cur disp set value [{text:"第 ",color:"gold"},{score:{name:"quizzer.qno",objective:"board"},color:"yellow"},{text:" / ",color:"gray"},{score:{name:"quizzer.total_q",objective:"board"},color:"yellow"},{text:" 题  ",color:"gold"},{text:"§6结算",color:"gold"},{text:"\n",color:"white"}]
data modify storage quizzer:cur disp append from storage quizzer:cur body_reveal
execute in minecraft:overworld run data modify entity @e[tag=quizzer.disp.main,limit=1] text set from storage quizzer:cur disp
