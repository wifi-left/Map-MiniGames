##
## 掉落：清理游玩区域掉落物，并用 fill 把水池区域统一回填为水
##
execute in minecraft:overworld run kill @e[type=item,x=-383,y=-60,z=349,dx=32,dy=80,dz=32]
execute in minecraft:overworld run fill -377 -59 355 -357 -59 375 minecraft:water
