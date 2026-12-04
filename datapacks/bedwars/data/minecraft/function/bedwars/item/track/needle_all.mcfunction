# 由 second_game 在“主手/副手”检测到追踪指南针时调用
# 只更新主手/副手那一份的指针目标（背包里的不更新指针）
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"red"}] run function minecraft:bedwars/item/track/needle {team:"red",slot:"weapon.mainhand",name:"红队",color:"red"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"red"}] run function minecraft:bedwars/item/track/needle {team:"red",slot:"weapon.offhand",name:"红队",color:"red"}
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"blue"}] run function minecraft:bedwars/item/track/needle {team:"blue",slot:"weapon.mainhand",name:"蓝队",color:"blue"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"blue"}] run function minecraft:bedwars/item/track/needle {team:"blue",slot:"weapon.offhand",name:"蓝队",color:"blue"}
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"yellow"}] run function minecraft:bedwars/item/track/needle {team:"yellow",slot:"weapon.mainhand",name:"黄队",color:"yellow"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"yellow"}] run function minecraft:bedwars/item/track/needle {team:"yellow",slot:"weapon.offhand",name:"黄队",color:"yellow"}
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"green"}] run function minecraft:bedwars/item/track/needle {team:"green",slot:"weapon.mainhand",name:"绿队",color:"green"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"green"}] run function minecraft:bedwars/item/track/needle {team:"green",slot:"weapon.offhand",name:"绿队",color:"green"}
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"orange"}] run function minecraft:bedwars/item/track/needle {team:"orange",slot:"weapon.mainhand",name:"橙队",color:"gold"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"orange"}] run function minecraft:bedwars/item/track/needle {team:"orange",slot:"weapon.offhand",name:"橙队",color:"gold"}
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"black"}] run function minecraft:bedwars/item/track/needle {team:"black",slot:"weapon.mainhand",name:"黑队",color:"black"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"black"}] run function minecraft:bedwars/item/track/needle {team:"black",slot:"weapon.offhand",name:"黑队",color:"black"}
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"white"}] run function minecraft:bedwars/item/track/needle {team:"white",slot:"weapon.mainhand",name:"白队",color:"white"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"white"}] run function minecraft:bedwars/item/track/needle {team:"white",slot:"weapon.offhand",name:"白队",color:"white"}
execute if items entity @s weapon.mainhand compass[custom_data~{bw_track:"pink"}] run function minecraft:bedwars/item/track/needle {team:"pink",slot:"weapon.mainhand",name:"粉队",color:"light_purple"}
execute if items entity @s weapon.offhand compass[custom_data~{bw_track:"pink"}] run function minecraft:bedwars/item/track/needle {team:"pink",slot:"weapon.offhand",name:"粉队",color:"light_purple"}
