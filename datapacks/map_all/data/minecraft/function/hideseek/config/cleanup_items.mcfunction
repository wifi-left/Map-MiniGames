##
## 躲猫猫：只清理本图 play_rect 内的残留实体
## （掉落物 / 箭 / 雪球 / 喷溅药水 / 滞留药水 / 经验球）
## forceload 已开，区块是加载的；只按本图矩形清理，不碰区域外。
##
# 庄园之歌：390..545 / -428..-301
execute if score hideseek.settings.map board matches 1 in overworld positioned 390 -64 -428 run kill @e[type=item,dx=155,dy=400,dz=127]
execute if score hideseek.settings.map board matches 1 in overworld positioned 390 -64 -428 run kill @e[type=arrow,dx=155,dy=400,dz=127]
execute if score hideseek.settings.map board matches 1 in overworld positioned 390 -64 -428 run kill @e[type=snowball,dx=155,dy=400,dz=127]
execute if score hideseek.settings.map board matches 1 in overworld positioned 390 -64 -428 run kill @e[type=splash_potion,dx=155,dy=400,dz=127]
execute if score hideseek.settings.map board matches 1 in overworld positioned 390 -64 -428 run kill @e[type=lingering_potion,dx=155,dy=400,dz=127]
execute if score hideseek.settings.map board matches 1 in overworld positioned 390 -64 -428 run kill @e[type=experience_orb,dx=155,dy=400,dz=127]
# 洞窟之家：318..464 / -640..-496
execute if score hideseek.settings.map board matches 2 in overworld positioned 318 -64 -640 run kill @e[type=item,dx=146,dy=400,dz=144]
execute if score hideseek.settings.map board matches 2 in overworld positioned 318 -64 -640 run kill @e[type=arrow,dx=146,dy=400,dz=144]
execute if score hideseek.settings.map board matches 2 in overworld positioned 318 -64 -640 run kill @e[type=snowball,dx=146,dy=400,dz=144]
execute if score hideseek.settings.map board matches 2 in overworld positioned 318 -64 -640 run kill @e[type=splash_potion,dx=146,dy=400,dz=144]
execute if score hideseek.settings.map board matches 2 in overworld positioned 318 -64 -640 run kill @e[type=lingering_potion,dx=146,dy=400,dz=144]
execute if score hideseek.settings.map board matches 2 in overworld positioned 318 -64 -640 run kill @e[type=experience_orb,dx=146,dy=400,dz=144]
# 雪山：170..305 / -618..-478
execute if score hideseek.settings.map board matches 3 in overworld positioned 170 -64 -618 run kill @e[type=item,dx=135,dy=400,dz=140]
execute if score hideseek.settings.map board matches 3 in overworld positioned 170 -64 -618 run kill @e[type=arrow,dx=135,dy=400,dz=140]
execute if score hideseek.settings.map board matches 3 in overworld positioned 170 -64 -618 run kill @e[type=snowball,dx=135,dy=400,dz=140]
execute if score hideseek.settings.map board matches 3 in overworld positioned 170 -64 -618 run kill @e[type=splash_potion,dx=135,dy=400,dz=140]
execute if score hideseek.settings.map board matches 3 in overworld positioned 170 -64 -618 run kill @e[type=lingering_potion,dx=135,dy=400,dz=140]
execute if score hideseek.settings.map board matches 3 in overworld positioned 170 -64 -618 run kill @e[type=experience_orb,dx=135,dy=400,dz=140]
