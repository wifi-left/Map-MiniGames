## 商贾传奇：红色羊毛事件反馈（-100 金币）
tellraw @a[tag=play.total] [{selector:"@s"},"§c -100 金币"]
scoreboard players remove @s merchant.coin 100
execute at @s run summon minecraft:text_display ~ ~1.6 ~ {Tags:["merchant.float"],text:{text:"-100 金币",color:"red",bold:true},billboard:"vertical",alignment:"center",background:1073741824,see_through:0b,shadow:1b,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run particle minecraft:smoke ~ ~1 ~ 0.3 0.4 0.3 0.03 12 normal
execute at @s run playsound minecraft:entity.villager.no player @a[tag=play.total] ~ ~ ~ 1.2 1.0 1
