##
## 阳光守卫战：定向塔攻击触发时水平面向目标（仅旋转展示模型 left_rotation，不改数值）
## 执行上下文：位于装置 marker 所在位置（execute at @s），且旋转视角已朝向目标（facing ... eyes）
## 四元数：[0, -sin(Y/2), 0, cos(Y/2)]（Y 为 MC 朝向弧度角，使模型初始正面 +z 旋至目标方向）
##
execute in minecraft:overworld unless entity @e[type=marker,tag=sunward.aim_helper,limit=1] run summon minecraft:marker -648 -64 34 {Tags:["sunward.aim_helper"],NoGravity:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b}
tp @e[type=marker,tag=sunward.aim_helper,limit=1] ~ ~ ~ ~ ~
execute store result storage sunward:tmp aim_deg float 1 run data get entity @e[type=marker,tag=sunward.aim_helper,limit=1] Rotation[0]
execute as @e[type=item_display,tag=sunward.device.disp,distance=..2,sort=nearest,limit=1] unless data entity @s {interpolation_duration:3} run data modify entity @s interpolation_duration set value 3
execute store result entity @e[type=item_display,tag=sunward.device.disp,distance=..2,sort=nearest,limit=1] transformation.left_rotation[1] float 0.000001 run compute default float {type:"sin",input:{type:"mul",inputs:[{type:"storage",storage:"sunward:tmp",path:"aim_deg"},{type:"constant",value:-0.0087266465}]}} 1000000
execute store result entity @e[type=item_display,tag=sunward.device.disp,distance=..2,sort=nearest,limit=1] transformation.left_rotation[3] float 0.000001 run compute default float {type:"cos",input:{type:"mul",inputs:[{type:"storage",storage:"sunward:tmp",path:"aim_deg"},{type:"constant",value:-0.0087266465}]}} 1000000
