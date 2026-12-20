##
## 工坊大师：调试——强制结束当前波次并进入过渡
##
execute unless score workshop.state state matches 3 run return run tellraw @a ["§c[工坊大师调试] 当前不在波次进行中（state=",{"score":{"name":"workshop.state","objective":"state"}},"）。"]
tellraw @a ["§e[工坊大师调试] 强制结束当前波次。"]
function workshop/wave/end
