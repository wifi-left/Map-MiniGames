##
## 节奏回响：调试——立即进入整场结算（复用 rhythm/over/over）
##
execute if score rhythm.state state matches 100 run return run tellraw @s ["§e[节奏回响调试] 已经处于结算阶段（state=100）。"]
execute unless score rhythm.state state matches 1..99 run return run tellraw @s ["§c[节奏回响调试] 当前未开局（state=",{"score":{"name":"rhythm.state","objective":"state"}},"），无需结算。"]
function minecraft:rhythm/over/over
tellraw @s ["§a[节奏回响调试] 已强制进入结算。"]
