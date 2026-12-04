##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
scoreboard players display name bw.black bw.info "§0黑§8 §r黑队: §c§l✗"
tellraw @a[tag=bw.player] ["\n§r§l团灭 > §0黑队§c已被淘汰！\n"]
scoreboard players reset bw.black state
scoreboard players reset bd.black state
# 床方块按当前地图的定点配置移除（不依赖固定坐标）
execute if data storage bedwars:points current.beds.black run function bedwars/resets/beds/remove with storage bedwars:points current.beds.black
