##
## 采蜜大作战：放置工具补给点与交付点的交互实体及文字标签
##
## 工具补给点：121 -43 556（交互实体放在该格中心）
summon minecraft:interaction 121 -43.5 556 {width:1.2,height:1.6,Tags:["finder.collect.tool"],response:true}
summon minecraft:text_display 121 -41.6 556 {Tags:["finder.collect.tool.label"],billboard:"vertical",text:{text:"领取工具",color:gold,bold:true},view_range:0.6f}

## 交付点：119 -43 556
summon minecraft:interaction 119 -43.5 556 {width:1.2,height:1.6,Tags:["finder.collect.deliver"],response:true}
summon minecraft:text_display 119 -41.6 556 {Tags:["finder.collect.deliver.label"],billboard:"vertical",text:{text:"交付蜂蜜",color:gold,bold:true},view_range:0.6f}
