##
## 蓝图筑造：调试——强制结束当前波次并进入过渡
##
execute unless score blueprint.state state matches 3 run return run tellraw @s ["§c[蓝图筑造调试] 当前不在波次进行中（state=",{"score":{"name":"blueprint.state","objective":"state"}},"）。"]
tellraw @a ["§e[蓝图筑造调试] 强制结束当前波次。"]
function blueprint/wave/end
