##
## 躲猫猫：准备阶段高亮一个启用节点
## 在节点位置放一个灵魂营火物品的 item_display（只绕 Y 轴旋转），开启 Glowing 轮廓与名称。
##
$setblock $(x) $(y) $(z) soul_campfire[lit=true] replace
$execute positioned $(x) $(y) $(z) run particle minecraft:end_rod ~ ~1 ~ 0.2 0.4 0.2 0.05 24 normal
$execute positioned $(x) $(y) $(z) align xyz run summon minecraft:item_display ~0.5 ~1.5 ~0.5 {Tags:["hide.node_glow"],item:{id:"minecraft:soul_campfire",count:1},Glowing:1b,brightness:{sky:15,block:15},billboard:"vertical",CustomName:{text:"节点",color:"yellow"},CustomNameVisible:1b}