##
## 洞洞墙：清理墙体全部实体与掉落物（静态场地，不做 clone）
##
function minecraft:hole/wall/clear
execute in minecraft:overworld run kill @e[type=item,x=-740,y=-60,z=245,dx=30,dy=25,dz=50]
