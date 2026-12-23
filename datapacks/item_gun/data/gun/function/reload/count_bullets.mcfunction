# 清点背包中与枪械 bullet_type 匹配的子弹（clear 0 只统计不消耗）
# 不依赖 macro：枚举支持的子弹类型 1..8
scoreboard players set #gun.reload.btype temp 0
execute in overworld store result score #gun.reload.btype temp run data get block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data".gun_data.bullet_type
scoreboard players set #gun.reload.avail temp 0
execute if score #gun.reload.btype temp matches 1 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:1}}] 0
execute if score #gun.reload.btype temp matches 2 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:2}}] 0
execute if score #gun.reload.btype temp matches 3 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:3}}] 0
execute if score #gun.reload.btype temp matches 4 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:4}}] 0
execute if score #gun.reload.btype temp matches 5 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:5}}] 0
execute if score #gun.reload.btype temp matches 6 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:6}}] 0
execute if score #gun.reload.btype temp matches 7 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:7}}] 0
execute if score #gun.reload.btype temp matches 8 store result score #gun.reload.avail temp run clear @s *[custom_data~{gun_data:{is_bullet:true,type:8}}] 0
return 1
