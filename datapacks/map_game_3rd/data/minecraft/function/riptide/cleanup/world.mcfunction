##
## 激流回旋：清理场地掉落物/三叉戟并恢复起点玻璃等待围墙（静态场景，不做 clone）
##
execute in parkourworld run kill @e[type=item,x=514,y=-64,z=-236,dx=255,dy=36,dz=255]
execute in parkourworld run kill @e[type=trident,x=514,y=-64,z=-236,dx=255,dy=36,dz=255]
execute in parkourworld run fill 640 -41 -1 640 -47 9 glass replace air
execute in parkourworld run fill 643 -47 9 643 -41 -1 glass replace air
