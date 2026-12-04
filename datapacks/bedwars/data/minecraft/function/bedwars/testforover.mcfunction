##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
function minecraft:bedwars/totalpeople
# Team Over（只有本局启用过的队伍才会有 state；未启用的队伍不会触发）

execute if score bw.state state matches 1..5 if score bw.green state matches 1.. unless score bw.green tick matches 1.. run function minecraft:bedwars/during/teamover/greendied
execute if score bw.state state matches 1..5 if score bw.blue state matches 1.. unless score bw.blue tick matches 1.. run function minecraft:bedwars/during/teamover/bluedied
execute if score bw.state state matches 1..5 if score bw.yellow state matches 1.. unless score bw.yellow tick matches 1.. run function minecraft:bedwars/during/teamover/yellowdied
execute if score bw.state state matches 1..5 if score bw.red state matches 1.. unless score bw.red tick matches 1.. run function minecraft:bedwars/during/teamover/reddied
execute if score bw.state state matches 1..5 if score bw.orange state matches 1.. unless score bw.orange tick matches 1.. run function minecraft:bedwars/during/teamover/orangedied
execute if score bw.state state matches 1..5 if score bw.black state matches 1.. unless score bw.black tick matches 1.. run function minecraft:bedwars/during/teamover/blackdied
execute if score bw.state state matches 1..5 if score bw.white state matches 1.. unless score bw.white tick matches 1.. run function minecraft:bedwars/during/teamover/whitedied
execute if score bw.state state matches 1..5 if score bw.pink state matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/teamover/pinkdied

# Win（本队有玩家，且所有其它队伍都没有玩家）

execute if score bw.state state matches 1..5 if score bw.green state matches 1.. if score bw.green tick matches 1.. unless score bw.red tick matches 1.. unless score bw.yellow tick matches 1.. unless score bw.blue tick matches 1.. unless score bw.orange tick matches 1.. unless score bw.black tick matches 1.. unless score bw.white tick matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/win/green
execute if score bw.state state matches 1..5 if score bw.red state matches 1.. if score bw.red tick matches 1.. unless score bw.green tick matches 1.. unless score bw.yellow tick matches 1.. unless score bw.blue tick matches 1.. unless score bw.orange tick matches 1.. unless score bw.black tick matches 1.. unless score bw.white tick matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/win/red
execute if score bw.state state matches 1..5 if score bw.blue state matches 1.. if score bw.blue tick matches 1.. unless score bw.red tick matches 1.. unless score bw.yellow tick matches 1.. unless score bw.green tick matches 1.. unless score bw.orange tick matches 1.. unless score bw.black tick matches 1.. unless score bw.white tick matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/win/blue
execute if score bw.state state matches 1..5 if score bw.yellow state matches 1.. if score bw.yellow tick matches 1.. unless score bw.red tick matches 1.. unless score bw.green tick matches 1.. unless score bw.blue tick matches 1.. unless score bw.orange tick matches 1.. unless score bw.black tick matches 1.. unless score bw.white tick matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/win/yellow
execute if score bw.state state matches 1..5 if score bw.orange state matches 1.. if score bw.orange tick matches 1.. unless score bw.red tick matches 1.. unless score bw.green tick matches 1.. unless score bw.blue tick matches 1.. unless score bw.yellow tick matches 1.. unless score bw.black tick matches 1.. unless score bw.white tick matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/win/orange
execute if score bw.state state matches 1..5 if score bw.black state matches 1.. if score bw.black tick matches 1.. unless score bw.red tick matches 1.. unless score bw.green tick matches 1.. unless score bw.blue tick matches 1.. unless score bw.yellow tick matches 1.. unless score bw.orange tick matches 1.. unless score bw.white tick matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/win/black
execute if score bw.state state matches 1..5 if score bw.white state matches 1.. if score bw.white tick matches 1.. unless score bw.red tick matches 1.. unless score bw.green tick matches 1.. unless score bw.blue tick matches 1.. unless score bw.yellow tick matches 1.. unless score bw.orange tick matches 1.. unless score bw.black tick matches 1.. unless score bw.pink tick matches 1.. run function minecraft:bedwars/during/win/white
execute if score bw.state state matches 1..5 if score bw.pink state matches 1.. if score bw.pink tick matches 1.. unless score bw.red tick matches 1.. unless score bw.green tick matches 1.. unless score bw.blue tick matches 1.. unless score bw.yellow tick matches 1.. unless score bw.orange tick matches 1.. unless score bw.black tick matches 1.. unless score bw.white tick matches 1.. run function minecraft:bedwars/during/win/pink

execute if score bw.state state matches 1..5 if score bw.total tick matches ..1 run function bedwars/after/over
