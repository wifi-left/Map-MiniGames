# 每次 clear 1 发匹配类型子弹；背包耗尽时提前结束
execute if score #gun.reload.remain temp matches ..0 run return 0
scoreboard players set #gun.reload.one temp 0
execute if score #gun.reload.btype temp matches 1 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:1}}] 1
execute if score #gun.reload.btype temp matches 2 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:2}}] 1
execute if score #gun.reload.btype temp matches 3 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:3}}] 1
execute if score #gun.reload.btype temp matches 4 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:4}}] 1
execute if score #gun.reload.btype temp matches 5 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:5}}] 1
execute if score #gun.reload.btype temp matches 6 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:6}}] 1
execute if score #gun.reload.btype temp matches 7 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:7}}] 1
execute if score #gun.reload.btype temp matches 8 store result score #gun.reload.one temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:8}}] 1
execute if score #gun.reload.one temp matches ..0 run return 0
scoreboard players add #gun.reload.got temp 1
scoreboard players remove #gun.reload.remain temp 1
execute if score #gun.reload.remain temp matches 1.. run function gun:reload/clear_one_loop
return 1
