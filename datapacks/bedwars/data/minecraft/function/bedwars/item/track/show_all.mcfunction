# 由 second_game 在“主手/副手”检测到追踪指南针时调用
# 8 队分别更新行动栏（只在主手/副手生效；背包里的不显示）
execute if items entity @s weapon.* compass[custom_data~{bw_track:"red"}] run function minecraft:bedwars/item/track/show {team:"red",label:"§c红队"}
execute if items entity @s weapon.* compass[custom_data~{bw_track:"blue"}] run function minecraft:bedwars/item/track/show {team:"blue",label:"§9蓝队"}
execute if items entity @s weapon.* compass[custom_data~{bw_track:"yellow"}] run function minecraft:bedwars/item/track/show {team:"yellow",label:"§e黄队"}
execute if items entity @s weapon.* compass[custom_data~{bw_track:"green"}] run function minecraft:bedwars/item/track/show {team:"green",label:"§a绿队"}
execute if items entity @s weapon.* compass[custom_data~{bw_track:"orange"}] run function minecraft:bedwars/item/track/show {team:"orange",label:"§6橙队"}
execute if items entity @s weapon.* compass[custom_data~{bw_track:"black"}] run function minecraft:bedwars/item/track/show {team:"black",label:"§0黑队"}
execute if items entity @s weapon.* compass[custom_data~{bw_track:"white"}] run function minecraft:bedwars/item/track/show {team:"white",label:"§f白队"}
execute if items entity @s weapon.* compass[custom_data~{bw_track:"pink"}] run function minecraft:bedwars/item/track/show {team:"pink",label:"§d粉队"}
