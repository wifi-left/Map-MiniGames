##
## 躲猫猫：高亮一个已启用节点（灵魂营火 item_display，不点亮节点）
## 该位置已有高亮则跳过，避免重复生成。
##
$execute positioned $(x) $(y) $(z) if entity @e[tag=hide.node_glow,distance=..3] run return 0
$execute positioned $(x) $(y) $(z) align xyz run summon minecraft:item_display ~0.5 ~1.5 ~0.5 {Tags:["hide.node_glow"],item:{id:"minecraft:soul_campfire",count:1},Glowing:1b,brightness:{sky:15,block:15},billboard:"vertical",CustomName:{text:"节点",color:"yellow"},CustomNameVisible:1b}
