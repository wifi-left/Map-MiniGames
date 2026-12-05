# 起床战争：公共重置 API 的集中区域配置表
# 以后改游戏区域大小 / 维度位置，只需要改下面这一行 game
# game = 游戏区域（先清成空气的区域；不在粘贴区域的部分会保持空气）
data modify storage utils:reset game set value {dimension:"minecraft:overworld",min:[-492,-64,1521],max:[-116,120,1899]}

# 每张地图只写快照源区域、粘贴目标角、点位函数与收尾函数
# copy.source_min/source_max 是 airworld 里的快照区域，dest_min 是粘贴到游戏区域的角
data modify storage utils:reset maps.mogu set value {display:"Mogu Island",copy:{source_dimension:"minecraft:airworld",source_min:[-573,77,121],source_max:[-397,149,299],dest_dimension:"minecraft:overworld",dest_min:[-392,0,1621]},setup:"bedwars/resets/points/build",on_step:"bedwars/resets/on_step",on_finish:"bedwars/resets/resetover"}
data modify storage utils:reset maps.unnamed set value {display:"混乱纪元",copy:{source_dimension:"minecraft:airworld",source_min:[-919,1,303],source_max:[-573,100,649],dest_dimension:"minecraft:overworld",dest_min:[-477,0,1537]},setup:"bedwars/resets/points/build",on_step:"bedwars/resets/on_step",on_finish:"bedwars/resets/resetover"}
data modify storage utils:reset maps.space set value {display:"奇怪的环保太空船",copy:{source_dimension:"minecraft:airworld",source_min:[-573,153,121],source_max:[-397,225,299],dest_dimension:"minecraft:overworld",dest_min:[-392,0,1621]},setup:"bedwars/resets/points/build",on_step:"bedwars/resets/on_step",on_finish:"bedwars/resets/resetover"}
data modify storage utils:reset maps.special1 set value {display:"迷途岛",copy:{source_dimension:"minecraft:airworld",source_min:[-573,227,121],source_max:[-397,280,299],dest_dimension:"minecraft:overworld",dest_min:[-392,13,1621]},setup:"bedwars/resets/points/build",on_step:"bedwars/resets/on_step",on_finish:"bedwars/resets/resetover"}
data modify storage utils:reset maps.glassworld set value {display:"Glass World",copy:{source_dimension:"minecraft:airworld",source_min:[-753,3,121],source_max:[-577,32,299],dest_dimension:"minecraft:overworld",dest_min:[-392,13,1621]},setup:"bedwars/resets/points/build",on_step:"bedwars/resets/on_step",on_finish:"bedwars/resets/resetover"}
data modify storage utils:reset maps.siheyuan set value {display:"四合院",copy:{source_dimension:"minecraft:airworld",source_min:[-753,90,121],source_max:[-577,142,299],dest_dimension:"minecraft:overworld",dest_min:[-392,9,1621]},setup:"bedwars/resets/points/build",on_step:"bedwars/resets/on_step",on_finish:"bedwars/resets/resetover"}
data modify storage utils:reset maps.shenjing set value {display:"樱花木船",copy:{source_dimension:"minecraft:airworld",source_min:[-753,153,121],source_max:[-577,211,299],dest_dimension:"minecraft:overworld",dest_min:[-392,1,1621]},setup:"bedwars/resets/points/build",on_step:"bedwars/resets/on_step",on_finish:"bedwars/resets/resetover"}
