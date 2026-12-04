# 在追溯指针 dialog 里选了队伍（执行者 = 玩家）
# 对话框按钮发的是 /trigger bw.track.pick set N：1 红 / 2 蓝 / 3 黄 / 4 绿 / 5 橙 / 6 黑 / 7 白 / 8 粉
execute unless entity @s[tag=bw.player] run scoreboard players reset @s bw.track.pick
execute unless entity @s[tag=bw.player] run return 0
execute if entity @s[gamemode=spectator] run scoreboard players reset @s bw.track.pick
execute if entity @s[gamemode=spectator] run return 0
execute unless score @s bw.track.pick matches 1..8 run return 0

# 检查所选队伍是否有效（bw.board 只在本 tick 临时使用：1=有效，0=没有存活玩家，2=自己所在队伍）
scoreboard players set @s bw.board 0

# 2 = 选了自己所在的队伍
execute if score @s bw.track.pick matches 1 if entity @s[team=bw.red] run scoreboard players set @s bw.board 2
execute if score @s bw.track.pick matches 2 if entity @s[team=bw.blue] run scoreboard players set @s bw.board 2
execute if score @s bw.track.pick matches 3 if entity @s[team=bw.yellow] run scoreboard players set @s bw.board 2
execute if score @s bw.track.pick matches 4 if entity @s[team=bw.green] run scoreboard players set @s bw.board 2
execute if score @s bw.track.pick matches 5 if entity @s[team=bw.orange] run scoreboard players set @s bw.board 2
execute if score @s bw.track.pick matches 6 if entity @s[team=bw.black] run scoreboard players set @s bw.board 2
execute if score @s bw.track.pick matches 7 if entity @s[team=bw.white] run scoreboard players set @s bw.board 2
execute if score @s bw.track.pick matches 8 if entity @s[team=bw.pink] run scoreboard players set @s bw.board 2

# 1 = 该队有“除自己以外”的存活玩家
tag @s add bw.track.self
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 1 if entity @a[team=bw.red,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 2 if entity @a[team=bw.blue,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 3 if entity @a[team=bw.yellow,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 4 if entity @a[team=bw.green,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 5 if entity @a[team=bw.orange,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 6 if entity @a[team=bw.black,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 7 if entity @a[team=bw.white,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
execute if score @s bw.board matches 0 if score @s bw.track.pick matches 8 if entity @a[team=bw.pink,tag=bw.play,tag=!bw.track.self] run scoreboard players set @s bw.board 1
tag @s remove bw.track.self

# 无效：提示并保留选择器（可以重新右键选择，不消耗）
execute if score @s bw.board matches 2 run title @s actionbar ["§c不能追踪自己所在的队伍，请重新选择"]
execute if score @s bw.board matches 2 run tellraw @s ["§c不能追踪自己所在的队伍，追踪无效；选择器已保留，请重新选择。"]
execute if score @s bw.board matches 0 run title @s actionbar ["§c该队伍没有存活玩家，请重新选择"]
execute if score @s bw.board matches 0 run tellraw @s ["§c所选队伍没有存活玩家，追踪无效；选择器已保留，请重新选择。"]
execute unless score @s bw.board matches 1 run playsound minecraft:entity.villager.no player @s ~ ~ ~ 1 1 1

# 有效：收掉选择器（手持 + 地上的掉落物），再发对应队伍的追踪指南针
execute if score @s bw.board matches 1 run clear @s *[custom_data~{bw_track_select:true}]
execute if score @s bw.board matches 1 run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{bw_track_select:true}}}}]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 1 run function minecraft:bedwars/item/give_track {team:"red",name:"红队",color:"red"}
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 2 run function minecraft:bedwars/item/give_track {team:"blue",name:"蓝队",color:"blue"}
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 3 run function minecraft:bedwars/item/give_track {team:"yellow",name:"黄队",color:"yellow"}
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 4 run function minecraft:bedwars/item/give_track {team:"green",name:"绿队",color:"green"}
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 5 run function minecraft:bedwars/item/give_track {team:"orange",name:"橙队",color:"gold"}
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 6 run function minecraft:bedwars/item/give_track {team:"black",name:"黑队",color:"black"}
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 7 run function minecraft:bedwars/item/give_track {team:"white",name:"白队",color:"white"}
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 8 run function minecraft:bedwars/item/give_track {team:"pink",name:"粉队",color:"light_purple"}

execute if score @s bw.board matches 1 if score @s bw.track.pick matches 1 run title @s actionbar ["§7已选定追踪：§c红队"]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 2 run title @s actionbar ["§7已选定追踪：§9蓝队"]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 3 run title @s actionbar ["§7已选定追踪：§e黄队"]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 4 run title @s actionbar ["§7已选定追踪：§a绿队"]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 5 run title @s actionbar ["§7已选定追踪：§6橙队"]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 6 run title @s actionbar ["§7已选定追踪：§0黑队"]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 7 run title @s actionbar ["§7已选定追踪：§f白队"]
execute if score @s bw.board matches 1 if score @s bw.track.pick matches 8 run title @s actionbar ["§7已选定追踪：§d粉队"]
execute if score @s bw.board matches 1 run playsound ui.button.click player @s ~ ~ ~ 1 1 1

scoreboard players reset @s bw.board
scoreboard players reset @s bw.track.pick
