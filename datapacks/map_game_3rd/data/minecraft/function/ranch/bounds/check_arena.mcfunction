##
## 兽圈争霸：阶段二竞技场越界检查（直接硬编码边界，不使用 macros）
##
execute as @e[tag=ranch.mob,tag=ranch.mob.p2] at @s unless entity @s[x=-557,y=-64,z=529,dx=53,dy=13,dz=53] run function minecraft:ranch/mob/clamp_arena
