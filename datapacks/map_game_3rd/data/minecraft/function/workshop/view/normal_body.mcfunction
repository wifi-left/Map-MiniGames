##
## 工坊大师：普通订单详情正文（宏参数 tier_name, name, guide, next）
##
$data modify storage workshop:tmp dialog_tmp.body.contents set value [{text:"难度：",color:"gold"},{text:"$(tier_name)",color:"aqua",bold:true},{text:"\n目标物品：",color:"gold"},{text:"$(name)",color:"yellow",bold:true},{text:"\n加工指引：\n",color:"aqua"},{text:"$(guide)",color:"white"},{text:"\n下一单预告：",color:"gray"},{text:"$(next)",color:"light_purple"},{text:"\n\n完成后请手持目标物品右键交付台提交。",color:"green"}]
