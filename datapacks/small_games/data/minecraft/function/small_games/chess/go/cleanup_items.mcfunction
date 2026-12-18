##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 清理玩家丢弃的围棋道具掉落物
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{chess_go:1}}}}]
execute as @a[team=chestgame] at @s run kill @e[type=item,distance=0..15]
