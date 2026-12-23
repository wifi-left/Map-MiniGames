team leave @s
tag @s add merchant.sel
execute in overworld run data modify block 0 -1 0 back_text.messages[3] set value [{selector:"@a[tag=merchant.sel]",color:gold}]
tag @s remove merchant.sel
team join play.total @s
summon armor_stand ~ ~ ~ {Tags:["merchant.new","merchant.npc"],CustomName:["玩家"],CustomNameVisible:1b,Invulnerable:1b,Silent:1b,NoGravity:1b,Invisible:true,NoBasePlate:true,Small:true}
execute as @e[tag=merchant.new] in overworld run data modify entity @s CustomName set from block 0 -1 0 back_text.messages[3]
execute as @e[tag=merchant.new] run data modify entity @s equipment.head set value {id:"player_head"}
item modify entity @e[tag=merchant.new] armor.head minecraft:gethead
execute as @e[tag=merchant.new] run data modify entity @s equipment.chest set value {id:"leather_chestplate",components:{dyed_color:772875}}
execute as @e[tag=merchant.new] run data modify entity @s equipment.legs set value {id:"leather_leggings",components:{dyed_color:7719691}}
execute as @e[tag=merchant.new] run data modify entity @s equipment.feet set value {id:"leather_boots",components:{dyed_color:12110603}}
execute as @e[tag=merchant.new] run data merge entity @s {DisabledSlots:2039583}
scoreboard players operation @e[tag=merchant.new] park.uuid = @s park.uuid
# 初始化待机动画相位与粒子计时（各自随机）
execute as @e[tag=merchant.new] run data merge entity @s {Pose:{Head:[0f,0f,0f]}}
execute as @e[tag=merchant.new] store result score @s merchant.npc.age run random value 0..15
execute as @e[tag=merchant.new] store result score @s merchant.npc.pt run random value 20..30
# 生成烟雾粒子 + 音效
execute at @e[tag=merchant.new] run particle minecraft:cloud ~ ~1 ~ 0.3 0.4 0.3 0.02 12 normal
execute at @e[tag=merchant.new,limit=1] run playsound minecraft:entity.enderman.teleport player @a[tag=play.total] ~ ~ ~ 0.8 1.3 1
tag @e[tag=merchant.new] remove merchant.new
