##
## 盲盒拍卖会：在展台中心 (-452.0, -59.0, 389.0) 周围布置展示实体
## 方块/物品展示实体定位在方块角坐标；文本展示实体不使用 .0，而是与展台中心对齐到 .5 坐标。
##
execute in minecraft:overworld run kill @e[tag=auction.display]

# 标题
execute in minecraft:overworld run summon minecraft:text_display -451.5 -52.5 389.5 {Tags:["auction.display","auction.display.title"],billboard:"center",alignment:"center",see_through:false,text:"§6§l盲盒拍卖会"}
# 类别线索
execute in minecraft:overworld run summon minecraft:text_display -451.5 -53.5 389.5 {Tags:["auction.display","auction.display.category"],billboard:"center",alignment:"center",see_through:false,text:"§7类别线索：§8？？？"}
# 稀有度标签
execute in minecraft:overworld run summon minecraft:text_display -451.5 -54.5 389.5 {Tags:["auction.display","auction.display.rarity"],billboard:"center",alignment:"center",see_through:false,text:"§7稀有度标签：§8？？？"}
# 当前价
execute in minecraft:overworld run summon minecraft:text_display -451.5 -55.5 389.5 {Tags:["auction.display","auction.display.price"],billboard:"center",alignment:"center",see_through:false,text:"§6当前价：0 金币"}
# 最高出价者
execute in minecraft:overworld run summon minecraft:text_display -451.5 -56.5 389.5 {Tags:["auction.display","auction.display.high"],billboard:"center",alignment:"center",see_through:false,text:"§7最高出价者：暂无"}
# 轮到谁 / 剩余时间
execute in minecraft:overworld run summon minecraft:text_display -451.5 -57.5 389.5 {Tags:["auction.display","auction.display.turn"],billboard:"center",alignment:"center",see_through:false,text:"§7等待开始"}
# 盲盒外观 / 揭晓物品（item_display）
execute in minecraft:overworld run summon minecraft:item_display -452.0 -59.0 389.0 {Tags:["auction.display","auction.display.box"],item:{id:"minecraft:gray_shulker_box",count:1},item_display:"fixed",billboard:"fixed",transformation:{translation:[0.5f,0.5f,0.5f],left_rotation:[0f,0f,0f,1f],scale:[1.5f,1.5f,1.5f],right_rotation:[0f,0f,0f,1f]}}
# 成交/流拍状态
execute in minecraft:overworld run summon minecraft:text_display -451.5 -60.5 389.5 {Tags:["auction.display","auction.display.status"],billboard:"center",alignment:"center",see_through:false,text:"§7正在准备展示台……"}
