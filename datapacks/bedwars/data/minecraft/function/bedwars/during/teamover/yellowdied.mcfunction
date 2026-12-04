##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
##scoreboard players set §c红§8　§r红队:§a✓ bw.info 10
##scoreboard players set §9蓝§8　§r蓝队:§a✓ bw.info 9
##scoreboard players set §a绿§8　§r绿队:§a✓ bw.info 8
##scoreboard players set §e黄§8　§r黄队:§a✓ bw.info 7
scoreboard players display name bw.yellow bw.info "§e黄§8 §r黄队: §c§l✗"
tellraw @a[tag=bw.player] ["\n§r§l团灭 > §e黄队§c已被淘汰！\n"]
scoreboard players reset bw.yellow state
scoreboard players reset bd.yellow state
# setblock -305 31 1642 red_bed[facing=north]
# setblock -305 31 1641 red_bed[facing=north,part=head]
##✓✗✖❁


# 床方块按当前地图的定点配置移除（不依赖固定坐标）
execute if data storage bedwars:points current.beds.yellow run function bedwars/resets/beds/remove with storage bedwars:points current.beds.yellow