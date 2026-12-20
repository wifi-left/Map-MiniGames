##
## 兽圈争霸：阶段一兽圈区域越界检查（直接硬编码边界，不使用 macros）
##
execute as @e[tag=ranch.mob,tag=!ranch.mob.caught] at @s unless entity @s[x=-575,y=-64,z=597,dx=73,dy=16,dz=36] run function minecraft:ranch/mob/clamp_field
