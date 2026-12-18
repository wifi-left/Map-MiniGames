##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
tellraw @a[tag=chess.black] ["§c劫争禁着点：本回合不能立即回提，请下在其他位置或停一手。"]
playsound block.anvil.land player @a[tag=chess.black] ~ ~ ~ 1 1 0
function small_games/chess/go/things/black
