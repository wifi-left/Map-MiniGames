##
## 躲猫猫：准备阶段高亮一个启用节点
## 在节点位置放一个与节点方块相同的 block_display（灵魂营火），开启 Glowing 轮廓。
##
$setblock $(x) $(y) $(z) soul_campfire[lit=true] replace
$execute positioned $(x) $(y) $(z) run particle minecraft:end_rod ~ ~1 ~ 0.2 0.4 0.2 0.05 24 normal
$execute positioned $(x) $(y) $(z) align xyz run summon minecraft:block_display ~ ~ ~ {Tags:["hide.node_glow"],block_state:{id:"minecraft:soul_campfire",properties:{"lit":false}},Glowing:1b,brightness:{sky:15,block:15}}