## 阳光守卫战：按站点编号与状态写装置 text_display（宏）
$execute as @e[type=text_display,tag=sunward.device.txt,nbt={data:{sunward:{site:$(idx)}}},limit=1] run data modify entity @s text set value {text:"$(name)",color:"$(color)",bold:true,extra:[{text:" Lv$(lv) ",color:"white",bold:false},{text:"❤ $(hp)/$(maxhp)",color:"red",bold:false}]}
