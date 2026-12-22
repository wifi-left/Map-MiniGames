# 蹴鞠：根据箭矢当前位置与上一 tick 轨迹判断是否进入球门范围（铁傀儡实际碰撞盒 1.4×2.7，仅留 0.15 余量）
tag @s remove cuju.goalhit.red
tag @s remove cuju.goalhit.blue
# 红队球门（z=-222，三只铁傀儡：高1/低/高2）
execute if entity @s[x=974.15,y=-55.1,z=-222.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.red
execute if entity @s[x=984.15,y=-56.1,z=-222.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.red
execute if entity @s[x=994.15,y=-55.1,z=-222.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.red
# 蓝队球门（z=-124，三只铁傀儡：高1/低/高2）
execute if entity @s[x=994.15,y=-55.1,z=-124.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.blue
execute if entity @s[x=984.15,y=-56.1,z=-124.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.blue
execute if entity @s[x=974.15,y=-55.1,z=-124.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.blue
# 上一 tick 轨迹标记也按同一碰撞盒检查，避免高速箭矢跳过
execute if entity @e[type=marker,tag=cuju.arrow.trail,x=974.15,y=-55.1,z=-222.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.red
execute if entity @e[type=marker,tag=cuju.arrow.trail,x=984.15,y=-56.1,z=-222.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.red
execute if entity @e[type=marker,tag=cuju.arrow.trail,x=994.15,y=-55.1,z=-222.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.red
execute if entity @e[type=marker,tag=cuju.arrow.trail,x=994.15,y=-55.1,z=-124.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.blue
execute if entity @e[type=marker,tag=cuju.arrow.trail,x=984.15,y=-56.1,z=-124.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.blue
execute if entity @e[type=marker,tag=cuju.arrow.trail,x=974.15,y=-55.1,z=-124.85,dx=1.7,dy=2.9,dz=1.7] run tag @s add cuju.goalhit.blue