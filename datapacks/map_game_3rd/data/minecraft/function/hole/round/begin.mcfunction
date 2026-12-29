##
## 洞洞墙：按当前 hole.round 初始化一轮（不增加轮次；也供调试设置轮次使用）
##
function minecraft:hole/round/gen_shape
scoreboard players set hole.temp.active board 0
scoreboard players set hole.temp.left board 0
function minecraft:hole/round/set_speed
function minecraft:hole/speed/apply
function minecraft:hole/wall/build_current
title @a[team=hole] title {"text":"找洞穿过墙！","color":"aqua","bold":true}
title @a[team=hole] subtitle [{"text":"第 ","color":"yellow"},{"score":{"name":"hole.round","objective":"board"},"color":"gold"},{"text":" 轮 · 速度 ","color":"yellow"},{"nbt":"hud.speed","storage":"minecraft:hole","interpret":true,"color":"yellow"},{"text":" 格/秒","color":"yellow"}]
execute as @a[tag=hole.play,gamemode=adventure] at @s run playsound entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2
