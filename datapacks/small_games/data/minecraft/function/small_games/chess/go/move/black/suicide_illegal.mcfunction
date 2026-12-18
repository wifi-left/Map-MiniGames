##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
setblock ~ ~ ~ glass
setblock ~ 115 ~ orange_wool
tellraw @a[tag=chess.black] ["§c禁着点：落子后己方棋块没有气（禁自杀）。"]
playsound block.anvil.land player @a[tag=chess.black] ~ ~ ~ 1 1 0
function small_games/chess/go/things/black
