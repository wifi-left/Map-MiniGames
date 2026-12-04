##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 

scoreboard players display name bw.blue bw.info "§9蓝§8 §r蓝队: §c§l✗"
# scoreboard players set §9蓝§8　§r蓝队:§c§l✗ bw.info 9
##execute as @a[tag=bw.player] at @s run playsound entity.ender_dragon.growl player @s ~ ~ ~ 1 1 1
tellraw @a[tag=bw.player] ["\n§r§l团灭 > §9蓝队§c已被淘汰！\n"]
# setblock -371 31 1710 yellow_bed[facing=west]
# setblock -372 31 1710 yellow_bed[facing=west,part=head]
# setblock -305 31 1642 red_bed[facing=north]
# setblock -305 31 1641 red_bed[facing=north,part=head]
# setblock -237 31 1708 air
# setblock -236 31 1708 air
scoreboard players reset bw.blue state
scoreboard players reset bd.blue state
##✓✗✖❁


# 床方块按当前地图的定点配置移除（不依赖固定坐标）
execute if data storage bedwars:points current.beds.blue run function bedwars/resets/beds/remove with storage bedwars:points current.beds.blue