##
## 阳光守卫战：路线 r2e 路点目标（按 data.sunward.zwp 写入 data.sunward.tx/ty/tz，单位千分之一格）
##
execute store result score #sunward.d.zwp temp run data get entity @s data.sunward.zwp
execute if score #sunward.d.zwp temp matches 0 run data modify entity @s data.sunward.tx set value -647500
execute if score #sunward.d.zwp temp matches 0 run data modify entity @s data.sunward.ty set value -48000
execute if score #sunward.d.zwp temp matches 0 run data modify entity @s data.sunward.tz set value 49500
execute if score #sunward.d.zwp temp matches 1 run data modify entity @s data.sunward.tx set value -626500
execute if score #sunward.d.zwp temp matches 1 run data modify entity @s data.sunward.ty set value -48000
execute if score #sunward.d.zwp temp matches 1 run data modify entity @s data.sunward.tz set value 49500
execute if score #sunward.d.zwp temp matches 2 run data modify entity @s data.sunward.tx set value -626500
execute if score #sunward.d.zwp temp matches 2 run data modify entity @s data.sunward.ty set value -48000
execute if score #sunward.d.zwp temp matches 2 run data modify entity @s data.sunward.tz set value 39500
execute if score #sunward.d.zwp temp matches 3 run data modify entity @s data.sunward.tx set value -632500
execute if score #sunward.d.zwp temp matches 3 run data modify entity @s data.sunward.ty set value -48000
execute if score #sunward.d.zwp temp matches 3 run data modify entity @s data.sunward.tz set value 39500
execute if score #sunward.d.zwp temp matches 4 run data modify entity @s data.sunward.tx set value -632500
execute if score #sunward.d.zwp temp matches 4 run data modify entity @s data.sunward.ty set value -46000
execute if score #sunward.d.zwp temp matches 4 run data modify entity @s data.sunward.tz set value 39500
execute if score #sunward.d.zwp temp matches 5 run data modify entity @s data.sunward.tx set value -636500
execute if score #sunward.d.zwp temp matches 5 run data modify entity @s data.sunward.ty set value -46000
execute if score #sunward.d.zwp temp matches 5 run data modify entity @s data.sunward.tz set value 39500
execute if score #sunward.d.zwp temp matches 6 run data modify entity @s data.sunward.tx set value -647500
execute if score #sunward.d.zwp temp matches 6 run data modify entity @s data.sunward.ty set value -46000
execute if score #sunward.d.zwp temp matches 6 run data modify entity @s data.sunward.tz set value 39500
execute if score #sunward.d.zwp temp matches 7 run data modify entity @s data.sunward.tx set value -647500
execute if score #sunward.d.zwp temp matches 7 run data modify entity @s data.sunward.ty set value -46000
execute if score #sunward.d.zwp temp matches 7 run data modify entity @s data.sunward.tz set value 34500
