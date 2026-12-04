##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players display name bw.white bw.info "§f白§8 §r白队: §c§l✗"
tellraw @a[tag=bw.player] ["\n§r§l团灭 > §f白队§c已被淘汰！\n"]
scoreboard players reset bw.white state
scoreboard players reset bd.white state
# 床方块按当前地图的定点配置移除（不依赖固定坐标）
execute if data storage bedwars:points current.beds.white run function bedwars/resets/beds/remove with storage bedwars:points current.beds.white
