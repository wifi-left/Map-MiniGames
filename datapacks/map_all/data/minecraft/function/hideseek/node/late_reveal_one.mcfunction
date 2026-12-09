##
## 躲猫猫：高亮一个已启用节点（block_display 轮廓，不点亮节点）
##
$execute positioned $(x) $(y) $(z) align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["hide.node_glow"],block_state:{id:"minecraft:soul_campfire",properties:{"lit":false}},Glowing:1b,brightness:{sky:15,block:15}}
